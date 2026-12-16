# Actualización 1.1 — Entrada directa

Extraer el ZIP en D:\Novena, reemplazar los archivos coincidentes y abrir index.html directamente. No hace falta BAT ni Python.

En GitHub Pages, subir el contenido de D:\Novena a la raíz de la rama main, con index.html a nivel raíz. Configurar Settings > Pages > Deploy from a branch > main > / (root). Las rutas son relativas. La instalación PWA y el service worker requieren HTTPS (o localhost para pruebas opcionales).

En modo archivo se utiliza assets/js/contenidos-locales.js, una copia exacta de los ocho JSON. Si se editan los JSON, ejecutar opcionalmente Actualizar_Contenidos_Locales.py para sincronizar esa copia y actualizar la versión de caché del service worker al publicar. La persistencia local con file:// depende del navegador; en caso de bloqueo se conserva durante la sesión. El mural público requiere configurar Supabase y verificar la conexión HTTPS; la vela privada no necesita servidor.

La actualización no reemplaza imágenes, PDF, configuración de Supabase, ni los JSON existentes.
