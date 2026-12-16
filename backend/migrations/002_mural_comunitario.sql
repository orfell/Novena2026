-- Ejecutar en SQL Editor de Supabase (una vez). No poner service_role en el sitio.
-- Mural activo 16-24 diciembre de 2026, horario colombiano.
-- Publicación automática habilitada (status por defecto: 'approved').
begin;
create schema if not exists novena_private;
revoke all on schema novena_private from public, anon, authenticated;
create table if not exists novena_private.intentions (
 id uuid primary key default gen_random_uuid(),
 created_at timestamptz not null default now(),
 prayer_date date not null default ((now() at time zone 'America/Bogota')::date),
 intention text not null check (char_length(intention) between 1 and 300),
 display_name text not null default '' check (char_length(display_name)<=40),
 client_id text not null check (char_length(client_id) between 16 and 80),
 status text not null default 'approved' check (status in ('pending','approved','rejected'))
);
create table if not exists novena_private.amens (
 intention_id uuid not null references novena_private.intentions(id) on delete cascade,
 client_id text not null check (char_length(client_id) between 16 and 80),
 primary key(intention_id,client_id)
);
create index if not exists novena_intentions_date_idx on novena_private.intentions(prayer_date,status);
alter table novena_private.intentions enable row level security;
alter table novena_private.amens enable row level security;
revoke all on all tables in schema novena_private from public, anon, authenticated;
create or replace function public.novena_enviar_intencion(p_text text,p_name text,p_client text)
returns uuid language plpgsql security definer set search_path='' as $$
declare d date := (now() at time zone 'America/Bogota')::date; new_id uuid;
begin
 if d not between date '2026-12-16' and date '2026-12-24' then raise exception 'Mural fuera de temporada'; end if;
 if p_text is null or char_length(btrim(p_text)) not between 1 and 300 or char_length(coalesce(p_name,''))>40 or p_client is null or char_length(p_client) not between 16 and 80 then raise exception 'Datos no válidos'; end if;
 -- Límite básico por navegador, no sustituye CAPTCHA ni rate limit de red.
 perform pg_advisory_xact_lock(hashtext(p_client));
 if (select count(*) from novena_private.intentions where client_id=p_client and prayer_date=d)>=3 then raise exception 'Límite diario alcanzado'; end if;
 insert into novena_private.intentions(intention,display_name,client_id,status) values(btrim(p_text),btrim(coalesce(p_name,'')),p_client,'approved') returning id into new_id;
 return new_id;
end; $$;
create or replace function public.novena_mural_hoy()
returns table(id uuid,intention text,display_name text,amen_count bigint)
language sql stable security definer set search_path='' as $$
 select i.id,i.intention,i.display_name,(select count(*) from novena_private.amens a where a.intention_id=i.id)
 from novena_private.intentions i where i.status='approved' and i.prayer_date=(now() at time zone 'America/Bogota')::date
 and i.prayer_date between date '2026-12-16' and date '2026-12-24'
 order by i.created_at desc limit 100;
$$;
create or replace function public.novena_amen(p_id uuid,p_client text)
returns bigint language plpgsql security definer set search_path='' as $$
declare d date := (now() at time zone 'America/Bogota')::date;
begin
 if d not between date '2026-12-16' and date '2026-12-24' or p_client is null or char_length(p_client) not between 16 and 80 then raise exception 'Datos no válidos'; end if;
 if not exists(select 1 from novena_private.intentions where id=p_id and status='approved' and prayer_date=d) then raise exception 'Intención no disponible'; end if;
 insert into novena_private.amens values(p_id,p_client) on conflict do nothing;
 return (select count(*) from novena_private.amens where intention_id=p_id);
end; $$;
revoke all on function public.novena_enviar_intencion(text,text,text) from public, anon, authenticated;
revoke all on function public.novena_mural_hoy() from public, anon, authenticated;
revoke all on function public.novena_amen(uuid,text) from public, anon, authenticated;
grant execute on function public.novena_enviar_intencion(text,text,text),public.novena_mural_hoy(),public.novena_amen(uuid,text) to anon,authenticated;
-- Estado de una solicitud: solo con su identificador y el ID del navegador emisor.
create or replace function public.novena_estado_intencion(p_id uuid,p_client text)
returns text language sql stable security definer set search_path='' as $$
 select coalesce((select i.status from novena_private.intentions i
 where i.id=p_id and i.client_id=p_client
 and i.prayer_date=(now() at time zone 'America/Bogota')::date),'unavailable');
$$;
revoke all on function public.novena_estado_intencion(uuid,text) from public, anon, authenticated;
grant execute on function public.novena_estado_intencion(uuid,text) to anon, authenticated;
commit;
notify pgrst, 'reload schema';
