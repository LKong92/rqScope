// A synthetic square lattice sampled on 128 × 128 pixels. Its Fourier image is
// a 2D FFT of the mean-subtracted, Hann-windowed field, centered and cropped.
(() => {
  const n=128, tau=2*Math.PI, h=n/2, range=document.getElementById('spacing');
  const real=document.getElementById('real'),fourier=document.getElementById('fourier');
  const re=new Float64Array(n*n),im=new Float64Array(n*n),wav=new Float64Array(n*n);
  const window1D=Float64Array.from({length:n},(_,j)=>.5-.5*Math.cos(tau*j/(n-1)));
  function fft(k,d) {
    for(let i=1,j=0;i<n;i++){
      let bit=h;
      while(j&bit){j^=bit;bit>>=1;}
      j^=bit;
      if(i<j) {
        const a=k+i*d,b=k+j*d;
        [re[a],re[b]]=[re[b],re[a]];[im[a],im[b]]=[im[b],im[a]];
      }
    }
    for(let step=2;step<=n;step*=2)for(let t=0;t<step/2;t++){
      const c=Math.cos(-tau*t/step),s=Math.sin(-tau*t/step);
      for(let j=t;j<n;j+=step){
        const a=k+d*j,b=a+d*step/2, u=c*re[b]-s*im[b],v=c*im[b]+s*re[b];
        re[b]=re[a]-u;im[b]=im[a]-v;re[a]+=u;im[a]+=v;
      }
    }
  }
  const lut=[[6,29,52],[12,61,90],[16,105,131],[36,161,168],[103,210,192],[198,238,199],[255,230,152],[255,251,221]];
  function paint(canvas,dim,fn) {
    const small=document.createElement('canvas');small.width=dim;small.height=dim;
    const c=small.getContext('2d'),image=c.createImageData(dim,dim);
    for(let y=0;y<dim;y++)for(let x=0;x<dim;x++) {
      const v=Math.min(.9999,Math.max(0,fn(x,y)))*(lut.length-1), a=Math.floor(v), k=(y*dim+x)*4;
      for(let l=0;l<3;l++)image.data[k+l]=lut[a][l]+(v-a)*(lut[a+1][l]-lut[a][l]);
      image.data[k+3]=255;
    }
    c.putImageData(image,0,0);
    const ctx=canvas.getContext('2d');ctx.imageSmoothingQuality='high';ctx.drawImage(small,0,0,512,512);
    return ctx;
  }
  function draw(){
    const a=Number(range.value),w=tau/a,c=Math.cos(.32),s=Math.sin(.32);
    let avg=0;
    for(let y=0;y<n;y++)for(let x=0;x<n;x++){
      const i=y*n+x,u=(x-h)*c+(y-h)*s,v=-(x-h)*s+(y-h)*c;
      const f=Math.cos(w*u)+Math.cos(w*v);
      wav[i]=Math.exp(.86*(f-2))+.055*Math.cos(w*u/3.9+.8)*Math.sin(w*v/4.7);
      avg+=wav[i];
    }
    avg/=n*n;
    for(let y=0;y<n;y++)for(let x=0;x<n;x++){
      const i=y*n+x;re[i]=(wav[i]-avg)*window1D[x]*window1D[y];im[i]=0;
    }
    for(let i=0;i<n;i++)fft(i*n,1);
    for(let i=0;i<n;i++)fft(i,n);
    const r=paint(real,n,(x,y)=>(wav[y*n+x]+.045)*.94);
    r.shadowColor="#082234";r.shadowBlur=6;r.fillStyle='white';r.fillRect(28,478,80,6);r.font='600 21px system-ui';r.fillText('20 px',29,467);
    const q=paint(fourier,57,(x,y)=>{
      const i=(y-28+n)%n*n+(x-28+n)%n;
      return Math.log1p(.37*Math.hypot(re[i],im[i]))/5.1;
    });
    q.strokeStyle='#dafbff61';q.lineWidth=1.5;q.beginPath();q.moveTo(0,256);q.lineTo(512,256);q.moveTo(256,0);q.lineTo(256,512);q.stroke();
    const rad=512/57*n/a;
    q.strokeStyle='#d6ffffc0';q.setLineDash([5,6]);q.lineWidth=2;q.beginPath();q.arc(256,256,rad,0,tau);q.stroke();
    q.setLineDash([]);q.fillStyle='white';q.font='italic 32px Georgia';q.fillText('q',269+rad*c,256+rad*s-21);
    document.getElementById('period').textContent=a+' px';
    document.getElementById('freq').textContent='First-order radius '+(1/a).toFixed(3)+' cycles/px';
  }
  range.addEventListener('input',draw);draw();
})();
