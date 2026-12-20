// Actualiza CACHE al publicar una nueva versión. Rutas relativas: GitHub Pages compatible.
const CACHE='novena-2026-v1.3.2';
const CORE=[
  "./",
  "youtube.html",
  "assets/js/youtube.js?v=1.3.2",
  "assets/audio/gozos/coro-01.mp3",
  "assets/audio/gozos/coro-02.mp3",
  "assets/audio/gozos/coro-03.mp3",
  "assets/audio/gozos/coro-04.mp3",
  "assets/audio/gozos/coro-05.mp3",
  "assets/css/animations.css",
  "assets/css/components.css",
  "assets/css/main.css",
  "assets/css/pwa.css?v=1.3.0",
  "assets/css/responsive.css",
  "assets/css/theme.css?v=1.2.2",
  "assets/icons/icon-192.png",
  "assets/icons/icon-512.png",
  "assets/img/decorativos/textura-papel.webp",
  "assets/img/elementos/estrella-belen.webp",
  "assets/img/elementos/vela-apagada.webp",
  "assets/img/elementos/vela-encendida.webp",
  "assets/img/escenas/portada/portal-base.webp",
  "assets/img/escenas/reflexiones/dia-01.webp",
  "assets/img/escenas/reflexiones/dia-02.webp",
  "assets/img/escenas/reflexiones/dia-03.webp",
  "assets/img/escenas/reflexiones/dia-04.webp",
  "assets/img/escenas/reflexiones/dia-05.webp",
  "assets/img/escenas/reflexiones/dia-06.webp",
  "assets/img/escenas/reflexiones/dia-07.webp",
  "assets/img/escenas/reflexiones/dia-08.webp",
  "assets/img/escenas/reflexiones/dia-09.webp",
  "assets/img/personajes/angeles/gabriel-base.webp",
  "assets/img/personajes/animales/buey-base.webp",
  "assets/img/personajes/animales/burrito-base.webp",
  "assets/img/personajes/animales/oveja-base.webp",
  "assets/img/personajes/jose/jose-base.webp",
  "assets/img/personajes/maria/maria-base.webp",
  "assets/img/personajes/nino-jesus/nino-jesus-base.webp",
  "assets/img/ui/iconos.svg",
  "assets/js/app.js?v=1.3.1",
  "assets/js/contenidos-locales.js?v=1.1.0",
  "assets/js/config.js",
  "assets/js/muro.js?v=1.2.0",
  "assets/js/storage.js",
  "data/consideraciones.json",
  "data/gozos.json",
  "data/intenciones.json",
  "data/ofrecimiento.json",
  "data/oraciones.json",
  "data/presentacion.json",
  "data/reflexiones.json",
  "data/skin.json",
  "data/vela.json",
  "index.html",
  "manifest.json"
];
self.addEventListener('install',e=>e.waitUntil((async()=>{const c=await caches.open(CACHE);await c.addAll(CORE);await self.skipWaiting();})()));
self.addEventListener('activate',e=>e.waitUntil((async()=>{for(const k of await caches.keys())if(k.startsWith('novena-2026-')&&k!==CACHE)await caches.delete(k);await self.clients.claim();})()));
// El navegador puede pedir fragmentos del MP3 (especialmente en iOS).
// Servimos esos fragmentos desde la copia completa almacenada para permitir audio sin conexion.
async function chorusResponse(request){
 const cache=await caches.open(CACHE);
 let full=await cache.match(request.url);
 if(!full){
  const response=await fetch(new Request(request.url,{credentials:'same-origin'}));
  if(response.status!==200)return response;
  await cache.put(request.url,response.clone());full=response;
 }
 const range=request.headers.get('range');if(!range)return full;
 const bytes=await full.arrayBuffer(),size=bytes.byteLength;
 const invalid=()=>new Response(null,{status:416,headers:{'Content-Range':'bytes */'+size,'Accept-Ranges':'bytes'}});
 const match=/^bytes=(\d*)-(\d*)$/i.exec(range.trim());if(!match||(!match[1]&&!match[2])||!size)return invalid();
 let start,end;
 if(!match[1]){const suffix=Number(match[2]);if(!Number.isSafeInteger(suffix)||suffix<=0)return invalid();start=Math.max(0,size-suffix);end=size-1;}
 else{start=Number(match[1]);end=match[2]?Number(match[2]):size-1;if(!Number.isSafeInteger(start)||!Number.isSafeInteger(end)||start>=size||end<start)return invalid();end=Math.min(end,size-1);}
 const headers=new Headers(full.headers);headers.delete('content-encoding');headers.set('Content-Type','audio/mpeg');headers.set('Accept-Ranges','bytes');headers.set('Content-Length',String(end-start+1));headers.set('Content-Range',`bytes ${start}-${end}/${size}`);
 return new Response(bytes.slice(start,end+1),{status:206,statusText:'Partial Content',headers});
}
self.addEventListener('fetch',e=>{const r=e.request,u=new URL(r.url);if(r.method!=='GET'||u.origin!==self.location.origin||!u.href.startsWith(self.registration.scope))return;if(/^assets\/audio\/gozos\/coro-0[1-5]\.mp3$/.test(u.href.slice(self.registration.scope.length))){e.respondWith(chorusResponse(r));return;}if(r.headers.has('range'))return;
 e.respondWith((async()=>{const c=await caches.open(CACHE);if(r.mode==='navigate'||u.pathname.endsWith('/assets/js/config.js')){try{const res=await fetch(r);if(res.ok)await c.put(r,res.clone());return res;}catch{return await c.match(r)||(r.mode==='navigate'?await c.match('index.html'):Response.error());}}const hit=await c.match(r);if(hit)return hit;const res=await fetch(r);if(res.ok&&res.type==='basic')await c.put(r,res.clone());return res;})());});
