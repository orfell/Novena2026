select status, id, prayer_date, display_name, intention, created_at
from novena_private.intentions
where prayer_date = (now() at time zone 'America/Bogota')::date
order by created_at desc;
