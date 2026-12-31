const API='../api/index.php', $=s=>document.querySelector(s);
const WAY={E:'From Chhapra side',W:'Towards Chhapra',ANY:'Direction not confirmed'};
const lang=(()=>{try{return localStorage.lang||'en'}catch(e){return 'en'}})(),T=(e,h)=>lang==='hi'?h:e;
let on=false,last='',device=Math.random().toString(36).slice(2);
try{device=localStorage.device||(localStorage.device=device)}catch(e){}
const notify=async(t,body)=>(await navigator.serviceWorker.ready).showNotification(t,{body});
let data=null,offset=0,reloaded=0;
const clock=t=>new Date(t*1000).toLocaleTimeString('en-IN',{hour:'numeric',minute:'2-digit',timeZone:'Asia/Kolkata'});
let seen=null,moved='';
// A headline, the train, then short steps instead of one long sentence
function holdCard(head,no,name,steps,current){
  const el=(tag,cls,text)=>{const e=document.createElement(tag);e.className=cls;if(text!==undefined)e.textContent=text;return e};
  const who=el('span','who'),list=el('span','steps');
  who.append(el('span','trno',no),el('b','',name));
  steps.forEach((s,i)=>list.append(el('span',i<current?'done':i===current?'now':'',s)));
  $('#tat').replaceChildren(el('strong','',head),who,list);
}
function tick(){
  if(!data)return;
  const t=data.timer,now=Math.floor(Date.now()/1000)+offset,left=Math.max(0,t.at-now);
  $('#timer').hidden=data.state==='unknown';
  $('#tlabel').textContent={opens:T('Gate likely opens in','फाटक खुलने में अनुमानित समय'),closes:T('Gate likely closes in','फाटक बंद होने में अनुमानित समय'),forced:T('This status is set for','यह स्थिति लागू रहेगी')}[t.mode]||(data.state==='closed'?T('Opening time not known','खुलने का समय पता नहीं'):T('No closing expected soon','अभी बंद होने की संभावना नहीं'));
  const h=Math.floor(left/3600),m=Math.floor(left/60)%60,s=String(left%60).padStart(2,'0');
  $('#count').textContent=t.mode?(h?`${h}:${String(m).padStart(2,'0')}:${s}`:`${String(m).padStart(2,'0')}:${s}`):'';
  $('#tat').textContent=t.mode?T('at '+clock(t.at),clock(t.at)+' पर'):'';
  if(data.state==='unsure'){
    $('#tlabel').textContent=T('A delayed train has not reached the gate','एक लेट ट्रेन अभी फाटक तक नहीं पहुँची');$('#count').textContent='';
    const [no,...name]=t.held.split(' ');
    holdCard(T('This train may be halted','यह ट्रेन रास्ते में रुकी हो सकती है'),no,name.join(' '),
      [T('Gate may be open or closed','फाटक खुला या बंद हो सकता है'),T('Check before you go','निकलने से पहले पता करें'),T('At the gate? Please report it','फाटक पर हैं? रिपोर्ट करें')],-1);
  }
  if(t.where){
    const p=t.where;
    $('#tlabel').textContent=p.near?T('Train is close to the gate','ट्रेन फाटक के पास है'):T('Train has not reached the gate','ट्रेन अभी फाटक तक नहीं पहुँची');$('#count').textContent='';
    $('#tat').textContent=T(`${p.train} was ${p.left?'past':'at'} ${p.name}, ${p.km} km before Siwan, at ${clock(p.at)}. ${p.near?'Keep off the crossing until it has passed.':'The gate may close as soon as it moves.'}`,`${p.train} ${clock(p.at)} पर ${p.name} ${p.left?'से आगे':'पर'} थी, सिवान से ${p.km} किमी पहले। ${p.near?'ट्रेन निकलने तक फाटक पार न करें।':'ट्रेन चलते ही फाटक बंद हो सकता है।'}`);
  }
  if(t.gap)$('#tlabel').textContent=T('May stay closed, another train is coming. Opens in','दूसरी ट्रेन आ रही है, फाटक बंद रह सकता है। खुलने में');
  if(t.mode==='since'){
    const why={passenger:T('a passenger train','सवारी गाड़ी'),goods:T('a goods train','मालगाड़ी'),engine:T('an engine','इंजन'),maintenance:T('maintenance work','मरम्मत गाड़ी'),other:T('other traffic','अन्य कारण')}[t.reason]||'';
    $('#tlabel').textContent=T(`Closed for ${why}`,`${why} के लिए बंद`);const gone=Math.max(0,now-t.at);
    $('#count').textContent=`${String(Math.floor(gone/60)).padStart(2,'0')}:${String(gone%60).padStart(2,'0')}`;$('#tat').textContent=T('closed so far, confirmed at the gate','से बंद, गेट से पुष्टि');
  }
  if(t.mode==='waiting'){
    const w=t.waiter,a=w.wait==='arrive';
    $('#tlabel').textContent=T('Gate still closed','फाटक अभी बंद है');$('#count').textContent='';
    holdCard(a?T('Waiting for a train to reach Siwan','ट्रेन के सिवान पहुँचने का इंतज़ार'):T('Waiting for a train to leave Siwan','ट्रेन के सिवान से निकलने का इंतज़ार'),w.no,w.name,
      [T('Gate is closed','फाटक बंद है'),a?T('Train reaches Siwan','ट्रेन सिवान पहुँचेगी'):T('Train leaves Siwan','ट्रेन सिवान से निकलेगी'),T('Opening time appears here','खुलने का समय यहाँ दिखेगा')],1);
  }
  const x=t.train,box=$('#train'),ex=$('#extra');box.replaceChildren();ex.replaceChildren();
  const el=(tag,cls,text)=>{const e=document.createElement(tag);e.className=cls;if(text!==undefined)e.textContent=text;return e};
  const tile=(label,value,cls='')=>{const d=el('div','tile '+cls);d.append(el('small','',label),el('b','',value));return d};
  if(x){
    const [no,...name]=x.name.split(' '),head=el('div','thead'),grid=el('div','tiles');
    head.append(el('span','tno',no),el('b','',name.join(' ')));
    const where=x.live==='departed'?[T('Left Siwan','सिवान से रवाना'),clock(x.dep)]:now<x.arr?[T('Arrives Siwan','सिवान आगमन'),clock(x.arr)]:[x.live==='at-station'?T('At Siwan, due out','सिवान पर, रवाना'):T('Due to leave Siwan','सिवान से निकलने का समय'),clock(x.dep)];
    grid.append(tile(...where),tile(T('Running','स्थिति'),late(x.delay),x.delay>0?'late':'ok'));
    box.append(head);if(WAY[x.dir])box.append(el('span','way',WAY[x.dir]));box.append(grid);
  }
  if(t.mode==='closes'&&t.length){
    ex.append(tile(T('Gate will close','फाटक बंद होगा'),clock(t.at),'late'),tile(T('Gate will open again','फाटक फिर खुलेगा'),clock(t.at+t.length*60),'ok'));
  }
  if((t.mode==='closes'&&t.length)||(t.mode==='opens'&&t.count>1)){
    const many=t.count>1,shut=t.mode==='opens',box2=el('div','notice'+(shut||many?'':' info')+(shut?' stop':'')),body=el('div','');
    body.append(el('strong','',many?T(`${t.count} trains ${shut?'are passing':'are coming'}`,`${t.count} ट्रेनें ${shut?'गुज़र रही हैं':'आ रही हैं'}`):T('1 train is coming','1 ट्रेन आ रही है')));
    body.append(el('b','',shut?T(`Please wait. Gate likely opens at ${clock(t.at)}.`,`कृपया रुकें। फाटक लगभग ${clock(t.at)} पर खुलेगा।`)
      :T(`Reach before ${clock(t.at)}, or wait about ${dur(t.length)}.`,`${clock(t.at)} से पहले पहुँचें, वरना लगभग ${dur(t.length)} रुकना होगा।`)));
    body.append(el('span','',T('Never rush to beat a closing gate.','बंद होते फाटक को पार करने की जल्दी न करें।')));
    box2.append(el('i','','!'),body);ex.append(box2);
  }
  // Tell the user when new delays move the time
  if(t.mode==='waiting'){seen=null;moved=''}
  const key=t.mode+(t.list[0]?t.list[0].no:'');
  if(t.mode!=='waiting'&&(!seen||seen.key!==key)){moved='';seen={key,at:t.at}}
  else if(seen&&seen.key===key&&Math.abs(t.at-seen.at)>=60){moved=T(`Time updated: ${clock(seen.at)} → ${clock(t.at)}`,`समय बदला: ${clock(seen.at)} → ${clock(t.at)}`);seen.at=t.at}
  if(moved&&t.mode)ex.append(el('p','plain changed',moved));
  if(t.list.length>1){
    const last=Math.max(...t.list.map(r=>r.clear)),wrap=el('div','plist');
    wrap.append(el('small','',T('Trains in this closure','इस बंदी की ट्रेनें')));
    t.list.forEach(r=>{const line=el('div','pline'+(r.clear===last?' last':'')),left=el('div','');
      left.append(el('b','',`${r.no} ${r.name}`),el('small','',late(r.delay)));
      line.append(left,el('span','',r.wait?T('waiting','इंतज़ार'):`${T('clears','निकलेगी')} ${clock(r.clear)}`));wrap.append(line)});
    ex.append(wrap);
  }
  const age=Math.max(0,Math.floor((now-data.updated)/60));
  if(data.updated)ex.append(el('p','plain age',T(`Train data checked ${dur(age)} ago. Times change if a train gets later.`,`ट्रेन की जानकारी ${dur(age)} पहले ली गई। ट्रेन लेट होने पर समय बदलेगा।`)));
  if(t.again)ex.append(el('p','plain',T(`After opening, the gate may close again at ${clock(t.again)}.`,`खुलने के बाद फाटक ${clock(t.again)} पर फिर बंद हो सकता है।`)));
  if(t.mode&&t.mode!=='since'&&!left&&Date.now()-reloaded>5000){reloaded=Date.now();load()}
}
const late=m=>m>0?`${dur(m)} ${T('late','देरी')}`:m<0?`${dur(-m)} ${T('early','जल्दी')}`:T('On time','समय पर');
const dur=m=>m<60?`${m} min`:`${Math.floor(m/60)} hr ${m%60} min`;
function trainItem(t){
  const el=(tag,cls,text)=>{const e=document.createElement(tag);e.className=cls;if(text!==undefined)e.textContent=text;return e};
  const i=t.name.indexOf(' '),item=el('div','tr '+t.dir+(t.minutes?'':' now')),info=el('div','trinfo'),chips=el('div','chips'),when=el('div','trwhen');
  if(WAY[t.dir])chips.append(el('span','chip way-'+t.dir,(t.dir==='E'?'← ':t.dir==='W'?'→ ':'')+WAY[t.dir]));
  chips.append(el('span','chip '+(t.delay?'late':'ok'),t.delay?`${dur(t.delay)} ${T('late','देरी')}`:T('On time','समय पर')));
  info.append(el('span','trno',t.name.slice(0,i)),el('b','trname',t.name.slice(i+1)),chips);
  when.append(el('small','',t.minutes?T('Gate closes in','फाटक बंद होगा'):T('At the gate','फाटक पर')),el('b','',t.minutes?dur(t.minutes):T('Now','अभी')));
  item.append(info,when);return item;
}
function row(a,b,c){const r=document.createElement('div');r.className='row';const d=document.createElement('div'),s=document.createElement('small'),x=document.createElement('b');d.textContent=a;s.textContent=b;x.textContent=c;d.append(s);r.append(d,x);return r}
let busy=false,okAt=0,wantOpen=false;
const TITLE={open:['Likely *OPEN*','*खुला* होने का अनुमान'],closed:['Likely *CLOSED*','*बंद* होने का अनुमान'],soon:['Closing *SOON*','जल्द *बंद* होगा'],unknown:['No *INFORMATION*','*जानकारी* नहीं'],unsure:['Not *SURE*','*पक्का* नहीं']};
// The word between stars is shown large and bold
function setTitle(text,prefix=''){
  const [a,word,z='']=text.split('*'),b=document.createElement('b');b.textContent=word;
  $('#title').replaceChildren(prefix+a,b,z);
}
function render(d,old){
  data=d;offset=old?0:d.now-Math.floor(Date.now()/1000);
  const title=T(...TITLE[d.state]);
  $('#updated').textContent=d.updated?T('Train data updated at ','ट्रेन जानकारी का समय ')+clock(d.updated):'';
  $('#sign').dataset.state=old?'unknown':d.state;
  setTitle(title,old?T('Old: ','पुरानी: '):'');
  $('#detail').textContent=old?T(`Saved at ${clock(d.now)}. Updating…`,`${clock(d.now)} की जानकारी। अपडेट हो रही है…`):T('Based on '+d.source,'');
  $('#list').replaceChildren(...d.next.map(trainItem));
  if(!d.next.length)$('#list').textContent=T('No trains to show.','कोई ट्रेन नहीं।');
  if(old){data=null;$('#timer').hidden=true;return}
  extras(d);tick();
  $('#sponsor').textContent=d.sponsor;$('#sponsor').hidden=!d.sponsor;
  $('[data-f]').closest('section').hidden=!['open','closed','soon'].includes(d.state);
  $('#whenopen').hidden=d.state!=='closed';
  if(on&&last&&last!==d.state){
    if(d.state==='soon')notify(T('Gate closing soon','फाटक जल्द बंद होगा'),T('Likely within 5 minutes.','लगभग 5 मिनट में।'));
    else if(d.state==='closed'&&last!=='soon')notify(T('Gate likely closed','फाटक बंद होने का अनुमान'),'Siswan Dhala');
  }
  if(wantOpen&&d.state==='open'){wantOpen=false;notify(T('Gate likely open','फाटक खुलने का अनुमान'),'Siswan Dhala')}
  last=d.state;
}
async function load(){
  if(busy)return;busy=true;const c=new AbortController(),timer=setTimeout(()=>c.abort(),15000);
  try{
    const res=await fetch(API,{signal:c.signal});if(!res.ok)throw 0;const d=await res.json();
    okAt=Date.now();try{localStorage.snap=JSON.stringify(d)}catch(e){}
    render(d);
  }catch(e){
    // Keep the last good status for two minutes before calling it old
    if(Date.now()-okAt>120000){
      if(!cached()){data=null;$('#timer').hidden=true;$('#sign').dataset.state='unknown';$('#title').textContent=T('Cannot connect','कनेक्ट नहीं हो रहा')}
      $('#detail').textContent=T('No connection. Check your internet.','कनेक्शन नहीं है। इंटरनेट जाँचें।');
    }
  }finally{clearTimeout(timer);busy=false}
}
function cached(){
  try{const d=JSON.parse(localStorage.snap);if(Date.now()/1000-d.now>1800)return false;render(d,true);return true}catch(e){return false}
}
addEventListener('DOMContentLoaded',()=>{if(!okAt)cached()});
$('#whenopen').onclick=async()=>{
  try{await navigator.serviceWorker.register('sw.js');wantOpen=await Notification.requestPermission()==='granted'}catch(e){}
  $('#whenopen').textContent=wantOpen?T('Will tell you. Keep this page open.','बताएँगे। यह पेज खुला रखें।'):T('Alerts not available','अलर्ट उपलब्ध नहीं');
};
document.querySelectorAll('[data-r]').forEach(b=>b.onclick=async()=>{
  try{const r=await fetch(API,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({status:b.dataset.r,device})}),d=await r.json();
  $('#msg').textContent=r.ok?T('Report sent. Thank you.','रिपोर्ट भेज दी। धन्यवाद।'):T(d.error,'रिपोर्ट नहीं भेजी गई। थोड़ी देर बाद कोशिश करें।');load()}catch(e){$('#msg').textContent=T('Could not send. Try again.','नहीं भेजी गई। फिर कोशिश करें।')}});
$('#alerts').onclick=async()=>{
  try{await navigator.serviceWorker.register('sw.js');on=await Notification.requestPermission()==='granted'}catch(e){on=false}
  $('#alerts').textContent=on?T('Alerts on while this page is open','पेज खुला रहने तक अलर्ट चालू'):T('Alerts not available','अलर्ट उपलब्ध नहीं');
};
setTimeout(load);setInterval(load,20000);setInterval(tick,1000);
