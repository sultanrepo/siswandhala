const $=s=>document.querySelector(s);
const time=s=>{s=+s;return s<60?`${s}s`:s<3600?`${Math.floor(s/60)}m ${s%60}s`:`${Math.floor(s/3600)}h ${Math.floor(s%3600/60)}m`};
function card(title,head,rows){
  const c=document.createElement('section'),h=document.createElement('h2'),w=document.createElement('div'),t=document.createElement('table');
  c.className='card';w.className='scroll';h.textContent=title;
  [head,...rows].forEach((r,i)=>{const tr=t.insertRow();r.forEach(v=>{const x=document.createElement(i?'td':'th');x.textContent=v;tr.append(x)})});
  w.append(t);c.append(h,w);$('#out').append(c);return t;
}
let seen='';
async function load(){
  let r,d;try{r=await fetch('../api/stats.php?date='+$('#date').value);d=await r.json()}catch(e){$('#online').textContent='No connection';return}
  if(!r.ok){$('#online').textContent=d.error||'Could not load';return}
  $('#online').textContent=`${d.online} on the site now`;
  const sig=JSON.stringify({...d,online:0});if(sig===seen)return;seen=sig;const y=scrollY;setTimeout(()=>scrollTo(0,y));
  $('#out').replaceChildren();
  const head=['','Visits','Devices','Avg time','Total time'],line=(l,x)=>[l,x.visits,x.people,time(x.avg_sec),time(x.total_sec)];
  card('Summary',head,Object.entries(d.cards).map(([l,x])=>line(l,x)));
  for(const k of ['Each hour','Last 30 days','Weekly','Monthly','Phone or computer','Language','Came from']){
    const max=Math.max(1,...d[k].map(x=>+x.visits)),t=card(k,head,d[k].map(x=>line(x.label,x)));
    d[k].forEach((x,i)=>{const b=document.createElement('i');b.style.width=x.visits*100/max+'%';t.rows[i+1].cells[1].append(b)});
  }
  card('Visits per device on this day',['Device ID','Visits','Time'],d.repeat.map(x=>[x.id,x.visits,time(x.sec)]));
  card('Latest visits',['When','Device ID','Time','Type','From'],d.recent.map(x=>[x.started.slice(5,16),x.id,time(x.seconds),x.device,x.source]));
}
$('#date').value=new Date().toLocaleDateString('en-CA');$('#date').onchange=load;
try{$('#nocount').checked=localStorage.nocount==='1'}catch(e){}
$('#nocount').onchange=e=>{try{localStorage.nocount=e.target.checked?'1':'0'}catch(x){}};
load();setInterval(load,60000);
