const $=s=>document.querySelector(s);
const say=t=>{$('#msg').textContent=t;$('#msg').hidden=!t;if(t)$('#msg').scrollIntoView()};
async function api(action,body){
  const r=await fetch('../api/admin.php?action='+action,body&&{method:'POST',headers:{'Content-Type':'application/json','X-Phatak':'1'},body:JSON.stringify(body)});
  const d=await r.json();if(!r.ok)throw new Error(d.error);return d;
}
async function load(fill){
  const d=await api('data');$('#login').hidden=true;$('#panel').hidden=false;
  $('#now').textContent=`${d.status.state} (from ${d.status.source}). ${d.has_key?'':'No API key saved. '}${d.error} ${d.age==null?'No train data yet.':'Train data is '+Math.floor(d.age/60)+' min old.'}`;
  const line=text=>{const p=document.createElement('div');p.className='row';p.textContent=text;return p};
  $('#daily').replaceChildren(...d.daily.map(x=>line(`${x.d}: ${x.pct}% right (${x.n} checks)`)));
  $('#audit').replaceChildren(...d.audit.map(x=>line(`${new Date(x.at*1000).toLocaleString()}: ${x.who}, ${x.what}`)));
  if(fill)for(const[k,v]of Object.entries(d.settings)){const el=$('#settings').elements[k];if(el)el.value=v}
  const on=d.settings.api_on!=='0';$('#apion').checked=on;
  $('#apistate').textContent=on?'ON: fetching train data':'OFF: no API requests are being sent';
  $('#trains').replaceChildren(...d.trains.map(t=>{
    const r=document.createElement('div'),n=document.createElement('span'),s=document.createElement('select');r.className='row';n.textContent=t.no+' '+t.name;
    [['E','From Chhapra'],['W','To Chhapra'],['NONE','No gate'],['ANY','Not sure']].forEach(([v,l])=>s.add(new Option(l,v,false,v===t.dir)));
    s.onchange=()=>run('direction',{no:t.no,dir:s.value});r.append(n,s);return r}));
  $('#reports').replaceChildren(...d.reports.map(x=>{const p=document.createElement('div');p.className='row';p.textContent=`${x.status}, ${new Date(x.created_at*1000).toLocaleString()}`;const b=document.createElement('button');b.textContent='Block';b.onclick=()=>confirm('Block this network from reporting?')&&run('block',{id:x.id});p.append(b);return p}));
}
async function run(a,body,fill){try{await api(a,body);say('Done.');await load(fill)}catch(e){say(e.message)}}
const data=f=>Object.fromEntries(new FormData(f));
$('#login').onsubmit=async e=>{e.preventDefault();try{await api('login',data(e.target));e.target.reset();say('');await load(true)}catch(x){say(x.message)}};
$('#settings').onsubmit=e=>{e.preventDefault();run('save',data(e.target),true)};
$('#password').onsubmit=e=>{e.preventDefault();run('password',data(e.target));e.target.reset()};
$('#apion').onchange=e=>run('save',{api_on:e.target.checked?'1':'0'});
document.querySelectorAll('[data-a]').forEach(b=>b.onclick=()=>run('observe',{actual:b.dataset.a,reason:$('#reason').value}));
$('#fetch').onclick=()=>run('fetch',{});
$('#clear').onclick=()=>confirm('Delete all reports?')&&run('clear_reports',{});
$('#logout').onclick=async()=>{await api('logout',{});location.reload()};
document.querySelectorAll('[data-o]').forEach(b=>b.onclick=()=>run('override',{state:b.dataset.o}));
$('#unblock').onclick=()=>run('unblock',{});
setInterval(()=>{if(!$('#panel').hidden&&!document.hidden&&!document.activeElement.matches('input,select,textarea'))load().catch(()=>{})},20000);
load(true).catch(()=>{});
