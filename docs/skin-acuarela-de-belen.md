# Acuarela de Belén · Skin 1.0

Extraer este paquete en `D:\Novena`. Se actualizan los cinco CSS previstos y `data/skin.json`; no se modifica `index.html`, los textos JSON existentes ni los personajes.

Abrir `D:\Novena\prueba-skin.html` con doble clic. Requiere los paquetes de imágenes anteriores ya extraídos. La prueba contiene copias de los textos existentes para que pueda abrirse directamente desde disco sin servidor. No editar estas copias como fuente editorial: las fuentes siguen en `data/`. La página no es la aplicación final ni un recorrido litúrgico completo.

Para integrar: cargar theme.css, main.css, components.css, animations.css, responsive.css en ese orden. Aplicar `class="novena"` a body. Rutas relativas a la raíz del proyecto para skin.json. Usar los mismos personajes y escenas aprobados, sin redibujarlos. Las imágenes generales reutilizan el portal. `skin-demo.js` es solo el controlador de la prueba; no reemplaza los módulos de aplicación. El ajuste de texto y la vela funcionan localmente; la clave de la vela de prueba es independiente de la futura aplicación. Sin audio, muro remoto, instalación PWA ni persistencia pública en esta etapa.

Tipografía del sistema y Georgia, sin descargas externas. Paleta aprobada con tonos de tinta más oscuros para contraste. Respetar prefers-reduced-motion, navegación por teclado y controles táctiles.
