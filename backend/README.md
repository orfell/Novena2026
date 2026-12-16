# Luces de Esperanza · conexión opcional
La vela y la intención privada funcionan sin servidor. El mural público requiere un proyecto Supabase real; GitHub Pages solo aloja archivos estáticos.

1. Crea un proyecto en https://supabase.com/.
2. En SQL Editor, ejecuta `migrations/001_luces_esperanza.sql` completo.
3. En configuración/API del proyecto copia la URL https://...supabase.co y la clave **publishable** (o anon legacy), nunca secret/service_role.
4. Edita `assets/js/config.js` y llena supabaseUrl y supabasePublishableKey. Publica ese archivo por GitHub. Si quedan vacíos la aplicación muestra modo privado, sin simular usuarios.
5. En SQL Editor revisa las solicitudes:
```sql
select id, prayer_date, intention, display_name, status
from novena_private.intentions where status='pending' order by created_at;
```
Aprueba solo contenido apropiado y sin datos sensibles. Sustituye el UUID:
```sql
update novena_private.intentions set status='approved' where id='UUID';
-- O rechazar:
update novena_private.intentions set status='rejected' where id='UUID';
```
Las intenciones aprobadas aparecen al actualizar el mural. El muro muestra solo las del día colombiano, 16–24 diciembre 2026; no publica las privadas. Las de fechas anteriores quedan ocultas, no borradas automáticamente. Si deseas suprimir las antiguas (con su Amén), ejecuta después de la celebración:
```sql
delete from novena_private.intentions where prayer_date <= date '2026-12-24';
```
Los visitantes no acceden a las tablas ni al estado de moderación; solo RPC limitadas. El ID de navegador sirve para limitar envíos y evitar repetir Amén accidentalmente, no es una autenticación ni una defensa fuerte contra abuso; antes de difusión masiva, añade CAPTCHA/rate limit vía Edge Function. Moderación manual indispensable. No hay panel de administrador público. No publiques secretos, exportaciones ni datos personales en GitHub. El SQL debe probarse en tu proyecto real antes de anunciar el mural compartido.
