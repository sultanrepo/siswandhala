// Bottom menu for the admin, tools and statistics pages
(()=>{
  const page=location.pathname.split('/').pop()||'admin.html',panel=document.getElementById('panel');
  const tabs=[
    ['admin.html#gate','Gate','M14.4 6 14 4H5v17h2v-7h5.6l.4 2h7V6z'],
    ['admin.html#list','Trains','M12 2C8 2 4 2.500 4 6v9.500C4 17.430 5.570 19 7.500 19L6 20.500v.5h12v-.5L16.500 19c1.930 0 3.500-1.570 3.500-3.500V6c0-3.500-3.580-4-8-4zM6 11V6h12v5z'],
    ['stats.html','Stats','M5 9h3v11H5zM10.500 4h3v16h-3zM16 13h3v7h-3z'],
    ['tools.html','Tools','M12 2 4 5v6c0 5 3.400 9.700 8 11 4.600-1.300 8-6 8-11V5zm-1.200 14-3.500-3.500 1.400-1.400 2.100 2.100 4.500-4.500 1.400 1.400z'],
    ['admin.html#setup','Settings','M3 18h18v-2H3zm0-5h18v-2H3zm0-7v2h18V6z']];
  const bar=document.createElement('nav');bar.className='tabs';
  tabs.forEach(([href,name,d])=>{
    const a=document.createElement('a'),i=document.createElement('i');a.href=href;
    i.innerHTML=`<svg viewBox="0 0 24 24" aria-hidden="true"><path d="${d}"/></svg>`;a.append(i,name);bar.append(a)});
  document.body.append(bar);

  // Split the admin panel into Gate, Trains and Settings screens
  const panes={};
  if(panel){
    const box=s=>panel.querySelector(s)?.closest('section,form');
    const groups={gate:[box('[data-o]'),box('[data-a]'),box('#apion')],list:[box('#trains'),box('#reports')],
      setup:[box('#daily'),box('#audit'),box('#settings')||document.getElementById('settings'),box('a[href*="export"]'),document.getElementById('password'),document.getElementById('logout')]};
    for(const [id,items] of Object.entries(groups)){
      const p=document.createElement('div');p.className='pane';p.append(...items.filter(Boolean));panel.append(p);panes[id]=p}
    // The old shortcut cards are now in the bottom menu
    panel.querySelectorAll('a[href="tools.html"],a[href="stats.html"]').forEach(a=>a.closest('section').remove());
  }
  const show=()=>{
    const id=panes[location.hash.slice(1)]?location.hash.slice(1):'gate';
    for(const k in panes)panes[k].hidden=k!==id;
    [...bar.children].forEach(a=>a.classList.toggle('on',a.getAttribute('href')===(panel?'admin.html#'+id:page)));
    scrollTo(0,0)};
  addEventListener('hashchange',show);show();

  // Messages show as a short pop-up above the menu
  const msg=document.getElementById('msg');let timer;
  if(msg)new MutationObserver(()=>{clearTimeout(timer);if(/^(Done|Saved)/.test(msg.textContent))timer=setTimeout(()=>msg.textContent='',4000)}).observe(msg,{childList:true});
})();
