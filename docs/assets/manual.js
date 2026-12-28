(() => {
  'use strict';
  const $ = s => document.querySelector(s);
  // Keep the release URLs on Pages. In the extracted manual, use the files beside docs/.
  const local = location.protocol === 'file:';
  const repo = 'https://github.com/LKong92/rqScope/';
  const release = repo + 'releases/download/v9.04.43/';
  const source = repo + 'blob/v9.04.43/';
  function destination(url) {
    if (!local) return url;
    if (url.startsWith(release)) {
      const file = url.slice(release.length);
      if (file === 'rqScope_Template_20261228_v90443.pxp' || file === 'SHA256SUMS.txt') return '../templates/' + file;
    }
    if (url.startsWith(source)) return '../' + url.slice(source.length).split('#')[0];
    if (url === repo + 'tree/v9.04.43/scripts/') return '../scripts/';
    if (url === repo + 'tree/v9.04.43#credits') return '../README.md';
    return url;
  }
  if (local) {
    for (const a of document.querySelectorAll('a[href^="https://github.com/LKong92/rqScope/"]')) {
      const url = a.href;
      const href = destination(url);
      if (href !== url) a.setAttribute('href', href);
      if (href === '../templates/SHA256SUMS.txt' && a.textContent.includes('SHA-256')) a.textContent = 'PXP checksum';
    }
  }
  const more = $('#more'), menu = $('#nav-open'), jump = $('#jump'), input = $('#lookup');
  const open = (el, yes) => el && el.setAttribute('aria-expanded', yes ? 'true' : 'false');
  for (const btn of [menu, jump]) if (btn) btn.onclick = () => {
    const on = btn.getAttribute('aria-expanded') !== 'true';
    open(menu,false);open(jump,false);open(btn,on);more.open=false;
  };
  document.addEventListener('click', ev => {
    if (!ev.target.closest('#more')) more.open=false;
    if (!ev.target.closest('.bar')) open(menu,false);
    if (!ev.target.closest('#jump')) open(jump,false);
    if (!ev.target.closest('.find,.try')) close();
  });
  document.addEventListener('keydown', ev => {
    if (ev.key==='Escape') { more.open=false;open(menu,false);open(jump,false);close(); }
    if (ev.key==='/' && !ev.ctrlKey && !ev.metaKey && !ev.altKey && !ev.target.closest('input,textarea,select,[contenteditable]')) {
      ev.preventDefault();input.focus();input.select();
    }
  });
  if (jump) $('#chapters').addEventListener('click', () => open(jump,false));
  if ($('.side')) input.placeholder='Search the manual';
  if ($('.map-frame')) input.placeholder='Search all documentation';
  const hits=$('.hits'), matches=$('#matches'), note=$('.feedback');
  function close() {
    hits.hidden=true; open(input,false);input.removeAttribute('aria-activedescendant');
  }
  const norm = v=>v.toLowerCase().normalize('NFKD').replace(/[\u0300-\u036f]/g,'').replace(/[^a-z0-9\u0370-\u03ff]+/g,' ').trim();
  const compact = v => norm(v).replaceAll(' ','');
  let db, loading, active=-1, focusSearch=false;
  function init() {
    if (loading) return;
    loading=true;
    const script=document.createElement('script');
    script.src='assets/search.js';
    script.onload=()=>{
      db=window.rqIndex.map(([t,k,u,s,terms])=>({t,k,u,s,n:compact(t),words:norm(t+' '+terms+' '+s)}));
      delete window.rqIndex;
      if (focusSearch) search();
    };
    script.onerror=()=>{loading=false;note.textContent='Search index unavailable. Open the panel guide or function book.';};
    document.head.append(script);
  }
  function choose(i) {
    if(!matches.children.length)return;
    const all=matches.children;
    if(all[active]) all[active].setAttribute('aria-selected','false');
    active=(i+all.length)%all.length;
    const a=all[active];input.setAttribute('aria-activedescendant',a.id);
    a.setAttribute('aria-selected','true');
    if(a.offsetTop-matches.offsetTop < matches.scrollTop || a.offsetTop-matches.offsetTop+a.offsetHeight>matches.scrollTop+matches.clientHeight)
      matches.scrollTop=a.offsetTop-matches.offsetTop-20;
  }
  function search() {
    const query=norm(input.value), q=compact(query);
    if (!q) {close();return;}
    hits.hidden=false;open(input,true);matches.replaceChildren();active=-1;
    if(!db) {note.textContent='Loading the search index…';init();return;}
    const tokens=query.split(' '), ranked=[];
    for(const it of db) {
      const score=it.n===q?150:it.n.startsWith(q)?95:it.n.includes(q)?72:it.words.includes(query)?44:tokens.every(t=>it.words.includes(t))?28:0;
      if(score) ranked.push([score+(it.k==='Guide'?15:it.k==='Panel map'?18:it.k==='Panel Control'?7:0),it]);
    }
    ranked.sort((a,b)=>b[0]-a[0]||a[1].n.length-b[1].n.length);
    const limit=30;
    note.textContent=ranked.length?(ranked.length>limit?'Top '+limit+' of ':'')+ranked.length+' result'+(ranked.length===1?'':'s')+'  ·  ↑ ↓ to select, Enter to open':'No matches. Try a button label or procedure name.';
    let i=0;
    for(const [,it] of ranked.slice(0,limit)){
      const a=document.createElement('a'), kind=document.createElement('small'), label=document.createElement('strong'), desc=document.createElement('span');
      a.href=destination(it.u);a.id='match-'+i++;a.setAttribute('role','option');a.setAttribute('aria-selected','false');a.tabIndex=-1;
      kind.textContent=it.k;label.textContent=it.t;desc.textContent=it.s;
      a.append(kind,label,desc);a.addEventListener('click',()=>{close();input.blur()});matches.append(a);
    }
    matches.scrollTop=0;choose(0);
  }
  input.onfocus=()=>{focusSearch=true;init();search();};
  input.addEventListener('input',search);
  input.addEventListener('keydown',ev=>{
    if(ev.key==='Tab'){close();return;}
    if(hits.hidden)return;
    if(ev.key==='Enter' && active>=0){ev.preventDefault();matches.children[active].click();}
    if(ev.key==='ArrowDown'||ev.key==='ArrowUp'){ev.preventDefault();choose(active+(ev.key==='ArrowDown'?1:-1));}
  });
  input.addEventListener('blur',()=>{focusSearch=false;});
  document.querySelectorAll('[data-q]').forEach(btn=>btn.onclick=()=>{
    input.value=btn.dataset.q;input.focus();search();
  });
  const sw=$('#toggle-callback');
  function setQuiet(yes) {
    if(!sw)return;
    document.body.classList.toggle('quiet',yes);
    sw.textContent=yes?'Show callbacks':'Hide callbacks';sw.setAttribute('aria-pressed',String(yes));
  }
  if(sw) sw.onclick=()=>setQuiet(!document.body.classList.contains('quiet'));
  const toc=[...document.querySelectorAll('#chapters nav:first-of-type a')].map(a=>[a,document.getElementById(a.hash.slice(1))]).filter(r=>r[1]);
  let last=null, pending=false;
  function activeSection() {
    pending=false;
    let current=null;
    for(const [a,section] of toc){
      if(section.getBoundingClientRect().top>170) break;
      current=a;
    }
    if(current===last)return;
    if(last)last.classList.remove('active');
    if(current){
      current.classList.add('active');
      const box=$('#chapters'), pos=current.getBoundingClientRect(), edge=box.getBoundingClientRect();
      if (pos.bottom>edge.bottom || pos.top<edge.top) box.scrollTop+=pos.top-edge.top-70;
    }
    last=current;
  }
  if(toc.length)window.addEventListener('scroll',()=>{if(!pending){pending=true;requestAnimationFrame(activeSection);}},{passive:true});
  function target() {
    const e=document.getElementById(location.hash.slice(1));
    document.querySelector('.chosen')?.classList.remove('chosen');
    if(e && e.closest('.prose')) {
      if(e.closest('.control-entry,.control-role'))setQuiet(false);
      const d=e.closest('.entry');
      if(d)d.classList.add('chosen');
      requestAnimationFrame(()=> (d||e).scrollIntoView({block:'start'}));
    }
    activeSection();
  }
  window.addEventListener('hashchange',target);
  for(const code of document.querySelectorAll('pre>code')){
    const wrap=document.createElement('div'),btn=document.createElement('button'),pre=code.parentNode;
    wrap.className='code-wrap';btn.className='copycode';btn.type='button';btn.textContent='Copy';
    pre.before(wrap);wrap.append(pre,btn);
    btn.onclick=async()=>{
      try{await navigator.clipboard.writeText(code.textContent);btn.textContent='Copied';}
      catch {const r=document.createRange();r.selectNodeContents(code);const sel=getSelection();sel.removeAllRanges();sel.addRange(r);btn.textContent='Text selected';}
      setTimeout(()=>btn.textContent='Copy',1800);
    };
  }
  if($('.prose'))window.addEventListener('load',target,{once:true});
})();
