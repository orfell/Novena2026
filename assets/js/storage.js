'use strict';
window.NovenaStorage=(()=>{
 const prefix='novena2026.', memory=new Map();
 function read(k,f=null){try{const x=localStorage.getItem(prefix+k);return x===null?(memory.get(k)??f):JSON.parse(x);}catch{return memory.get(k)??f;}}
 function write(k,v){memory.set(k,v);try{localStorage.setItem(prefix+k,JSON.stringify(v));return true;}catch{return false;}}
 function remove(k){memory.delete(k);try{localStorage.removeItem(prefix+k);}catch{}}
 function today(){const p=new Intl.DateTimeFormat('en-CA',{timeZone:'America/Bogota',year:'numeric',month:'2-digit',day:'2-digit'}).formatToParts();const get=t=>p.find(x=>x.type===t).value;return `${get('year')}-${get('month')}-${get('day')}`;}
 function candle(){const x=read('vela',{})||{};return x.date===today()?x:{date:today(),lit:false,intention:''};}
 function light(intention=''){return write('vela',{date:today(),lit:true,intention:String(intention).slice(0,300)});}
 function purge(){const x=read('vela');if(x&&x.date!==today())remove('vela');}
 function client(){let v=read('client');if(!v){v=crypto.randomUUID?crypto.randomUUID():Array.from(crypto.getRandomValues(new Uint8Array(16)),x=>x.toString(16).padStart(2,'0')).join('');write('client',v);}return v;}
 return {read,write,remove,today,candle,light,purge,client};
})();
