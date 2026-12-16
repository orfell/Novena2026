'use strict';
window.NovenaMuro=(()=>{
 const c=window.NOVENA_CONFIG;
 function enabled(){return /^https:\/\/[a-z0-9-]+\.supabase\.co\/?$/i.test(c.supabaseUrl)&&/^sb_publishable_[A-Za-z0-9_-]{12,}$/.test(c.supabasePublishableKey);}
 async function rpc(name,args={}){if(!enabled())throw Error('El mural comunitario aún no está conectado.');const key=c.supabasePublishableKey;const controller=new AbortController();const timer=setTimeout(()=>controller.abort(),12000);try{const r=await fetch(c.supabaseUrl.replace(/\/$/,'')+'/rest/v1/rpc/'+name,{method:'POST',headers:{'Content-Type':'application/json',apikey:key},body:JSON.stringify(args),cache:'no-store',signal:controller.signal});if(!r.ok){let message='';try{message=(await r.json()).message||'';}catch{}if(message.includes('Límite diario'))throw Error('Ya enviaste tres intenciones hoy desde este navegador.');if(message.includes('fuera de temporada'))throw Error('El mural recibe intenciones del 16 al 24 de diciembre.');if(message.includes('Intención no disponible'))throw Error('Esta intención ya no está disponible.');throw Error('No se pudo conectar con Luces de Esperanza. Revisa la conexión o intenta más tarde.');}return await r.json();}catch(e){if(e.name==='AbortError'||e instanceof TypeError)throw Error('No se pudo conectar con Luces de Esperanza. Revisa tu conexión a Internet.');throw e;}finally{clearTimeout(timer);}}
 function list(){return rpc('novena_mural_hoy');}
 function publish(text,name){return rpc('novena_enviar_intencion',{p_text:text,p_name:name||'',p_client:NovenaStorage.client()});}
 function amen(id){return rpc('novena_amen',{p_id:id,p_client:NovenaStorage.client()});}
 function status(id){return rpc('novena_estado_intencion',{p_id:id,p_client:NovenaStorage.client()});}
 return {enabled,list,publish,amen,status};
})();
