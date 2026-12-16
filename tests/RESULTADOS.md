# Pruebas de integración
- Sintaxis de todos los JavaScript: aprobada con node --check.
- Pruebas de vela y persistencia (node tests/storage.test.cjs): aprobadas.
- Se integraron en una copia de pruebas los ZIP previamente entregados, incluidos skin y cancionero más reciente. 46 recursos esenciales referenciados por el service worker existen en esa copia.
- Se intentó una prueba real con Chromium y servidor local; el navegador bloqueó la URL local con ERR_BLOCKED_BY_ADMINISTRATOR. Por ello no se afirma haber validado visualmente, probado instalación PWA/offline en navegador o conectado Supabase.
- Pendiente en Windows: abrir Iniciar_Novena.bat, recorrer la novena, refrescar tras encender la vela, comprobar el cancionero, probar en teléfono y conectar el mural público con Supabase.
