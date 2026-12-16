'use strict';
(() => {
  const $ = (s) => document.querySelector(s);
  const storage = { get(k){try{return localStorage.getItem(k)}catch{return null}}, set(k,v){try{localStorage.setItem(k,v)}catch{}} };
  const date = () => new Intl.DateTimeFormat('en-CA',{timeZone:'America/Bogota',year:'numeric',month:'2-digit',day:'2-digit'}).format(new Date());
  const levels = ['small','normal','large','xlarge'];
  let size = levels.indexOf(storage.get('novena.skin.texto')); if(size<0) size=1;
  function setSize(){document.documentElement.dataset.text=levels[size];$('#text-down').disabled=size===0;$('#text-up').disabled=size===levels.length-1;storage.set('novena.skin.texto',levels[size]);}
  $('#text-down').addEventListener('click',()=>{size=Math.max(0,size-1);setSize()});
  $('#text-up').addEventListener('click',()=>{size=Math.min(levels.length-1,size+1);setSize()}); setSize();
  let litDate=storage.get('novena.skin.demo.vela');
  function updateCandle(){const lit=litDate===date();const stage=$('#candle-stage');stage.classList.toggle('is-lit',lit);stage.children[0].hidden=lit;stage.children[1].hidden=!lit;$('#vela-mini').hidden=!lit;$('#light-candle').disabled=lit;$('#light-candle').textContent=lit?'Mi vela está encendida':'Encender mi vela';$('#candle-status').textContent=lit?'Que esta luz nos recuerde que también podemos ser esperanza para alguien más.':'';}
  $('#light-candle').addEventListener('click',()=>{litDate=date();storage.set('novena.skin.demo.vela',litDate);updateCandle()});
  function show(id,focus=true){const target=document.getElementById(id);if(!target||!target.classList.contains('screen'))return;document.querySelectorAll('.screen').forEach(s=>s.hidden=s!==target);updateCandle();window.scrollTo(0,0);if(focus)target.focus({preventScroll:true});}
  function route(){let id=location.hash.slice(1);if(!document.getElementById(id)?.classList.contains('screen'))id='inicio';show(id);}
  document.addEventListener('click',event=>{const b=event.target.closest('[data-screen]');if(!b)return;const id=b.dataset.screen;if(location.hash==='#'+id)show(id);else location.hash=id;});
  window.addEventListener('hashchange',route);window.addEventListener('focus',updateCandle);document.addEventListener('visibilitychange',()=>{if(!document.hidden)updateCandle()});setInterval(updateCandle,60000);
  document.querySelectorAll('[data-date]').forEach(b=>{if(b.dataset.date===date())b.setAttribute('aria-current','date')});
  // The demo's prayer button opens today's reflection in Colombia, or day 1 outside the edition.
  const todayButton=document.querySelector('#oracion [data-screen="dia-01"]');const todayCard=document.querySelector('[aria-current="date"]');if(todayCard)todayButton.dataset.screen=todayCard.dataset.screen;
  route();
})();
