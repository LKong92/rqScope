(() => {
'use strict';
const topics = {"filtering": {"name": "FFT filtering", "title": "FFT filtering of weak stripes", "msg": "Drag the window slider to isolate weak stripes. Compare the result with a control that has the same lattice, defects and noise but no imposed stripes.", "tip": "Change W in the 2D Lock-in and IFFT Filter panel. The experiment contains both the stripe input (stripe) and its control (ctrl).", "guide": "Fourier filters", "href": "WORKFLOWS.html#c4-and-c6", "download": "https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_weak_stripe_filtering.pxp", "file": "rqScope_weak_stripe_filtering.pxp", "size": "95.0 MiB", "category": "Fourier analysis"}, "lockin": {"name": "2D lock-in", "title": "2D lock-in amplitude and phase", "msg": "Choose a lattice direction and vary the Gaussian window. Amplitude shows how strongly the lattice repeats locally. Phase tracks shifts relative to the reference wave.", "tip": "Open the 2D lock-in panel to change W or the reference peaks. Use Correct Amp to inspect the calibrated amplitudes.", "guide": "2D lock-in", "href": "WORKFLOWS.html#c4-and-c6", "download": "https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_2D_lock_in.pxp", "file": "rqScope_2D_lock_in.pxp", "size": "87.9 MiB", "category": "Fourier analysis"}, "qpi": {"name": "QPI dispersion", "title": "Quasiparticle interference", "msg": "Move through the bias layers. Follow the scattering ring in the Fourier map and locate the same bias on the dispersion plot.", "tip": "Use the 3D Displayer and Layer FFT to explore all 201 bias layers. The download includes the full volume.", "guide": "Fourier analysis", "href": "WORKFLOWS.html#pr-qpi", "download": "https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_qpi_dispersion.pxp", "file": "rqScope_qpi_dispersion.pxp", "size": "637.4 MiB", "category": "Fourier analysis"}, "profiles": {"name": "Height profiles", "title": "Height profiles across a surface", "msg": "Drag the crosshair on the topograph. The two traces follow the same point along perpendicular directions.", "tip": "Move the cursors in the 2D Displayer to inspect the height along any row or column.", "guide": "Image viewers", "href": "WORKFLOWS.html#viewer-and-linecuts", "download": "https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_height_profiles.pxp", "file": "rqScope_height_profiles.pxp", "size": "5.3 MiB", "category": "Images & spectra"}, "linecuts": {"name": "Grid line cuts", "title": "Line cuts through a spectral grid", "msg": "Change the bias to update the map. The coloured guides mark the two paths through the grid. Switch to Fourier space to inspect their spatial frequencies.", "tip": "Move the guides in the 3D Displayer. The Linecut window shows both directions and their Fourier magnitudes.", "guide": "Line-cut paths", "href": "WORKFLOWS.html#linecut-paths", "download": "https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_grid_line_cuts.pxp", "file": "rqScope_grid_line_cuts.pxp", "size": "19.8 MiB", "category": "Images & spectra"}, "alignment": {"name": "Peak alignment", "title": "Aligning spectral peaks", "msg": "Select a position to compare a spectrum before and after alignment. Switch to the mean to see how peak shifts affect an average.", "tip": "Inspect the original and aligned stacks in the 2D Displayer and compare the saved averages.", "guide": "Spectrum averages", "href": "WORKFLOWS.html#group-and-average-spectra", "download": "https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_peak_alignment.pxp", "file": "rqScope_peak_alignment.pxp", "size": "5.0 MiB", "category": "Images & spectra"}, "drift": {"name": "Drift correction", "title": "Lawler–Fujita drift correction", "msg": "Adjust the Gaussian window to see how the lattice and both Bragg peaks change. Select Original to compare all three views before correction.", "tip": "Set W in the Lawler–Fujita panel. Open Phase to locate the circles for each direction and Jumps to inspect the phase corrections.", "guide": "Drift correction", "href": "WORKFLOWS.html#inspect-the-c4-phase-maps", "download": "https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_drift_correction.pxp", "file": "rqScope_drift_correction.pxp", "size": "169.2 MiB", "category": "Lattices & models"}, "strain": {"name": "Boundary strain", "title": "Shear strain at a boundary", "msg": "Compare the shear field with and without a quadratic background subtraction. Follow the marked diagonal to compare the estimate with the imposed strain.", "tip": "Change the background order in Strain analysis. The experiment keeps the cropped displacement field and reference profiles.", "guide": "Strain components", "href": "WORKFLOWS.html#read-strain-components", "download": "https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_boundary_strain.pxp", "file": "rqScope_boundary_strain.pxp", "size": "31.7 MiB", "category": "Lattices & models"}, "moire": {"name": "Moiré patterns", "title": "Twist angle and moiré patterns", "msg": "Choose a lattice for both layers. Rotate the top layer to see how the moiré spacing changes and follow the peaks in the Fourier map.", "tip": "The experiment opens with square lattices. In the moiré simulator, set each layer’s lattice, spacing and rotation to explore other bilayers.", "guide": "Model calculations", "href": "WORKFLOWS.html#models", "download": "https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_moire_superlattices.pxp", "file": "rqScope_moire_superlattices.pxp", "size": "43.1 MiB", "category": "Lattices & models"}, "log": {"name": "Compare two runs", "title": "What changed between two averages?", "msg": "The same grid was averaged twice. The Analysis Log shows that raising the upper bias from 2.4 to 3.4 mV added four layers. Move the slider to see which average includes each layer.", "tip": "In Analysis Log, select event 5 and choose Compare previous to see the two commands. Repeat with event 7 to compare sampled layers.", "guide": "Analysis records", "href": "WORKFLOWS.html#analysis-records", "download": "https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_analysis_log.pxp", "file": "rqScope_analysis_log.pxp", "size": "11.8 MiB", "category": "Analysis records"}};
const $=s=>document.querySelector(s), all=s=>Array.from(document.querySelectorAll(s));
const root=$('#experiment'), pick=$('#choose'), asset='assets/examples/';
const records=window.rqExamplesData={}, requests={};
const clamp=(n,a,b)=>Math.max(a,Math.min(b,n));
const fmt=(n,d=2)=>n.toFixed(d).replace('-','−');
const signed=(n,d=2)=>(n>0?'+':'')+fmt(n,d);
const teal='#00756c', blue='#205aab', amber='#ba4a15';
const icons={
 save:'<path d="M12 3v12m-5-5 5 5 5-5M4 15v5h16v-5"/>',
 undo:'<path d="M4 4v6h6M4 10a8 8 0 1 1 1 7"/>'
};
const icon=k=>'<svg class="ic" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">'+icons[k]+'</svg>';
let current='',generation=0,reflow=()=>{};
function fetchTopic(k) {
 if(records[k])return Promise.resolve(records[k]);
 if(!requests[k]) requests[k]=new Promise((ok,fail)=>{
  const s=document.createElement('script');
  s.onload=()=>records[k]?ok(records[k]):fail(new Error(k));
  s.onerror=()=>{delete requests[k];fail(new Error(k))};
  s.src=asset+k+'.js';document.head.append(s);
 });
 return requests[k]
}
function load(k){
 if(!Object.prototype.hasOwnProperty.call(topics,k))k='filtering';
 const ticket=++generation,t=topics[k];
 current=k;pick.value=k;reflow=()=>{};
 all('[data-topic]').forEach(a=>a.dataset.topic===k?a.setAttribute('aria-current','true'):a.removeAttribute('aria-current'));
 document.title=t.name+' · Interactive examples · rqScope';
 $('#title').textContent=t.title;$('#explain').textContent=t.msg;
 $('#manual').textContent=t.guide;$('#manual').href=t.href;
 $('#experiment-file').innerHTML='<div class="exp-file"><div><h3>Continue in Igor Pro</h3><p>'+t.tip+'</p></div><div class="file"><a href="'+t.download+'" download="'+t.file+'" aria-label="Download '+t.name+' PXP">'+icon('save')+'Download PXP</a><small>'+t.size+' · rqScope 9.04.43</small></div></div>';
 root.setAttribute('aria-busy','true');
 root.innerHTML='<div class="loading" role="status">Loading saved data…</div>';
 fetchTopic(k).then(d=>{
  if(ticket!==generation)return;
  demos[k](d);
  root.removeAttribute('aria-busy');
 }).catch(error=>{
  if(ticket!==generation)return;
  console.error(error);
  root.removeAttribute('aria-busy');
  root.innerHTML='<div class="retry">This preview could not load. <button type="button">Try again</button></div>';
  $('.retry button').onclick=()=>load(k);
 });
}
function route(){load(location.hash.slice(1))}
pick.onchange=()=>{location.hash=pick.value};
window.addEventListener('hashchange',route);
window.addEventListener('resize',()=>requestAnimationFrame(()=>reflow()));
function panel(controls,views,note,layout='triple'){
 root.innerHTML='<div class="controls">'+controls+'<button type="button" class="reset" aria-label="Reset example">'+icon('undo')+'Reset</button></div><div class="views '+layout+'">'+views+'</div><div class="data-hint" id="values"></div><div class="datum">'+note+'</div>';
 $('.reset').onclick=()=>{load(current);queueMicrotask(()=>$('.reset')?.focus({preventScroll:true}))};
}
const range=(id,text,lo,hi,v,step=1)=>'<div class="tool flex"><label for="'+id+'">'+text+'</label><input type="range" id="'+id+'" min="'+lo+'" max="'+hi+'" step="'+step+'" value="'+v+'"><output for="'+id+'" id="'+id+'-out"></output></div>';
const select=(id,text,opts,v)=>'<div class="tool"><span>'+text+'</span><div class="stepper" id="'+id+'" role="group" aria-label="'+text+'">'+opts.map(([val,label])=>'<button type="button" data-v="'+val+'" aria-pressed="'+(val==v)+'">'+label+'</button>').join('')+'</div></div>';
const dropdown=(id,text,opts)=>'<div class="tool chooser"><label for="'+id+'">'+text+'</label><select id="'+id+'">'+opts.map(([v,t])=>'<option value="'+v+'">'+t+'</option>').join('')+'</select></div>';
function choices(id,action){
 const group=$('#'+id);
 for(const button of group.children)button.onclick=()=>{
  for(const other of group.children)other.setAttribute('aria-pressed',String(button===other));
  action(button.dataset.v)
 };
}
function slide(id,handler){
 const e=$('#'+id);
 const update=()=>{const text=handler(+e.value);$('#'+id+'-out').textContent=text;e.setAttribute('aria-valuetext',text)};
 e.oninput=update;return update;
}
const scale=(cm,left,mid,right)=>'<div class="scale '+cm+'"><div class="ramp"></div><div class="ticks"><span>'+left+'</span><span>'+mid+'</span><span>'+right+'</span></div></div>';
const view=(id,title,bottom='',extras='',klass='')=>'<figure><figcaption id="'+id+'-title">'+title+'</figcaption><div id="'+id+'" class="frame '+klass+'"><img alt="" draggable="false">'+extras+'<svg class="overlay" viewBox="0 0 300 300" xmlns="http://www.w3.org/2000/svg" aria-hidden="true"></svg></div><div id="'+id+'-scale">'+bottom+'</div></figure>';
const plot=(id,title,legend='')=>'<figure><figcaption>'+title+'</figcaption><svg class="chart" id="'+id+'" role="img" aria-label="'+title+'"></svg>'+legend+'</figure>';
const key=pairs=>'<div class="key">'+pairs.map(([col,k])=>'<span><i style="background:'+col+'"></i>'+k+'</span>').join('')+'</div>';
function paint(id,data,extra=''){
 const f=$('#'+id),im=f.querySelector('img');
 if(im._source!==data){im._source=data;im.src=data}
 im.alt=$('#'+id+'-title').textContent;
 f.querySelector('svg').innerHTML=extra
}
const out=html=>{$('#values').innerHTML=html};
const line=(x,y,X,Y,c='white',dashed=false)=>'<path d="M'+x+' '+y+'L'+X+' '+Y+'" stroke="#061c31" stroke-opacity=".65" stroke-width="3"/><path d="M'+x+' '+y+'L'+X+' '+Y+'" stroke="'+c+'" stroke-width="1.6" '+(dashed?'stroke-dasharray="5 4"':'')+'/>';
const bar=(v,unit)=>'<g transform="translate(12 253)"><rect width="'+(v+18)+'" height="37" rx="3" fill="#02162ad4"/><text x="9" y="17" font-size="14" font-weight="650" fill="#fff">'+unit+'</text><path d="M9 26h'+v+'" stroke="#fff" stroke-width="4"/></g>';
const ring=r=>'<circle cx="150" cy="150" r="'+r+'" stroke="#fff" stroke-dasharray="4 4" stroke-width="1.4" fill="none"/>';
function pointer(id,move,keys,label,hover=false){
 const f=$('#'+id);f.classList.add('focusable');f.tabIndex=0;f.setAttribute('aria-label',label);f.setAttribute('role','group');
 function at(e){const r=f.getBoundingClientRect();move(clamp((e.clientX-r.left)/r.width,0,1),clamp(1-(e.clientY-r.top)/r.height,0,1))}
 f.onpointerdown=e=>{f.setPointerCapture(e.pointerId);at(e)};
 f.onpointermove=e=>{if(f.hasPointerCapture(e.pointerId)||(hover&&e.pointerType==='mouse'))at(e)};
 f.onkeydown=e=>{const pair={ArrowLeft:[-1,0],ArrowRight:[1,0],ArrowDown:[0,-1],ArrowUp:[0,1]}[e.key];if(pair){e.preventDefault();keys(...pair)}};
}
// Coordinates use calibrated sample centres. Missing points break the trace.
function chart(id,series,domain,ylim,xTick,yTick,unit,marks=[],ratio=.68){
 const svg=$('#'+id),w=Math.max(226,Math.round(svg.getBoundingClientRect().width)),h=Math.max(154,Math.round(w*ratio)),L=38,R=w-12,T=12,B=h-39;
 const [xmin,xmax]=domain,[ymin,ymax]=ylim;
 const X=a=>L+(a-xmin)*(R-L)/(xmax-xmin),Y=b=>B-(b-ymin)*(B-T)/(ymax-ymin);
 svg.setAttribute('viewBox','0 0 '+w+' '+h);
 let html='<g font-size="11.5" fill="#495e69">';
 for(const z of yTick){html+='<path d="M'+L+' '+Y(z)+'H'+R+'" stroke="#dbe5ea"/><text text-anchor="end" x="'+(L-6)+'" y="'+(Y(z)+4)+'">'+z+'</text>'}
 for(const z of xTick){html+='<path d="M'+X(z)+' '+B+'v4" stroke="#7993a1"/><text text-anchor="middle" x="'+X(z)+'" y="'+(B+17)+'">'+z+'</text>'}
 html+='<path d="M'+L+' '+T+'V'+B+'H'+R+'" fill="none" stroke="#99adb6"/><text text-anchor="middle" x="'+((L+R)/2)+'" y="'+(h-3)+'">'+unit+'</text></g>';
 for(const m of marks){
  if(m.end!=null)html+='<rect x="'+X(m.x)+'" y="'+T+'" width="'+(X(m.end)-X(m.x))+'" height="'+(B-T)+'" fill="'+m.c+'" opacity=".1"/>';
  else html+='<path d="M'+X(m.x)+' '+T+'V'+B+'" stroke="'+m.c+'" stroke-dasharray="4 3" stroke-width="1.3"/>';
 }
 for(const a of series){
  let path='',pen=false;
  a.y.forEach((y,j)=>{
   const x=a.x?a.x[j]:xmin+(xmax-xmin)*j/(a.y.length-1);
   if(y===null||!Number.isFinite(y)){pen=false;return}
   path+=(pen?'L':'M')+X(x).toFixed(2)+' '+Y(y).toFixed(2);pen=true
  });
  html+='<path d="'+path+'" fill="none" stroke="'+a.c+'" stroke-width="'+(a.width||1.8)+'" stroke-linejoin="round" '+(a.dashed?'stroke-dasharray="6 3"':'')+'/>';
 }
 for(const m of marks)if(m.y!=null)html+='<circle cx="'+X(m.x)+'" cy="'+Y(m.y)+'" r="4.3" stroke="white" stroke-width="1.4" fill="'+m.c+'"/>';
 svg.innerHTML=html
}
const demos={};
// rqScope places the real-space diameter W at a 4% inset from the lower left.
function windowCircle(r,x=12+r,y=288-r){
 const attr=' cx="'+x+'" cy="'+y+'" r="'+r+'"';
 return '<circle class="lf-edge"'+attr+'/><circle class="lf-circle"'+attr+'/>';
}
const windowDiameter=(w,span)=>windowCircle(150*w/span);
const rightBar=(v,unit)=>'<g transform="translate('+(258-v)+' -241)">'+bar(v,unit)+'</g>';
demos.filtering=d=>{
 let w=80,point=null;
 const s=scale('signed','−0.12','Height','0.12');
 const refs={input:'Simulated topograph',truth:'Imposed stripes',stripePeaks:'Topograph FFT',ctrlPeaks:'Control FFT'};
 panel(range('width','Filter window <i>W</i>',40,120,w,4)+dropdown('source','Compare',Object.entries(refs)),
 view('input','Simulated topograph',scale('height','−2','Height','2.8'))+view('signal','Filtered',s)+view('blank','Filtered control',s),
 '<span id="filterGuide"></span> Both filtered maps share a height scale. Some colours saturate below 80 Å.');
 $('.controls').classList.add('lf-params');
 function redraw(){
  const ref=$('#source').value,fft=ref.endsWith('Peaks');
  $('#input-title').textContent=refs[ref];
  $('#input-scale').innerHTML=fft?scale('blue','0','Relative |FFT| (log)','1'):ref==='truth'?s:scale('height','−2','Height','2.8');
  $('#filterGuide').innerHTML=fft?'The four bright spots on the horizontal and vertical axes are lattice Bragg peaks. The circles mark the stripe filter at half height. Both FFTs use the same logarithmic scale.':'The circle marks the real-space diameter <i>W</i>. Choose an FFT to see how increasing <i>W</i> narrows the filter around the stripe frequencies.';
  const mark=point?line(point[0]*300,0,point[0]*300,300)+line(0,300-300*point[1],300,300-300*point[1]):'';
  // SVG units per cycle/nm. The displayed DC bin is exactly at (150,150).
  const qScale=300/(d.fft.bins*d.fft.binPerNm);
  const rings=[-1,1].flatMap(i=>[-1,1].map(j=>windowCircle(20*Math.LN2*qScale/w,150+i*.5*qScale,150+j*.5*qScale))).join('');
  const reciprocal='<g class="filter-rings">'+rings+'</g><g transform="translate(39 0)">'+bar(qScale,'1 nm⁻¹')+'</g>';
  paint('input',d[ref],fft?reciprocal:windowDiameter(w,192)+rightBar(300*5/19.2,'5 nm')+mark);
  paint('signal',d['ord'+w],mark);paint('blank',d['bg'+w],mark);
  out('<span>'+(fft?'Filter radius '+fmt(20*Math.LN2/w,3)+' nm⁻¹ &nbsp; · &nbsp; Centres (±0.50, ±0.50) nm⁻¹':'Gaussian FWHM '+fmt(w/Math.PI,1)+' Å &nbsp; · &nbsp; Field 19.2 nm')+'</span><span>'+(point?'x = '+fmt(point[0]*19.2)+' nm &nbsp; y = '+fmt(point[1]*19.2)+' nm':fft?'Lattice Bragg peaks ≈ 2.5 nm⁻¹':'Point to a map to compare positions')+'</span>')
 }
 function attach(id){
  pointer(id,(x,y)=>{point=[x,y];redraw()},(dx,dy)=>{point=point||[.5,.5];point=[clamp(point[0]+dx/240,0,1),clamp(point[1]+dy/240,0,1)];redraw()},'Compare positions with the arrow keys',true);
  $('#'+id).onpointerleave=e=>{if(e.pointerType==='mouse'){point=null;redraw()}};
 }
 for(const id of ['input','signal','blank'])attach(id);
 $('#source').onchange=e=>{
  point=null;
  if(e.target.value.endsWith('Peaks')){
   const f=$('#input');f.classList.remove('focusable');
   for(const k of ['aria-label','role','tabindex'])f.removeAttribute(k);
   f.onpointerdown=f.onpointermove=f.onkeydown=f.onpointerleave=null;
  }else attach('input');
  redraw()
 };
 slide('width',v=>{w=v;redraw();return w+' Å'})();
};
demos.lockin=d=>{
 let x=96,y=96,probe;
 panel(range('lockWidth','Gaussian window <i>W</i>',.8,4.8,2.4,.2)+dropdown('direction','Reference',[['A','A · x direction'],['B','B · y direction']]),
  view('lockImage','Topograph',scale('height','−28','Height (pm)','28'))+
  view('lockAmp','Local amplitude',scale('heat','0','Amplitude (pm)','28'))+
  view('lockPhase','Local phase',scale('phase','−π','Phase (rad)','π')),
  'Drag the cursor on any map to read both values at the same point. The circle shows the window diameter <i>W</i>. The two reference waves run along x and y at 2.5 cycles/nm. Amplitudes use rqScope’s Correct Amp calibration.');
 $('.controls').classList.add('lf-params');
 const update=slide('lockWidth',w=>{
  const dir=$('#direction').value,f=d[dir][Math.round(w*5)-4];
  if(probe?.frame!==f){
   const bytes=Uint8Array.from(atob(f.probe),c=>c.charCodeAt(0));
   probe={frame:f,bytes:new DataView(bytes.buffer)};
  }
  const offset=(192*y+x)*4,amp=probe.bytes.getInt16(offset,true)/1000,phase=probe.bytes.getInt16(offset+2,true)/1000;
  const a=300*(x+.5)/192,b=300-300*(y+.5)/192;
  const mark=line(a-8,b,a+8,b)+line(a,b-8,a,b+8);
  paint('lockImage',d.input,windowDiameter(w,9.6)+rightBar(300*2/9.6,'2 nm')+mark);
  paint('lockAmp',f.amp,mark);paint('lockPhase',f.phase,mark);
  out('<span>('+fmt((x-96)*.05)+', '+fmt((y-96)*.05)+') nm &nbsp; · &nbsp; Amplitude '+fmt(amp,3)+' pm &nbsp; · &nbsp; Phase '+signed(phase,3)+' rad</span><span>Gaussian FWHM '+fmt(w/Math.PI)+' nm</span>');
  return fmt(w,1)+' nm'
 });
 function move(i,j){x=clamp(i,0,191);y=clamp(j,0,191);update()}
 for(const id of ['lockImage','lockAmp','lockPhase'])pointer(id,(u,v)=>move(Math.floor(u*192),Math.floor(v*192)),(i,j)=>move(x+i,y+j),'Move the probe with the arrow keys');
 $('#direction').onchange=update;update()
};
demos.profiles=d=>{
 let x=146,y=109;
 panel(range('col','Column',0,255,x)+range('row','Row',0,255,y),
 view('surf','Surface height',scale('moss','−36','Height (pm)','36'))+'<div id="profile-traces" class="trace-stack">'+plot('across','Horizontal profile (pm)')+plot('along','Vertical profile (pm)')+'</div>',
 'The two profiles pass through the same sample on a 256 × 256 grid. Drag the crosshair or focus the image and use the arrow keys. The height scale is fixed for both profiles.','split');
 const pos=i=>-4.8+.0375*i;
 function redraw(){
  const X=300*(x+.5)/256,Y=300-300*(y+.5)/256,z=d.z[y][x];
  paint('surf',d.surface,line(0,Y,300,Y,'#ffe89d')+line(X,0,X,300,'#85f6ff')+bar(62.5,'2 nm'));
  for(const [tag,i] of [['col',x],['row',y]]){$('#'+tag).value=i;$('#'+tag+'-out').textContent=i}
  const trace=(id,values,i,c,unit)=>chart(id,[{y:values,c,width:1.4}],[-4.8,4.7625],[-36,36],[-4,-2,0,2,4],[-30,0,30],unit,[{x:pos(i),y:z,c}],.32);
  trace('across',d.z[y],x,amber,'x (nm)');trace('along',d.z.map(r=>r[x]),y,blue,'y (nm)');
  out('<span>x = '+fmt(pos(x),3)+' nm &nbsp; · &nbsp; y = '+fmt(pos(y),3)+' nm</span><span>Height '+fmt(z,2)+' pm</span>');
 }
 $('#col').oninput=e=>{x=+e.target.value;redraw()};$('#row').oninput=e=>{y=+e.target.value;redraw()};
 pointer('surf',(u,v)=>{x=clamp(Math.floor(u*256),0,255);y=clamp(Math.floor(v*256),0,255);redraw()},(dx,dy)=>{x=clamp(x+dx,0,255);y=clamp(y+dy,0,255);redraw()},'Move the cursor with the arrow keys');
 reflow=redraw;redraw();
};
demos.linecuts=d=>{
 let fft=false;
 panel(range('bias','Bias',-10,10,1.25,.25)+select('mode','Cut view',[[0,'Position'],[1,'Fourier']],0),
 view('map','Conductance',scale('heat','0.30','Signal','1.82'))+view('horizontal','Horizontal cut')+view('vertical','Vertical cut'),
 'Each spectrum in the position view is divided by its own mean. In the Fourier view the colour shows the saved spatial Fourier magnitude on a log(1 + magnitude) scale. Bias increases upwards from −10 to +10 mV.');
 const redraw=slide('bias',v=>{
  const i=Math.round((v+10)*4),y=300-(i+.5)*300/81,c=72.5*300/144;
  paint('map',d.images[i],line(0,300-c,300,300-c,'#92f4f5')+line(c,0,c,300,'#ffdf78')+bar(300*5/18,'5 nm'));
  for(const [id,ax,col] of [['horizontal','H','#92f4f5'],['vertical','V','#ffdf78']]){
   $('#'+id+'-title').innerHTML='<span class="swatch" style="background:'+(ax==='H'?'#14aaaf':'#dda315')+'"></span>'+(ax==='H'?'Horizontal':'Vertical')+(fft?' FFT':' cut');
   paint(id,d[ax+(fft?'F':'')],line(0,y,300,y,col));
   $('#'+id+'-scale').innerHTML=fft?scale('blue','0','Magnitude','18.6'):scale('heat','0.45','Normalised','1.70');
  }
  out('<span>Bias '+signed(v)+' mV &nbsp; · &nbsp; Field of view 18 nm</span><span>'+(fft?'Horizontal axis &nbsp; −4 to +4 cycles/nm':'Horizontal axis &nbsp; 0 to 18 nm')+'</span>');
  return signed(v)+' mV'
 });
 choices('mode',v=>{fft=v==='1';redraw()});redraw()
};
demos.alignment=d=>{
 let mean=false,centred=false;
 panel(range('site','Position',0,32,24)+select('stack-view','Map',[[0,'Original'],[1,'Aligned']],0)+select('combine','Trace',[[0,'Local'],[1,'Mean']],0),
 view('stack','Spectra along the line',scale('heat','0.15','Signal','1.45'))+plot('peaks','Spectral intensity',key([[blue,'Original'],[amber,'Aligned']])),
 'The alignment shifts a copy of each spectrum so that its fitted peak lies at zero. The original coordinates are preserved. The aligned mean is drawn only where every shifted spectrum has support. Grey areas fall outside the sampled range. Both axes use model units.','split');
 const redraw=slide('site',i=>{
  const h=300-(i+.5)*300/33;
  const a=mean?d.meanRaw:d.ribbon[i],b=mean?d.meanAligned:d.alignedScan[i];
  $('#stack-title').textContent=centred?'Aligned spectra':'Original spectra';
  paint('stack',centred?d.alignedScanImg:d.ribbonImg,mean?'':line(0,h,300,h));
  chart('peaks',[{y:a,c:blue,width:2.2},{y:b,c:amber,width:2.2}],[-3,3],[0,1.55],[-3,-2,-1,0,1,2,3],[0,.5,1,1.5],'Spectral coordinate',mean?[]:[{x:d.fitCentre[i],c:blue},{x:0,c:amber}]);
  out(mean?'Mean of 33 spectra &nbsp; · &nbsp; Shared interval −1.8 to +1.8':'Selected position '+fmt(-1+i/16,3)+' &nbsp; · &nbsp; Fitted centre '+fmt(d.fitCentre[i])+' → 0');
  return mean?'All':fmt(-1+i/16,3)
 });
 choices('stack-view',v=>{centred=v==='1';redraw()});
 choices('combine',v=>{mean=v==='1';$('#site').disabled=mean;redraw()});
 reflow=redraw;redraw()
};
demos.qpi=d=>{
 let radial=false;
 panel(range('bias','Bias',-7,10,-5)+select('disp','Dispersion',[[0,'Centre cut'],[1,'Radial mean']],0),
 view('realspace','Conductance contrast',scale('signed','−0.03','Signal','0.03'))+view('qmap','Fourier magnitude',scale('blue','0','Magnitude','160'))+view('dispersion','Centre cut'),
 'The real-space map is mean-centred. Its colours saturate beyond ±0.03. The Fourier views use log(1 + magnitude) for display. The white line marks the selected bias on the vertical axis (−10 to +10 mV). The dashed ring marks the saved radial maximum where one was extracted.');
 const redraw=slide('bias',v=>{
  const i=v+7,r=d.peaks[i],y=300-(100.5+10*v)*300/201;
  paint('realspace',d.maps[i],bar(300*10/40.96,'10 nm'));
  paint('qmap',d.ffts[i],(r==null?'':ring(300*r*40.96/181))+bar(300*40.96/181,'1 nm⁻¹'));
  $('#dispersion-title').textContent=radial?'Radial mean':'Centre cut';
  paint('dispersion',radial?d.radial:d.cut,line(0,y,300,y));
  $('#dispersion-scale').innerHTML=scale('blue','0','Magnitude',radial?'165':'235');
  out('<span>'+(r==null?'No ring marked at this bias':'Ring radius '+fmt(r,3)+' cycles/nm')+'</span><span>'+(radial?'Radius &nbsp; 0 to 2.20':'qₓ at qᵧ = 0 &nbsp; −2.20 to 2.20')+' cycles/nm</span>');
  return signed(v,0)+' mV'
 });
 choices('disp',v=>{radial=v==='1';redraw()});redraw()
};
demos.drift=d=>{
 let original=false;
 const cap=scale('heat','0','√ relative magnitude','1');
 panel(range('windowWidth','Gaussian window <i>W</i>',d.min,d.max,d.default,d.step)+
       select('lfView','View',[['original','Original'],['corrected','Corrected']],'corrected'),
  view('lfLattice','Corrected lattice',scale('height','−1.8','Height','2.42'))+
  view('lfX','FFT · x Bragg peak',cap)+view('lfY','FFT · y Bragg peak',cap),
  '<span id="lfNote" role="status"></span>The circle marks the window diameter <i>W</i> on a 20<i>a</i> crop. Both FFT views use the central 80<i>a</i> and the same square-root scale. Counts cover the full 96<i>a</i> scan.');
 $('#experiment .controls').classList.add('lf-params');
 const control=$('#windowWidth');
 $('#values').setAttribute('aria-live','polite');
 function render(){
  const w=+control.value,frame=d.frames[original?'original':String(Math.round(w*10))];
  $('#lfLattice-title').textContent=original?'Original lattice':'Corrected lattice';
  $('#lfX-title').textContent='FFT · x Bragg peak';
  $('#lfY-title').textContent='FFT · y Bragg peak';
  paint('lfLattice',frame[0],original?'':windowDiameter(w,20));
  paint('lfX',frame[1]);paint('lfY',frame[2]);
  const label=fmt(w,1)+' a';
  $('#windowWidth-out').textContent=label;
  control.setAttribute('aria-valuetext',fmt(w,1)+' lattice periods');
  for(const b of $('#lfView').children)b.setAttribute('aria-pressed',String((b.dataset.v==='original')===original));
  const hint=original?'Original scan · no correction applied':'Gaussian FWHM = <i>W</i> / π = '+fmt(w/Math.PI)+' <i>a</i>';
  const counts=original?null:d.counts[String(Math.round(w*10))];
  const info=original?'Move the slider to restore correction':'Phase singularities &nbsp; Q<sub>A</sub> '+counts[0]+' &nbsp;·&nbsp; Q<sub>B</sub> '+counts[1];
  $('#lfNote').textContent=counts?.some(n=>n>0)?'The simulated lattice has no dislocations. At this window size, phase winding can leave local breaks in the correction.':'';
  out('<span>'+hint+'</span><span class="lf-hint" id="lfCounts">'+info+'</span>');
 }
 control.oninput=()=>{original=false;render()};
 choices('lfView',v=>{original=v==='original';render()});
 render()
};
demos.strain=d=>{
 let order='0';
 panel(select('order','Background',[[0,'No subtraction'],[2,'Quadratic subtraction']],0),
 view('shear','Shear strain',scale('signed','−1.7','Shear (%)','1.7'))+plot('diagonal','Shear along the diagonal (%)',key([[teal,'Estimated'],[amber,'Imposed reference']])),
 'The displacement field is fixed. Changing the background treatment changes which variations remain in the strain map. The two profiles use the same background treatment. Distance increases from the lower left to the upper right.','split');
 function redraw(){
  paint('shear',d['map'+order],line(0,300,300,0,'white',true)+bar(300*2/10.3,'2 nm'));
  chart('diagonal',[{x:d.x,y:d['diagRef'+order],c:amber,dashed:true,width:2.4},{x:d.x,y:d['diag'+order],c:teal,width:2.1}],[d.x[0],d.x.at(-1)],[-1,2.2],[-6,-3,0,3,6],[-1,0,1,2],'Distance (nm)');
  out(order==='0'?'The broad background and the boundary both contribute to the profile.':'Subtracting the quadratic background changes the baseline on either side of the boundary.')
 }
 choices('order',v=>{order=v;redraw()});reflow=redraw;redraw()
};
demos.moire=d=>{
 const names={square:'Square',honeycomb:'Graphene (honeycomb)',triangular:'Triangular',kagome:'Kagome'};
 panel(range('angle','Twist angle',1,10,3,.5)+dropdown('latticeType','Lattice',Object.entries(names)),
  view('lattice','Stacking contrast')+view('fft','FFT · moiré peaks',scale('blue','0','√ relative magnitude','1')),
  'The geometric period for two identical layers is <i>a</i> / [2 sin(θ/2)]. The graphene example models atomic positions and stacking contrast. The FFT shows the central region after mean subtraction and Hann windowing.'+
  '<details class="log-calls"><summary>Match this view in rqScope</summary><p id="moireParams"></p>'+
  '<p>The simulator retains the mean in its full FFT. To see the low-frequency peaks shown here, run these lines after updating the map and zoom in on the central 97 × 97 pixels.</p>'+
  '<code>Duplicate/O MoireMap sqAC\nWaveStats/Q MoireMap\nsqAC-=V_avg\nFFTrmoire(sqAC,2)</code></details>','two');
 $('.controls').classList.add('lf-params');
 const menu=$('#latticeType'),ticket=generation;
 let series=d,selection=0;
 const redraw=slide('angle',v=>{
  const [top,ft]=series.frames[Math.round(2*v)-2];
  $('#lattice-scale').innerHTML=scale('height',series.lo,'Height',series.hi);
  paint('lattice',top,bar(300*5/(640*series.dx),'5 nm'));
  paint('fft',ft,bar(300*.5/(97*series.dq),'0.5 nm⁻¹'));
  const period=.1*series.a/(2*Math.sin(v*Math.PI/360));
  const form=series.mode==='honeycomb'?'Honeycomb':names[series.mode],s=series.a/3.5;
  $('#moireParams').innerHTML='Set both layers to <b>'+form+'</b> with <i>a</i> = '+fmt(series.a)+' Å. Use θ = '+fmt(v,1)+'°, φ = 0°, N = 640, L = '+Math.round(series.field*10)+' Å, σ<sub>atom</sub> = '+Number((.95*s).toPrecision(15))+' Å, ξ<sub>stack</sub> = '+Number((.90*s).toPrecision(15))+' Å and A<sub>M</sub> = 2.';
  out('<span>Geometric period '+fmt(period)+' nm</span><span>Two layers &nbsp; · &nbsp; <i>a</i> = '+fmt(series.a)+' Å &nbsp; · &nbsp; Field '+series.field+' nm</span>');
  return fmt(v,1)+'°'
 });
 menu.onchange=async()=>{
  const mode=menu.value,id=++selection;
  const key=mode==='square'?'moire':'moire-'+mode;
  const live=()=>generation===ticket&&id===selection;
  root.setAttribute('aria-busy','true');
  $('#angle').disabled=true;
  out('Loading '+names[mode]+'…');
  try{
   const next=await fetchTopic(key);
   if(!live())return;
   series=next;redraw();
  }catch(e){
   if(!live())return;
   menu.value=series.mode;out('Could not load the selected lattice. Select it again to retry.');
  }finally{
   if(live()){
    $('#angle').disabled=false;root.removeAttribute('aria-busy');
   }
  }
 };
 redraw()
};
demos.log=d=>{
 const base=scale('heat','0.30','Signal','1.82');
 function average(id,title,n,last,end){
  return view(id,title+' · '+n+' layers',base+
   '<div class="run-info"><span>Requested</span><b>1.10–'+last+' mV</b><span>Averaged</span><b>1.00–'+end+' mV</b></div>'+
   '<div class="samples" id="'+id+'-track" aria-hidden="true"></div><div class="includes" id="'+id+'-status"></div>');
 }
 panel(range('layer','Inspect layer',1,3.5,3,.25),
  view('single','Selected layer',base)+average('first','First mean',7,'2.40','2.50')+average('second','Second mean',11,'3.40','3.50'),
  'The grid is sampled every 0.25 mV. rqScope rounds each requested limit to the nearest sampled bias. The bars show the layers used in each saved mean. The orange marker follows the selected layer.'+
  '<details class="log-calls"><summary>Compare the recorded commands</summary><code>RQS_MeanLayers(vw_G, 1.1, <mark>2.4</mark>, 2)</code><code>RQS_MeanLayers(vw_G, 1.1, <mark>3.4</mark>, 2)</code></details>');
 slide('layer',v=>{
  const index=Math.round((v-1)*4);
  $('#single-title').textContent='Layer at '+fmt(v)+' mV';
  paint('single',d.layers[index],bar(300*5/18,'5 nm'));
  for(const [id,n,a] of [['first',7,d.First],['second',11,d.Second]]){
   paint(id,a);
   $('#'+id+'-track').innerHTML=d.layers.map((_,i)=>'<i class="'+(i<n?'used ':'')+(i===index?'active':'')+'"></i>').join('');
   const label=$('#'+id+'-status');
   label.classList.toggle('in',index<n);
   label.textContent=(index<n?'Includes ':'Excludes ')+fmt(v)+' mV';
  }
  out('<span>'+fmt(v)+' mV '+(index<7?'contributes to both averages.':'is one of the four layers added in the second run.')+'</span>');
  return fmt(v)+' mV'
 })()
};
route();
})();
