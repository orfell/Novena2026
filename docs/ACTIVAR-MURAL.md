# Activar Luces de Esperanza · actualización 1.2

## 1. Instalar los archivos
Extrae el ZIP en D:\Novena. Reemplaza los archivos de programación solicitados. Este paquete no reemplaza config.js, las imágenes, textos ni PDF. Abre index.html normalmente. No se necesita BAT.

## 2. Configurar una sola vez la base compartida
1. En https://supabase.com/dashboard crea un proyecto (puedes elegir el plan gratuito si está disponible).
2. En SQL Editor → New query, pega y ejecuta todo el contenido de `backend/migrations/002_mural_comunitario.sql`. Es autocontenido, sirve para instalación nueva y actualiza la anterior sin borrar registros. No necesitas ejecutar 001 primero. Si hay error no continúes hasta resolverlo.
3. En el diálogo Connect del proyecto, copia Project URL y Publishable key (`sb_publishable_...`). Si no aparecen, revisa Settings → API Keys. Verifica que Data API esté habilitada y el esquema public expuesto.
4. Abre `Configurar_Mural.html` en tu PC, pega ambos valores y pulsa Generar config.js. Guarda el archivo en `D:\Novena\assets\js\config.js`, reemplazando el existente (sin sufijo (1)). No uses secret, service_role, contraseña o cadena de conexión.
5. Abre `index.html#mural` o pulsa Luces de Esperanza desde la portada. Si está conectado verás el formulario público. En caso de fallo desde file://, prueba en la versión publicada HTTPS. La PWA no exige instalar Python.
6. Sube al repositorio GitHub Pages los archivos web actualizados, incluido config.js con su clave publicable. No subas exportaciones de la BD ni secretos. El asistente Configurar_Mural.html y backend/ son herramientas administrativas, no son necesarias en la web pública. Conserva las rutas relativas. Recarga la página; si el navegador aún muestra la versión anterior, ciérrala y vuelve a abrirla para que se active el service worker 1.2.

## 3. Cómo funciona
- El participante escribe una intención, enciende su vela y, si desea compartirla, marca la autorización y pulsa Compartir mi intención. Puede compartir sin escribir su nombre. El botón de encender por sí solo no transmite datos.
- La misma intención queda en privado hasta que se comparte expresamente. La publicación queda pendiente, y el emisor puede ver su estado (en ese navegador).
- El administrador revisa en SQL Editor `backend/moderacion/01_consultar_pendientes.sql`, copia el ID de una intención apropiada y ejecuta la línea de aprobación del archivo 02, descomentada y con el UUID real. Para rechazar, usa la otra línea. No apruebes mensajes con datos sensibles de terceros. No hay panel público de administración.
- Todos ven las intenciones aprobadas del día colombiano. El mural actualiza cada 30 segundos mientras está visible o con el botón Actualizar mural. Cada tarjeta representa una vela compartida, no cuenta las velas privadas. El contador muestra el número de tarjetas visibles (máximo 100). Amén se registra una vez por identificador de navegador e intención.
- El mural recibe publicaciones del 16 al 24 de diciembre de 2026. Al cambiar el día quedan ocultas las anteriores. No se borran automáticamente. Después de Navidad revisa la eliminación de datos con el archivo 04 (opcional y permanente).

## 4. Prueba de aceptación real
1. En un navegador A envía una intención de prueba con consentimiento. Comprueba que queda pendiente.
2. En el SQL Editor comprueba que existe el registro pendiente y apruébalo.
3. En otro navegador B o celular, abre la aplicación publicada y actualiza el mural. La intención debe aparecer. Pulsa Amén y comprueba que el contador cambia también en A al actualizar.
4. Envía otra intención privada sin compartir: no debe aparecer en B ni en la BD.
5. Retira la intención de prueba desde SQL Editor si lo deseas (rechazar o eliminar por UUID).

## Seguridad y límites
La base de datos está en un esquema privado, con RLS y sin acceso directo para los visitantes. Las funciones RPC permiten envío, listado público aprobado, consulta del estado con ID de solicitud e identificador del navegador, y Amén. El identificador del navegador no es una identidad autenticada. Los límites por navegador no previenen abuso deliberado; para publicación masiva se requiere CAPTCHA y limitación de solicitudes adicional. No se usa clave secreta en JavaScript. El estado y el listado compartido requieren Internet. El ofrecimiento privado sigue funcionando sin conexión en la PWA ya instalada.

Documentación oficial: https://supabase.com/docs/guides/getting-started/api-keys y https://supabase.com/docs/guides/api/creating-routes.
