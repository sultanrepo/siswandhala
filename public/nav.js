(()=>{
  const main=document.querySelector('main'),hi=lang==='hi',card=s=>document.querySelector(s)?.closest('section');
  const link=(href,en,h)=>{const a=document.createElement('a');a.href=href;a.className='card menu';a.textContent=hi?h:en;return a};
  // Second copy of the train list for the Trains page, kept in step with the Home one
  const trains=card('#list'),copy=trains.cloneNode(true),list=$('#list'),list2=copy.querySelector('#list');
  list2.removeAttribute('id');list2.className='list2';
  const mirror=()=>list2.replaceChildren(...[...list.childNodes].map(n=>n.cloneNode(true)));
  new MutationObserver(mirror).observe(list,{childList:true,subtree:true,characterData:true});mirror();
  const tabs=[['home','M10 20v-6h4v6h5v-8h3L12 3 2 12h3v8z','Home','होम',[$('#sign'),$('#timer'),$('#altbox'),$('#sponsor'),trains,card('#travel'),$('#alerts'),$('#updated')]],
    ['trains','M12 2c-4 0-8 .5-8 4v9.5C4 17.43 5.57 19 7.5 19L6 20.5v.5h2.23l2-2H14l2 2h2v-.5L16.5 19c1.93 0 3.500-1.57 3.500-3.500V6c0-3.500-3.580-4-8-4zM7.5 17c-.83 0-1.500-.67-1.500-1.500S6.67 14 7.5 14s1.500.67 1.500 1.500S8.33 17 7.5 17zm3.500-7H6V6h5v4zm2 0V6h5v4h-5zm3.500 7c-.83 0-1.500-.67-1.500-1.500s.67-1.500 1.500-1.500 1.500.67 1.500 1.500-.67 1.500-1.500 1.500z','Trains','ट्रेनें',[copy,$('#busybox')]],
    ['report','M14.4 6 14 4H5v17h2v-7h5.6l.4 2h7V6z','Report','रिपोर्ट',[card('[data-r]'),card('[data-f]'),link('reporter.html','Gate reporter login','गेट रिपोर्टर लॉगिन')]],
    ['more','M3 18h18v-2H3v2zm0-5h18v-2H3v2zm0-7v2h18V6H3z','More','और',[$('#lang'),card('#remind'),$('#sosbox'),$('#install'),link('about.html','About us','हमारे बारे में'),link('help.html','Help','मदद'),link('privacy.html','Privacy policy','गोपनीयता नीति')]]];
  const rest=[...main.children],bar=document.createElement('nav');bar.className='tabs';
  const panes=tabs.map(([id,icon,en,h,items])=>{
    const p=document.createElement('div');p.dataset.pane=id;items.filter(Boolean).forEach(x=>p.append(x));
    const a=document.createElement('a');a.href='#'+id;const i=document.createElement('i');i.innerHTML=`<svg viewBox="0 0 24 24" aria-hidden="true"><path d="${icon}"/></svg>`;a.append(i,hi?h:en);bar.append(a);return p});
  rest.filter(x=>x.parentNode===main).forEach(x=>panes[3].append(x));
  main.append(...panes);document.body.append(bar);
  const show=()=>{const id=tabs.some(t=>'#'+t[0]===location.hash)?location.hash.slice(1):'home';
    panes.forEach(p=>p.hidden=p.dataset.pane!==id);[...bar.children].forEach(a=>a.classList.toggle('on',a.hash==='#'+id));scrollTo(0,0)};
  addEventListener('hashchange',show);show();
  // Sponsor card: one view per visit when actually seen, and every tap
  const box=$('#sponsor'),count=kind=>fetch(API.replace('index.php','sponsor.php'),{method:'POST',keepalive:true,headers:{'Content-Type':'application/json'},body:JSON.stringify({kind})}).catch(()=>{});
  new IntersectionObserver((e,o)=>{if(e[0].isIntersecting&&!box.hidden){count('view');o.disconnect()}},{threshold:.6}).observe(box);
  box.onclick=()=>{const u=data&&data.sponsor_link;if(!u||!/^(https:\/\/|tel:)/.test(u))return;count('tap');window.open(u,'_blank','noopener')};
})();
