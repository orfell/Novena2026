'use strict';
// Solo se aceptan identificadores y parametros de video de YouTube.
// Los enlaces universales necesitan que el sistema permita abrirlos en la app.
(()=>{
 const params=new URLSearchParams(location.search),id=params.get('v')||'';
 const msg=document.querySelector('#video-message'),openApp=document.querySelector('#open-app'),openLink=document.querySelector('#open-link');
 if(!/^[A-Za-z0-9_-]{11}$/.test(id)){msg.textContent='El enlace del villancico no es válido.';return;}
 const watch=new URL('https://www.youtube.com/watch');watch.searchParams.set('v',id);
 const t=params.get('t');if(t&&/^(?:\d+|\d+h(?:\d+m)?(?:\d+s)?|\d+m(?:\d+s)?|\d+s)$/.test(t))watch.searchParams.set('t',t);
 const list=params.get('list');if(list&&/^[A-Za-z0-9_-]{1,100}$/.test(list))watch.searchParams.set('list',list);
 if(params.get('start_radio')==='1')watch.searchParams.set('start_radio','1');
 const ua=navigator.userAgent||'',platform=navigator.userAgentData?.platform||navigator.platform||'';
 const android=/Android/i.test(ua)||/Android/i.test(platform);
 const ios=/iPhone|iPad|iPod/i.test(ua)||(/Mac/i.test(platform)&&navigator.maxTouchPoints>1);
 const href=watch.toString();
 openLink.href=href;
 if(!android&&!ios){msg.textContent='Abriendo YouTube en el navegador…';openLink.hidden=false;location.replace(href);return;}
 openApp.hidden=false;
 if(android){
  const fallback=new URL(location.href);fallback.search='';for(const [k,v] of watch.searchParams)fallback.searchParams.set(k,v);fallback.searchParams.set('fallback','1');
  openApp.href='intent://www.youtube.com/watch?'+watch.searchParams.toString()+'#Intent;scheme=https;package=com.google.android.youtube;action=android.intent.action.VIEW;category=android.intent.category.BROWSABLE;S.browser_fallback_url='+encodeURIComponent(fallback.href)+';end';
  msg.textContent=params.get('fallback')==='1'?'No se pudo abrir la aplicación. Comprueba que YouTube esté instalada y habilitada para abrir enlaces.':'Toca el botón para abrir el villancico en la aplicación de YouTube.';
  openLink.hidden=false;
 }else{
  openApp.href=href;
  msg.textContent='Toca el botón para abrir YouTube. Si aparece el navegador, pulsa Abrir en YouTube y permite que se abran sus enlaces.';
 }
})();
