#pragma TextEncoding = "UTF-8"
#pragma rtGlobals=3


// Local interpolation, LF inversion and display code for the C6 module.
Function R6Resample(src,xyz,dest,nx,ny,geometry)
	Wave src,xyz
	String dest,geometry
	Variable nx,ny
	Variable w=DimSize(src,0), h=DimSize(src,1)
	nx=floor(nx)
	ny=floor(ny)
	if (w<2 || h<2 || nx<2 || ny<2 || DimSize(xyz,0)!=w*h || DimSize(xyz,1)!=3)
		Abort "Resampling needs one coordinate pair per source pixel and two nondegenerate axes."
	endif
	if (cmpstr(geometry,"LF")!=0)
		Abort "C6 displacement grid required."
	else
		// LF and LFt pass physical r-u coordinates. Heights belong to this layer.
		Variable dx=DimDelta(src,0), dy=DimDelta(src,1)
		Variable x0=DimOffset(src,0), y0=DimOffset(src,1)
		Make/FREE/D/N=(w,h) ux,uy,plane
		MultiThread ux[][]=p-(xyz[p+q*w][0]-x0)/dx
		MultiThread uy[][]=q-(xyz[p+q*w][1]-y0)/dy
		MultiThread plane[][]=xyz[p+q*w][2]
		// Start near the global translation, including any unwrapped lattice periods.
		WaveStats/Q ux
		Variable bx=round(V_avg)
		WaveStats/Q uy
		Variable by=round(V_avg)
		Make/O/D/N=(nx,ny) $dest
		Wave/D lfOut=$dest
		MultiThread lfOut[][]=R6ResampleLF(plane,ux,uy,p*(w-1)/(nx-1),q*(h-1)/(ny-1),bx,by)
		return 0
	endif

End

ThreadSafe Function R6ResampleLF(z,ux,uy,col,row,bx,by)
	Wave/D z,ux,uy
	Variable col,row,bx,by
	Variable mx=DimSize(z,0)-1, my=DimSize(z,1)-1
	Variable sx=col+bx, sy=row+by, it,ix,iy,fx,fy,lo,hi
	for (it=0; it<4; it+=1)
		sx=limit(sx,0,mx)
		sy=limit(sy,0,my)
		ix=min(floor(sx),mx-1)
		iy=min(floor(sy),my-1)
		fx=sx-ix
		fy=sy-iy
		lo=ux[ix][iy]+fx*(ux[ix+1][iy]-ux[ix][iy])
		hi=ux[ix][iy+1]+fx*(ux[ix+1][iy+1]-ux[ix][iy+1])
		sx=col+lo+fy*(hi-lo)
		lo=uy[ix][iy]+fx*(uy[ix+1][iy]-uy[ix][iy])
		hi=uy[ix][iy+1]+fx*(uy[ix+1][iy+1]-uy[ix][iy+1])
		sy=row+lo+fy*(hi-lo)
	endfor
	return R6ResampleCubic(z,sx,sy)
End

ThreadSafe Function R6ResampleKeys(va,vb,vc,vd,t)
	Variable va,vb,vc,vd,t
	if (t==0)
		return vb
	endif
	if (t==1)
		return vc
	endif
	if (numtype(va))
		va=vb
	endif
	if (numtype(vd))
		vd=vc
	endif
	return vb+0.5*t*((vc-va)+t*((2*va-5*vb+4*vc-vd)+t*(-va+3*vb-3*vc+vd)))
End

ThreadSafe Function R6ResampleCubic(z,sx,sy)
	Wave z
	Variable sx,sy
	Variable mx=DimSize(z,0)-1, my=DimSize(z,1)-1
	if (numtype(sx+sy) || sx < -1e-10 || sy < -1e-10 || sx>mx+1e-10 || sy>my+1e-10)
		return NaN
	endif
	sx=limit(sx,0,mx)
	sy=limit(sy,0,my)
	Variable ix=min(floor(sx),mx-1), iy=min(floor(sy),my-1)
	Variable xm=max(ix-1,0), xp=min(ix+2,mx), ym=max(iy-1,0), yp=min(iy+2,my)
	Variable fx=sx-ix
	Variable v0=R6ResampleKeys(z[xm][ym],z[ix][ym],z[ix+1][ym],z[xp][ym],fx)
	Variable v1=R6ResampleKeys(z[xm][iy],z[ix][iy],z[ix+1][iy],z[xp][iy],fx)
	Variable v2=R6ResampleKeys(z[xm][iy+1],z[ix][iy+1],z[ix+1][iy+1],z[xp][iy+1],fx)
	Variable v3=R6ResampleKeys(z[xm][yp],z[ix][yp],z[ix+1][yp],z[xp][yp],fx)
	return R6ResampleKeys(v0,v1,v2,v3,sy-iy)
End

Function R6GridInterp(name,xpoint,ypoint)
    String name
    Variable xpoint,ypoint
    Wave src=$name
    Variable nx=DimSize(src,0),ny=DimSize(src,1)
    if (nx<2 || ny<2 || xpoint<2 || ypoint<2)
        Abort "FFT grid is too small."
    endif
    String name1=name+"1",name2=name+"_INTER"
    Make/O/S/N=(nx,ypoint) $name1
    Wave mid=$name1
    Make/O/S/N=(xpoint,ypoint) $name2
    Wave dst=$name2
    Make/FREE/D/N=(ypoint) indsY,relY
    Make/FREE/D/N=(xpoint) indsX,relX
    Variable scaleY=(ny-1)/(ypoint-1),scaleX=(nx-1)/(xpoint-1)
    indsY=min(floor(p*scaleY),ny-2)
    relY=p*scaleY-indsY[p]
    relY[ypoint-1]=1
    indsX=min(floor(p*scaleX),nx-2)
    relX=p*scaleX-indsX[p]
    relX[xpoint-1]=1
    MultiThread mid[][]=src[p][indsY[q]]+relY[q]*(src[p][indsY[q]+1]-src[p][indsY[q]])
    MultiThread dst[][]=mid[indsX[p]][q]+relX[p]*(mid[indsX[p]+1][q]-mid[indsX[p]][q])
    SetScale/I x,DimOffset(src,0),DimOffset(src,0)+DimDelta(src,0)*(nx-1),"",dst
    SetScale/I y,DimOffset(src,1),DimOffset(src,1)+DimDelta(src,1)*(ny-1),"",dst
End

Function R6Histogram(name[,lckView])
	String name
	Variable lckView
	Wave data = $name
	WaveStats/Q data
	Variable span = V_max - V_min
	// Some older clients read W_coef directly. Never expose a previous fit on failure.
	if (V_npnts < 5 || numtype(span) || span <= 0 || V_numNaNs || V_numINFs)
		Make/O/D/N=4 W_coef = NaN
		return 0
	endif
//	Variable mdian = median(data), width = span/1000
	Variable mdian, width = span/1000
	if (lckView && WaveType(data)==2)
		// Match the original FP32 rounding of the two middle values.
		Make/FREE/S/N=1 lckCenter
		lckCenter[0] = StatsMedian(data)
		mdian = lckCenter[0]
	else
		mdian = median(data)
	endif
	String histn = "Hist_"+name
	Variable V_FitError = 0, pass, bins = 1000
	for (pass=0; pass<2; pass+=1)
		Variable firstBin = mdian-width*bins/2
		if (numtype(firstBin) || numtype(width) || width <= 0 || firstBin+width <= firstBin)
			break
		endif
		Make/O/N=(bins) $histn
		Histogram/B={firstBin,width,bins} data,$histn
		V_FitError = 0
		CurveFit/Q gauss, $histn/D
		if (V_FitError)
			break
		endif
		Wave/Z coef = $"W_coef"
		if (!WaveExists(coef) || numpnts(coef) < 4)
			break
		endif
		if (numtype(coef[2]) || numtype(coef[3]) || coef[3] <= 0)
			break
		endif
		bins = 200
		width = 10*coef[3]/bins
	endfor
	if (pass < 2)
		Make/O/D/N=4 W_coef = NaN
		return 0
	endif
	return 1
End

// C6. All q coordinates are cycles per axis unit. Phase uses +sin, as in LF.
// Pad only the far ends. Igor needs an even transform size.
Static Function/WAVE R6LowPass(data,widthQ)
    Wave data
    Variable widthQ
    Variable nx=DimSize(data,0), ny=DimSize(data,1)
    Variable px=3*nx+mod(nx,2), py=3*ny+mod(ny,2)
    FFT/FREE/PAD={px,py}/OUT=1/DEST=spec6 data
    MultiThread spec6*=(sqrt(pi)*widthQ)^(-1)*exp((-x^2-y^2)/(widthQ^2))
    IFFT/FREE/R/DEST=inverse6 spec6
    Make/FREE/D/N=(nx,ny) part6
    MultiThread part6[][]=inverse6[p][q]
    return part6
End

Static Function R6LockChannel(data,weight,qa,qb,widthQ,letter)
    Wave data,weight
    Variable qa,qb,widthQ
    String letter
    String ampName="r6Amp"+letter, phiName="r6Phi"+letter
    Duplicate/FREE data carrier6
    MultiThread carrier6=data*cos(2*pi*(qa*x+qb*y))
    Wave real6=R6LowPass(carrier6,widthQ)
    MultiThread carrier6=data*sin(2*pi*(qa*x+qb*y))
    Wave imag6=R6LowPass(carrier6,widthQ)
    Duplicate/O data $ampName,$phiName
    Wave amplitude6=$ampName, phase6=$phiName
    MultiThread amplitude6=sqrt((real6/weight)^2+(imag6/weight)^2)
    MultiThread phase6=atan2(imag6/weight,real6/weight)
    SetScale d,0,0,"rad",phase6
End

Static Function R6Contrast(first,second,third,outputName)
    Wave first,second,third
    String outputName
    Duplicate/O first $outputName
    Wave out6=$outputName
    // Compare each channel to the mean of the other two.
    MultiThread out6=(2*first+second+third)>0 ? (2*first-second-third)/(2*first+second+third) : NaN
    SetScale d,0,0,"",out6
End

// A complex transform exposes both signs of every reciprocal vector, even
// when the selected peak is on the negative half of the horizontal axis.
Static Function R6Band(data,full6,total6,qa,qb,widthQ,letter)
    Wave data
    Wave/C full6,total6
    Variable qa,qb,widthQ
    String letter
    Duplicate/FREE full6 slice6
    Wave/C band6=slice6
    Variable w2=widthQ^2, gain=1/(sqrt(pi)*widthQ)
    MultiThread band6*=gain*(exp(-((x-qa)^2+(y-qb)^2)/w2)+exp(-((x+qa)^2+(y+qb)^2)/w2))
    MultiThread total6+=band6
    IFFT/FREE/C/DEST=back6 band6
    Wave/C signal6=back6
    String outName="r6Ftd"+letter
    Duplicate/O data $outName
    Wave result6=$outName
    MultiThread result6[][]=real(signal6[p][q])
End

Static Function R6Filter(data,qs,widthQ)
    Wave data,qs
    Variable widthQ
    Variable nx=DimSize(data,0), ny=DimSize(data,1)
    Variable px=3*nx+mod(nx,2), py=3*ny+mod(ny,2), idx
    Make/FREE/D/C/N=(nx,ny) complex6
    CopyScales/P data,complex6
    MultiThread complex6=cmplx(data,0)
    FFT/FREE/PAD={px,py}/OUT=1/DEST=fullFFT6 complex6
    Duplicate/O fullFFT6 r6Spec
    Wave/C combined6=r6Spec
    MultiThread combined6=cmplx(0,0)
    for(idx=0;idx<3;idx+=1)
        R6Band(data,fullFFT6,combined6,qs[idx][0],qs[idx][1],widthQ,StringFromList(idx,"A;B;C;"))
    endfor
    // IFFT is linear. Summing the three individual images saves a fourth transform.
    Wave r6FtdA,r6FtdB,r6FtdC
    Duplicate/O data r6FtdAll
    MultiThread r6FtdAll=r6FtdA+r6FtdB+r6FtdC
End

Static Function R6GuardSource(src)
    Wave src
    String names6="r6AmpA;r6AmpB;r6AmpC;r6PhiA;r6PhiB;r6PhiC;r6FrA;r6FrB;r6FrC;r6FtdA;r6FtdB;r6FtdC;r6FtdAll;r6Spec;"
    names6+="r6UnA;r6UnB;r6UnC;r6ResA;r6ResB;r6ResC;r6Ux;r6Uy;r6LF;r6XX;r6YY;r6LF3D;"
    if(!cmpstr(GetWavesDataFolder(src,1),GetDataFolder(1)) && WhichListItem(NameOfWave(src),names6,";",0,0)>=0)
        Abort "Choose an input outside the current C6 output set."
    endif
End

// 1 lock-in, 2 Fourier filter, 3 combined, 4 lock-in followed by default LF.
Function R6Calc(src,qs,ww,mode)
    Wave src,qs
    Variable ww,mode
    R6GuardSource(src)
    Variable nx=DimSize(src,0), ny=DimSize(src,1), idx
    if(WaveDims(src)!=2 || nx<4 || ny<4 || !WaveType(src) || (WaveType(src) & 1))
        Abort "C6 needs a real 2D image with at least four samples per axis."
    endif
    if(numtype(ww+mode) || ww<=0 || mode<1 || mode>4 || mode!=round(mode) || DimDelta(src,0)==0 || DimDelta(src,1)==0)
        Abort "C6 needs a positive W, valid mode and calibrated axes."
    endif
    if(WaveDims(qs)!=2 || DimSize(qs,0)!=3 || DimSize(qs,1)!=2)
        Abort "C6 needs a 3 by 2 table of reciprocal vectors."
    endif
    for(idx=0;idx<3;idx+=1)
        if(numtype(qs[idx][0]+qs[idx][1]) || qs[idx][0]^2+qs[idx][1]^2==0)
            Abort "Select all three nonzero C6 peaks before processing."
        endif
    endfor
    WaveStats/Q src
    if(V_npnts!=nx*ny)
        Abort "C6 needs a finite input image. Fill missing pixels on a copy first."
    endif
    Variable widthQ=2*sqrt(ln(2))/ww
    Duplicate/FREE src data6
    Redimension/D data6
    if(mode!=2)
        Duplicate/FREE data6 ones6
        ones6=1
        Wave weight6=R6LowPass(ones6,widthQ)
        for(idx=0;idx<3;idx+=1)
            R6LockChannel(data6,weight6,qs[idx][0],qs[idx][1],widthQ,StringFromList(idx,"A;B;C;"))
        endfor
        Wave r6AmpA,r6AmpB,r6AmpC
        R6Contrast(r6AmpA,r6AmpB,r6AmpC,"r6FrA")
        R6Contrast(r6AmpB,r6AmpC,r6AmpA,"r6FrB")
        R6Contrast(r6AmpC,r6AmpA,r6AmpB,"r6FrC")
    endif
    if(mode==2 || mode==3)
        R6Filter(data6,qs,widthQ)
    endif
    if(mode==4)
        R6Drift(src,qs,1,1,1,1)
    endif
    return 0
End

// Walk the middle column first, then each row outwards from that column.
// Center each phase separately to remove the arbitrary integer branch and
// the constant basis phase of a non-Bravais motif (e.g. honeycomb).
Static Function R6Unwrap(phase6,lim6,outName)
    Wave phase6
    Variable lim6
    String outName
    Variable nx=DimSize(phase6,0),ny=DimSize(phase6,1),mid=floor(nx/2),ii,jj,diff6
    Duplicate/O phase6 $outName
    Wave un6=$outName
    for(jj=1;jj<ny;jj+=1)
        diff6=phase6[mid][jj]-phase6[mid][jj-1]
        un6[mid][jj]=un6[mid][jj-1]+diff6-(abs(diff6)>lim6 ? sign(diff6)*2*pi : 0)
    endfor
    Make/FREE/D/N=(ny) delta6
    Variable step6,prev6
    for(step6=-1;step6<=1;step6+=2)
        for(ii=mid+step6;ii>=0 && ii<nx;ii+=step6)
            prev6=ii-step6
            delta6=phase6[ii][p]-phase6[prev6][p]
            un6[ii][]=un6[prev6][q]+delta6[q]-(abs(delta6[q])>lim6 ? sign(delta6[q])*2*pi : 0)
        endfor
    endfor
    WaveStats/Q un6
    if(V_npnts!=nx*ny)
        Abort "Nonfinite local phase. Check the image and the selected C6 peaks."
    endif
    un6-=V_avg
End

Static Function/S R6GridKey(src)
    Wave src
    String key6
    sprintf key6,"%d,%d,%.17g,%.17g,%.17g,%.17g,%s,%s",DimSize(src,0),DimSize(src,1),DimOffset(src,0),DimOffset(src,1),DimDelta(src,0),DimDelta(src,1),WaveUnits(src,0),WaveUnits(src,1)
    return key6
End

// Fit phi_i = 2 pi (Q_ix ux + Q_iy uy) to all three measurements.
// The third row improves the estimate without adding a third displacement.
Function R6Drift(src,qs,ca,cb,cc,factor)
    Wave src,qs
    Variable ca,cb,cc,factor
    R6GuardSource(src)
    Variable nx=DimSize(src,0),ny=DimSize(src,1)
    Variable ox=round(nx*factor),oy=round(ny*factor)
    if(numtype(ca+cb+cc+factor) || ca<=0 || cb<=0 || cc<=0 || ca>2 || cb>2 || cc>2 || ox<2 || oy<2)
        Abort "C6 LF needs jump thresholds in (0,2] times pi and at least two output pixels per axis."
    endif
    Wave/Z pa=r6PhiA,pb=r6PhiB,pc=r6PhiC
    if(!WaveExists(pa) || !WaveExists(pb) || !WaveExists(pc))
        Abort "Run C6 lock-in before calculating the displacement."
    endif
    String grid6=R6GridKey(src)
    if(cmpstr(R6GridKey(pa),grid6) || cmpstr(R6GridKey(pb),grid6) || cmpstr(R6GridKey(pc),grid6))
        Abort "The C6 phase maps and source must share the same grid."
    endif
    Variable ax=qs[0][0],ay=qs[0][1],bx=qs[1][0],by=qs[1][1],cx=qs[2][0],cy=qs[2][1]
    Variable sxx=ax*ax+bx*bx+cx*cx,syy=ay*ay+by*by+cy*cy,sxy=ax*ay+bx*by+cx*cy
    Variable det6=sxx*syy-sxy*sxy
    if(numtype(det6) || det6<=1e-10*(sxx+syy)^2)
        Abort "C6 LF needs non-collinear reciprocal vectors."
    endif
    R6Unwrap(pa,ca*pi,"r6UnA")
    R6Unwrap(pb,cb*pi,"r6UnB")
    R6Unwrap(pc,cc*pi,"r6UnC")
    Wave ua=r6UnA,ub=r6UnB,uc=r6UnC
    Duplicate/O ua r6Ux,r6Uy,r6ResA,r6ResB,r6ResC
    MultiThread r6Ux=((syy*ax-sxy*ay)*ua+(syy*bx-sxy*by)*ub+(syy*cx-sxy*cy)*uc)/(2*pi*det6)
    MultiThread r6Uy=((sxx*ay-sxy*ax)*ua+(sxx*by-sxy*bx)*ub+(sxx*cy-sxy*cx)*uc)/(2*pi*det6)
    MultiThread r6ResA=ua-2*pi*(ax*r6Ux+ay*r6Uy)
    MultiThread r6ResB=ub-2*pi*(bx*r6Ux+by*r6Uy)
    MultiThread r6ResC=uc-2*pi*(cx*r6Ux+cy*r6Uy)
    SetScale d,0,0,WaveUnits(src,0),r6Ux
    SetScale d,0,0,WaveUnits(src,1),r6Uy
    Make/O/D/N=(nx*ny) r6XX,r6YY
    Variable x0=DimOffset(src,0),y0=DimOffset(src,1),dx=DimDelta(src,0),dy=DimDelta(src,1)
    MultiThread r6XX=x0+dx*mod(p,nx)-r6Ux[mod(p,nx)][floor(p/nx)]
    MultiThread r6YY=y0+dy*floor(p/nx)-r6Uy[mod(p,nx)][floor(p/nx)]
    Note/K r6XX,"rqScopeLFGrid=X,"+grid6+"\r"
    Note/K r6YY,"rqScopeLFGrid=Y,"+grid6+"\r"
    SetScale d,0,0,WaveUnits(src,0),r6XX
    SetScale d,0,0,WaveUnits(src,1),r6YY
    Make/FREE/D/N=(nx*ny,3) trip6
    trip6[][0]=r6XX[p]
    trip6[][1]=r6YY[p]
    trip6[][2]=src[mod(p,nx)][floor(p/nx)]
    R6Resample(src,trip6,"r6LF",ox,oy,"LF")
    Wave r6LF
    SetScale/P x,x0,dx*(nx-1)/(ox-1),WaveUnits(src,0),r6LF
    SetScale/P y,y0,dy*(ny-1)/(oy-1),WaveUnits(src,1),r6LF
    SetScale d,0,0,WaveUnits(src,-1),r6LF
    Note/K r6LF,note(src)
    return 0
End

Function R6Stack(cube)
    Wave cube
    R6GuardSource(cube)
    Wave/Z xx6=r6XX,yy6=r6YY
    if(!WaveExists(xx6) || !WaveExists(yy6))
        Abort "Generate the C6 LF displacement before correcting the stack."
    endif
    Variable nx=DimSize(cube,0),ny=DimSize(cube,1),layer
    if(WaveDims(cube)!=3 || (WaveType(cube) & 1) || numpnts(xx6)!=nx*ny || numpnts(yy6)!=nx*ny)
        Abort "C6 LF needs a real X,Y,layer stack on the same spatial grid."
    endif
    String grid6=R6GridKey(cube)
    if(cmpstr(StringByKey("rqScopeLFGrid",note(xx6),"=","\r"),"X,"+grid6) || cmpstr(StringByKey("rqScopeLFGrid",note(yy6),"=","\r"),"Y,"+grid6))
        Abort "The C6 LF field and stack must share X,Y origins, steps and units."
    endif
    Make/FREE/D/N=(nx*ny,3) trip6
    trip6[][0]=xx6[p]
    trip6[][1]=yy6[p]
    Duplicate/FREE cube corrected6
    Redimension/D corrected6
    String tmp6=UniqueName("r6Plane",1,0)
    for(layer=0;layer<DimSize(cube,2);layer+=1)
        trip6[][2]=cube[mod(p,nx)][floor(p/nx)][layer]
        R6Resample(cube,trip6,tmp6,nx,ny,"LF")
        Wave plane6=$tmp6
        corrected6[][][layer]=plane6[p][q]
        KillWaves plane6
    endfor
    Duplicate/O corrected6 r6LF3D
    return 0
End

// Sixfold projections in physical reciprocal coordinates. The invariant point is Q=0.
// Each row maps physical coordinates to source column and row. Ignore unsupported orbit samples.
ThreadSafe Function R6Orbit(src,tr,px,py,v0)
	Wave src,tr
	Variable px,py,v0
	Variable idx,val,total=0,used=0,nop=DimSize(tr,0)
	Variable mx=DimSize(src,0)-1,my=DimSize(src,1)-1,ix,iy,sx,sy,fx,fy,lo,hi
	if (numtype(v0)==0)
		total=v0
		used=1
	endif
	for (idx=0;idx<nop;idx+=1)
		// Interp2D may extrapolate just below index zero. Test both bounds explicitly.
		sx=tr[idx][0]*px+tr[idx][1]*py+tr[idx][4]
		sy=tr[idx][2]*px+tr[idx][3]*py+tr[idx][5]
		if (sx< -1e-10 || sy< -1e-10 || sx>mx+1e-10 || sy>my+1e-10)
			continue
		endif
		sx=abs(sx-round(sx))<1e-10 ? round(sx) : limit(sx,0,mx)
		sy=abs(sy-round(sy))<1e-10 ? round(sy) : limit(sy,0,my)
		ix=min(floor(sx),mx-1)
		iy=min(floor(sy),my-1)
		fx=sx-ix
		fy=sy-iy
		lo=fx==0 ? src[ix][iy] : (fx==1 ? src[ix+1][iy] : (1-fx)*src[ix][iy]+fx*src[ix+1][iy])
		hi=fx==0 ? src[ix][iy+1] : (fx==1 ? src[ix+1][iy+1] : (1-fx)*src[ix][iy+1]+fx*src[ix+1][iy+1])
		val=fy==0 ? lo : (fy==1 ? hi : (1-fy)*lo+fy*hi)
		if (numtype(val)==0)
			total+=val
			used+=1
		endif
	endfor
	return used>0 ? total/used : NaN
End

Function R6SymMap(src,dst,kind,angle)
	Wave src,dst
	Variable kind,angle
	Variable nop=kind==0 ? 5 : (kind==1 ? 11 : 1)
	Make/FREE/D/N=(nop,6) tr
	Variable idx,theta,flip
	for (idx=0;idx<nop;idx+=1)
		flip=(kind>1 || idx>=5)
		if (flip)
			// A reflection about alpha uses cos(2 alpha), sin(2 alpha).
			theta=2*angle+60*(kind>1 ? kind-2 : idx-5)
		else
			theta=60*(idx+1)
		endif
		theta*=pi/180
		tr[idx][0]=cos(theta)
		tr[idx][1]=(flip ? 1 : -1)*sin(theta)
		tr[idx][2]=sin(theta)
		tr[idx][3]=(flip ? -1 : 1)*cos(theta)
	endfor
	tr[][]=abs(tr[p][q])<1e-14 ? 0 : tr[p][q]
	tr[][0,1]/=DimDelta(src,0)
	tr[][2,3]/=DimDelta(src,1)
	tr[][4]=-DimOffset(src,0)/DimDelta(src,0)
	tr[][5]=-DimOffset(src,1)/DimDelta(src,1)
	CopyScales src,dst
	MultiThread dst[][]=R6Orbit(src,tr,x,y,src[p][q])
	return 0
End

Function R6CheckMap(src)
	Wave src
	if (WaveDims(src)!=2 || min(DimSize(src,0),DimSize(src,1))<2 || (WaveType(src) & 1))
		Abort "Choose a real two-dimensional FFT magnitude image."
	endif
	Variable ax
	for (ax=0;ax<2;ax+=1)
		Variable first=DimOffset(src,ax),step=DimDelta(src,ax)
		if (numtype(first+step) || step==0 || -first/step<0 || -first/step>DimSize(src,ax)-1)
			Abort "The FFT axes must contain Q = 0."
		endif
	endfor
	return 0
End

// kind 0 = C6, 1 = D6, 2...7 = one mirror at angle + 30*(kind-2) degrees.
Function R6Sym(src,kind,angle)
	Wave src
	Variable kind,angle
	R6CheckMap(src)
	if (numtype(angle+kind) || kind!=round(kind) || kind<0 || kind>7)
		Abort "Choose C6, D6 or a mirror axis and enter a finite angle in degrees."
	endif
	Make/FREE/D/N=(DimSize(src,0),DimSize(src,1)) projected
	R6SymMap(src,projected,kind,angle)
	Duplicate/O projected r6SymOut
	return 0
End

// The nine views use one contrast range taken from the input, never from a previous projection.
Function R6DemoUpdate(rebuild)
	Variable rebuild
	Wave r6DemoInput,r6Demo0
	NVAR r6RangeD,r6MaskD,r6SigmaD,r6AngleD
	Variable idx,lo,hi
	String img,sub
	if (rebuild)
		MultiThread r6Demo0[][]=r6DemoInput[p][q]
		if (r6MaskD && r6SigmaD>0)
			MultiThread r6Demo0[][]*=1-exp(-0.5*(x*x+y*y)/r6SigmaD^2)
		endif
	endif
	WaveStats/Q r6Demo0
	lo=max(V_min,V_avg-0.5*r6RangeD*V_sdev)
	hi=min(V_max,V_avg+0.5*r6RangeD*V_sdev)
	if (numtype(lo+hi) || hi<=lo)
		lo=numtype(V_avg) ? -1 : V_avg-1
		hi=lo+2
	endif
	for (idx=0;idx<9;idx+=1)
		img="r6Demo"+num2istr(idx)
		sub="R6SymWin#G"+num2istr(idx)
		Wave view=$img
		if (rebuild && idx>0)
			R6SymMap(r6Demo0,view,idx-1,r6AngleD)
		endif
		ModifyImage/W=$sub $img ctab={lo,hi,VioletOrangeYellow,1}
	endfor
	return 0
End

Function R6DemoRefresh(rebuild,mask)
	Variable rebuild,mask
	String homeFolder=GetUserData("R6SymWin","","r6Folder")
	if (!strlen(homeFolder) || !DataFolderExists(homeFolder))
		return -1
	endif
	DFREF here=GetDataFolderDFR()
	SetDataFolder $homeFolder
	NVAR r6MaskD
	if (mask>=0)
		r6MaskD=mask
	endif
	R6DemoUpdate(rebuild)
	SetDataFolder here
	return 0
End

Function R6DemoSet(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName,varStr,varName
	Variable varNum
	R6DemoRefresh(cmpstr(ctrlName,"rangeD")!=0,-1)
End

Function R6DemoMask(ctrlName,checked) : CheckBoxControl
	String ctrlName
	Variable checked
	R6DemoRefresh(1,checked)
End

Function R6DemoBack(ctrlName) : ButtonControl
	String ctrlName
	DoWindow/K R6SymWin
End

Function R6Demo(src,angle)
	Wave src
	Variable angle
	R6CheckMap(src)
	if (numtype(angle))
		Abort "Enter a finite mirror angle in degrees."
	endif
	DoWindow/K R6SymWin
	Duplicate/O src r6DemoInput
	Variable/G r6RangeD=15,r6MaskD=0,r6SigmaD=2*max(abs(DimDelta(src,0)),abs(DimDelta(src,1))),r6AngleD=angle
	Variable idx,xl,yt
	// Fit the calibrated image in its cell without stretching a regular hexagon.
	Variable aspect=abs(DimSize(src,0)*DimDelta(src,0)/(DimSize(src,1)*DimDelta(src,1)))
	Variable paneW=(20+min(280,244*aspect))/900,paneH=(20+min(244,280/aspect))/848
	String img,caption,labels="Input;C6;D6;M +0°;M +30°;M +60°;M +90°;M +120°;M +150°;"
	Display/N=R6SymWin/K=1/W=(74,68,974,916) as "C6  |  QPI symmetrization"
	SetWindow R6SymWin userdata(r6Folder)=GetDataFolder(1)
	SetVariable rangeD,title="Color range (σ)",pos={8,7},size={142,18},value=r6RangeD,limits={0.1,inf,1},proc=R6DemoSet
	CheckBox maskD,title="Remove center",pos={173,9},value=0,proc=R6DemoMask
	SetVariable sigmaD,title="σ (Q)",pos={313,7},size={115,18},value=r6SigmaD,limits={1e-12,inf,0.001},proc=R6DemoSet
	SetVariable angleD,title="Mirror axis (°)",pos={451,7},size={154,18},value=r6AngleD,limits={-360,360,1},proc=R6DemoSet
	Button backD,title="BACK",pos={819,6},size={58,20},fColor=(1,65535,33232),proc=R6DemoBack
	for (idx=0;idx<9;idx+=1)
		img="r6Demo"+num2istr(idx)
		if (WaveType(src)==2)
			Make/O/S/N=(DimSize(src,0),DimSize(src,1)) $img
		else
			Make/O/D/N=(DimSize(src,0),DimSize(src,1)) $img
		endif
		Wave view=$img
		CopyScales src,view
		xl=mod(idx,3)/3+0.5*(1/3-paneW)
		yt=0.055+floor(idx/3)*0.315+0.5*(0.315-paneH)
		Display/HOST=#/W=(xl,yt,xl+paneW,yt+paneH)
		AppendImage view
		ModifyGraph mirror=2,axThick=1,noLabel=2,margin=10
		R6Plan(view,paneH*848-20)
		caption="\Z12"+StringFromList(idx,labels)
		TextBox/C/N=labelD/F=0/A=LT/X=0/Y=0 caption
		SetActiveSubwindow ##
	endfor
	R6DemoUpdate(1)
	return 0
End

// For a closed first star, M = sum_i Qi Qi^T. Polar correction
// G = sqrt(M / sqrt(det M)) maps measured positions to corrected positions.
// This removes anisotropy while retaining the unit cell area, orientation and handedness.
// M uses all three axes and is unchanged by reversing any Bragg pair.
Function R6Shear(src,qs,mode)
	Wave src,qs
	Variable mode
	if (DimSize(qs,0)!=3 || DimSize(qs,1)!=2 || WaveDims(qs)!=2 || mode<0 || mode>2 || round(mode)!=mode)
		Abort "Select three closed Bragg axes and a valid correction mode."
	endif
	Variable aa=0,ab=0,bb=0,idx
	for (idx=0;idx<3;idx+=1)
		aa+=qs[idx][0]^2
		ab+=qs[idx][0]*qs[idx][1]
		bb+=qs[idx][1]^2
	endfor
	Variable detM=aa*bb-ab*ab
	if (numtype(detM) || detM<=1e-12*(aa+bb)^2)
		Abort "The Bragg axes must span two dimensions."
	endif
	Variable area=sqrt(detM),den=sqrt(area*(aa+bb+2*area))
	Variable gxx=(aa+area)/den,gxy=ab/den,gyy=(bb+area)/den
	Make/O/D/N=(2,2) r6Corrections,r6Strain
	Make/O/D/N=(3,2) r6FitQ
	r6Corrections[0][0]=gxx
	r6Corrections[0][1]=gxy
	r6Corrections[1][0]=gxy
	r6Corrections[1][1]=gyy
	// Right stretch of the measured real lattice relative to the ideal one, minus I.
	// This apparent strain includes scan distortion and has no absolute dilation reference.
	r6Strain[0][0]=gyy-1
	r6Strain[0][1]=-gxy
	r6Strain[1][0]=-gxy
	r6Strain[1][1]=gxx-1
	r6FitQ[][0]=gyy*qs[p][0]-gxy*qs[p][1]
	r6FitQ[][1]=-gxy*qs[p][0]+gxx*qs[p][1]
	if (mode==0)
		Printf "C6  |Q| = %.8g cycles/unit,  A = %.5g degrees,  area preserved\r",sqrt(2*area/3),180*atan2(r6FitQ[0][1],r6FitQ[0][0])/pi
		Printf "Apparent strain (%%)   xx %.6g   yy %.6g   xy %.6g\r",100*(gyy-1),100*(gxx-1),-100*gxy
		return 0
	endif
	Variable nx=DimSize(src,0),ny=DimSize(src,1),nz=DimSize(src,2)
	Variable dx=DimDelta(src,0),dy=DimDelta(src,1)
	if (WaveDims(src)!=mode+1 || nx<2 || ny<2 || (WaveType(src) & 1) || dx==0 || dy==0 || numtype(dx+dy))
		Abort "Select a real XY image or an XY stack with two calibrated spatial axes."
	endif
	// Bound the entire transformed grid. Include both terminal samples and keep axis signs.
	Variable hx=(nx-1)*dx/2,hy=(ny-1)*dy/2
	Variable cx=DimOffset(src,0)+hx,cy=DimOffset(src,1)+hy
	Variable stepX=sign(dx)*2*(abs(gxx*hx)+abs(gxy*hy))/(nx-1)
	Variable stepY=sign(dy)*2*(abs(gxy*hx)+abs(gyy*hy))/(ny-1)
	String outName=SelectString(mode==2,"r6Sheared","r6Sheared3D")
	if (!cmpstr(GetWavesDataFolder(src,2),GetDataFolder(1)+outName))
		Abort "Select the uncorrected input wave."
	endif
	if (mode==1)
		Make/O/D/N=(nx,ny) $outName
	else
		Make/O/D/N=(nx,ny,nz) $outName
	endif
	Wave dst=$outName
	CopyScales src,dst
	SetScale/P x,cx-(nx-1)*stepX/2,stepX,WaveUnits(src,0),dst
	SetScale/P y,cy-(ny-1)*stepY/2,stepY,WaveUnits(src,1),dst
	// Inverse G is [gyy,-gxy; -gxy,gxx]. Outside the measured rectangle return NaN.
	Make/FREE/D/N=(nx,ny) col,row
	MultiThread col[][]=(hx+gyy*(p-(nx-1)/2)*stepX-gxy*(q-(ny-1)/2)*stepY)/dx
	MultiThread row[][]=(hy-gxy*(p-(nx-1)/2)*stepX+gxx*(q-(ny-1)/2)*stepY)/dy
	MultiThread col[][]=abs(col[p][q]-round(col[p][q]))<1e-10 ? round(col[p][q]) : col[p][q]
	MultiThread row[][]=abs(row[p][q]-round(row[p][q]))<1e-10 ? round(row[p][q]) : row[p][q]
	if (mode==1)
		MultiThread dst[][]=R6ResampleCubic(src,col[p][q],row[p][q])
	else
		Make/FREE/D/N=(nx,ny) plane
		for (idx=0;idx<nz;idx+=1)
			MultiThread plane[][]=src[p][q][idx]
			MultiThread dst[][][idx]=R6ResampleCubic(plane,col[p][q],row[p][q])
		endfor
	endif
	return 0
End

// Use the monitor containing the FFT picker. Igor graph geometry is in points.
Function R6Screen(rows,cell,pitch,winX,winY)
    Variable rows,&cell,&pitch,&winX,&winY
    String info6=IgorInfo(0),screen6
    Variable k,n6=NumberByKey("NSCREENS",info6),factor=72/ScreenResolution
    Variable midX=0,midY=0,xx,yy,xr,yb,sw=1440,sh=960,x0=0,y0=0
    if (WinType("R6LaunchFFT")==1)
        GetWindow R6LaunchFFT wsize
        midX=(V_left+V_right)/2
        midY=(V_top+V_bottom)/2
    endif
    for (k=1;k<=n6;k+=1)
        screen6=StringByKey("SCREEN"+num2istr(k),info6)
        screen6=StringFromList(2,screen6,"=")
        xx=str2num(StringFromList(0,screen6,","))*factor
        yy=str2num(StringFromList(1,screen6,","))*factor
        xr=str2num(StringFromList(2,screen6,","))*factor
        yb=str2num(StringFromList(3,screen6,","))*factor
        if (xr>xx && yb>yy && (k==1 || (midX>=xx && midX<xr && midY>=yy && midY<yb)))
            x0=xx
            y0=yy
            sw=xr-xx
            sh=yb-yy
        endif
    endfor
    pitch=floor(limit((sh-82-62)/rows,105,245))
    cell=floor(limit(sw*0.185,242,min(346,(sw-78)/4)))
    winX=x0+round((sw-cell*4)/2)
    winY=y0+68
End
// Subwindows with fractional bounds can round width and height independently.
// Reserve an integer number of plot points and pad the x limits by less than
// one point if needed. Image data, calibration and the center stay unchanged.
Function R6Plan(im,maxHeight)
    Wave im
    Variable maxHeight
    Variable hh=max(1,floor(maxHeight+1e-8))
    Variable sx=abs(DimDelta(im,0))*DimSize(im,0),sy=abs(DimDelta(im,1))*DimSize(im,1)
    Variable xc=DimOffset(im,0)+DimDelta(im,0)*(DimSize(im,0)-1)/2
    Variable yc=DimOffset(im,1)+DimDelta(im,1)*(DimSize(im,1)-1)/2
    // Avoid a one-point truncation when the floating ratio rounds just below an integer.
    Variable halfX=(max(1,ceil(hh*sx/sy-1e-10))+1e-10)*sy/(2*hh)
    SetAxis bottom xc-halfX,xc+halfX
    SetAxis left yc-sy/2,yc+sy/2
    ModifyGraph height=hh,width={Plan,1,bottom,left}
End

//Function R6ViewBar(im)
Function R6ViewBar(im,[darkInk])
	Wave im
    Variable darkInk
    Variable ink6=ParamIsDefault(darkInk) ? 65535 : (darkInk ? 0 : 65535)
	Variable dx=abs((DimSize(im,0)-1)*DimDelta(im,0)),dy=abs((DimSize(im,1)-1)*DimDelta(im,1))
	if (dx<=0 || dy<=0)
		return 0
	endif
	Variable x0=min(DimOffset(im,0),DimOffset(im,0)+DimDelta(im,0)*(DimSize(im,0)-1))
	Variable y0=min(DimOffset(im,1),DimOffset(im,1)+DimDelta(im,1)*(DimSize(im,1)-1))
	Variable unitStep=10^floor(log(dx*0.2))
	Variable barLength=unitStep*round(dx*0.2/unitStep)
	String units=WaveUnits(im,0)
	if (strlen(units)==0 && abs(DimDelta(im,0))==1)
		units="px"
	endif
//	SetDrawEnv xcoord=bottom,ycoord=left,linethick=3,linefgc=(65535,65535,65535)
	SetDrawEnv xcoord=bottom,ycoord=left,linethick=3,linefgc=(ink6,ink6,ink6)
	DrawLine x0+0.96*dx-barLength,y0+0.06*dy,x0+0.96*dx,y0+0.06*dy
//	SetDrawEnv xcoord=bottom,ycoord=left,textrgb=(65535,65535,65535),fsize=11,fstyle=1,textxjust=1,textyjust=1
	SetDrawEnv xcoord=bottom,ycoord=left,textrgb=(ink6,ink6,ink6),fsize=11,fstyle=1,textxjust=1,textyjust=1
	DrawText x0+0.96*dx-barLength/2,y0+0.132*dy,num2str(barLength)+" "+units
End

// Styles 0,1,2 are real-space images, 3 is the full FFT and 4 is a filtered spectrum.
Function R6ViewTile(parent,tag,img,heading,col,row,rows,style,cell,pitch)
	String parent,tag,heading
	Wave img
	Variable col,row,rows,style,cell,pitch
	Variable high=62+rows*pitch
	Variable x0=cell*col+8,y0=30+row*pitch,iw=cell-16,ih=pitch-23
	Variable spanX=abs(DimDelta(img,0))*DimSize(img,0),spanY=abs(DimDelta(img,1))*DimSize(img,1)
	Variable sw=style<3 ? 51 : 0,ratio=1
	if (spanX>0 && spanY>0 && style!=5 && style!=6)
		ratio=spanX/spanY
	endif
	Variable pw=min(iw-sw,ih*ratio),ph=pw/ratio
//	Variable px=x0+(iw-sw-pw)/2,py=y0+15+(ih-ph)/2
	Variable inset6=max(9,floor((cell-51-ih)/2))
    Variable px=col*cell+inset6,py=y0+15
    Variable isDrift6=!cmpstr(parent,"R6LFView")
    ph=max(1,floor(min(ih,(cell-inset6-9-sw)/ratio)+1e-8))
    pw=ceil(ph*ratio-1e-10)
    if (isDrift6)
        Variable paired6=WhichListItem(tag,"raw;lfMap;ux;uy;")>=0
        Variable columns6=paired6 ? 2 : 3
        Variable colW6=floor(4*cell/columns6)
        Variable row6=paired6 ? (col>=2) : (row>1)
        Variable column6=paired6 ? mod(col,2) : col-1
        sw=style<3 ? 62 : 0
        Variable rowH6=floor((high-109)/2)
        ph=max(1,floor(min(rowH6-32,(colW6-90)/ratio)+1e-8))
        pw=ceil(ph*ratio-1e-10)
        px=colW6*column6+floor((colW6-pw-sw)/2)
        y0=70+row6*rowH6+floor((rowH6-32-ph)/2)
        if (style==3)
            ph=max(1,floor(min(high-143,(4*cell-48)/ratio)))
            pw=ceil(ph*ratio-1e-10)
            px=floor((4*cell-pw)/2)
            y0=70+floor((high-143-ph)/2)
        endif
        py=y0+20
    endif
	String cap="lbl"+tag,imName=NameOfWave(img)
//	TitleBox $cap,win=$parent,pos={px,y0},size={211,14},title=heading,frame=0,fsize=11,fstyle=1
	TitleBox $cap,win=$parent,pos={px,y0},size={211,14},title=heading,frame=0,fsize=(isDrift6 ? 13 : 11),fstyle=1
	Display/HOST=$parent/N=$tag/W=(px/(4*cell),py/high,(px+pw+sw)/(4*cell),(py+ph)/high)
	AppendImage img
	ModifyGraph noLabel=2,axThick=0,margin(left)=-1,margin(bottom)=-1,margin(top)=-1,margin(right)=max(-1,sw-1)
	if (style!=5 && style!=6)
		R6Plan(img,ph)
	else
		ModifyGraph height=ph
	endif
	if (style==1)
		ModifyImage $imName ctab={-pi,pi,RainbowCycle,0}
	elseif (style==2)
//		ModifyImage $imName ctab={-1,1,Grays,0}
//		if (WaveExists(root:Packages:NewColortable:dvg_LKong3))
//		    ModifyImage $imName ctab={-1,1,root:Packages:NewColortable:dvg_LKong3,0}
//		else
//		    ModifyImage $imName ctab={-1,1,RedWhiteBlue256,1}
//		endif
		R6ContrastStyle(img,"")
	elseif (style>=3)
		ModifyImage $imName ctab={*,*,VioletOrangeYellow,1}
//		if (style==3 || style==6)
		if (style==3)
			Wave limits=r6ViewLimits
			if (numtype(limits[0]+limits[1])==0 && limits[1]>limits[0])
				ModifyImage $imName ctab={limits[0],limits[1],VioletOrangeYellow,1}
			endif
		endif
	else
		ModifyImage $imName ctab={*,*,VioletOrangeYellow,0}
	endif
	if (style<3)
		ColorScale/C/N=r6Scale/A=LC/X=102/Y=0/F=0 frame=0,nticks=3,lowTrip=0.0001,fsize=8,width=6,image=$imName
//		R6ViewBar(img)
//		R6ViewBar(img,darkInk=(isDrift6 && (!cmpstr(tag,"ux") || !cmpstr(tag,"uy"))))
		R6ViewBar(img,darkInk=(style==2 || (isDrift6 && (!cmpstr(tag,"ux") || !cmpstr(tag,"uy")))))
	endif
	SetActiveSubwindow ##
End

Function R6ViewControls(parent,src,qs,mode,cell,pitch)
	String parent
	Wave src,qs
	Variable mode,cell,pitch
	NVAR r6W,r6Ax,r6Ay,r6Bx,r6By,r6Cx,r6Cy
	Variable rows=mode==3 ? 5 : (mode==2 ? 3 : 4)
	Variable coordY=31+rows*pitch
//	Variable fieldW=floor((cell-26)/2)
	Variable spacing6=mode==4 ? floor(4*cell/3) : cell
    Variable origin6=mode==4 ? 0 : cell-25
    Variable fieldW=floor(min(145,(spacing6-26)/2))
    Variable start6=origin6+floor(spacing6/2)-fieldW-4
	Variable stepW=abs(DimSize(src,0)*DimDelta(src,0))/20
	Variable stepQ=sqrt(qs[0][0]^2+qs[0][1]^2)/200
//	stepW=stepW>=1 ? round(stepW) : max(0.000001,round(stepW*1000)/1000)
	// Keep the 5% field step in the input axis units, including SI metres.
	SetVariable r6W,win=$parent,value=r6W,title="W",limits={1e-12,inf,stepW},pos={8,4},size={100,18},fsize=11,proc=R6Edit
	SetVariable r6W,win=$parent,help={"Real-space circle diameter W. Gaussian FWHM = W/pi."}
	Button r6Save,win=$parent,title="Save Q",pos={116,3},size={70,19},fsize=11,proc=R6Btn
	Button r6Back,win=$parent,title="BACK",pos={4*cell-74,4},size={57,19},fsize=11,fColor=(1,65535,33232),proc=R6Btn
	if (mode==4)
		NVAR r6ca,r6cb,r6cc,r6Factor
        Button r6Back,win=$parent,pos={4*cell-74,37}
        Button lf6Out,win=$parent,pos={12,36},size={90,22},title="Results",proc=R6LFPage,fsize=12
        Button lf6Phase,win=$parent,pos={106,36},size={82,22},title="Phase",proc=R6LFPage,fsize=12
        Button lf6Res,win=$parent,pos={192,36},size={96,22},title="Residual",proc=R6LFPage,fsize=12
        Button lf6FFT,win=$parent,pos={292,36},size={65,22},title="FFT",proc=R6LFPage,fsize=12
        Button lf6Res,win=$parent,help={"Residual phase after subtraction of the projection of the fitted displacement."}
		SetVariable r6ca,win=$parent,pos={393,5},size={89,18},title="Cond A",fsize=10,value=r6ca,limits={0.01,2,0.1},proc=R6Edit
		SetVariable r6cb,win=$parent,pos={490,5},size={89,18},title="Cond B",fsize=10,value=r6cb,limits={0.01,2,0.1},proc=R6Edit
		SetVariable r6cc,win=$parent,pos={587,5},size={89,18},title="Cond C",fsize=10,value=r6cc,limits={0.01,2,0.1},proc=R6Edit
//		SetVariable r6Factor,win=$parent,pos={684,5},size={90,18},title="Factor",fsize=10,value=r6Factor,limits={1,inf,1},proc=R6Edit
		SetVariable r6Factor,win=$parent,pos={684,5},size={90,18},title="2D factor",fsize=10,value=r6Factor,limits={1,inf,1},proc=R6Edit
		SetVariable r6Factor,win=$parent,help={"2D LF output only. A 3D stack keeps the input XY grid."}
//		Button r6Tensor,win=$parent,title="Cal Tensor",pos={788,4},size={98,19},fsize=11,proc=R6Btn
		Button r6Tensor,win=$parent,title="Cal Tensor",pos={4*cell-180,37},size={98,19},fsize=11,proc=R6Btn
	else
		NVAR r6Auto
		if (mode!=2)
			Button r6Correct,win=$parent,title="Correct Amp",pos={541,4},size={100,19},fsize=11,proc=R6Btn
		endif
		SetVariable r6Auto,win=$parent,pos={670,5},size={79,18},title="Do LF?",fsize=10,value=r6Auto,limits={0,1,1},proc=R6Edit
		Button r6DriftBtn,win=$parent,title="LF drift",pos={782,4},size={93,19},fsize=11,fColor=(65535,59881,43690),proc=R6Btn
	endif
//	SetVariable r6Ax,win=$parent,pos={1*cell+9,coordY},size={fieldW,19},title="QAX",fsize=11,value=r6Ax,limits={-inf,inf,stepQ},proc=R6Edit
	SetVariable r6Ax,win=$parent,pos={start6+0*spacing6,coordY},size={fieldW,19},title="QAX",fsize=11,value=r6Ax,limits={-inf,inf,stepQ},proc=R6Edit
//	SetVariable r6Ay,win=$parent,pos={1*cell+9+fieldW+8,coordY},size={fieldW,19},title="QAY",fsize=11,value=r6Ay,limits={-inf,inf,stepQ},proc=R6Edit
	SetVariable r6Ay,win=$parent,pos={start6+0*spacing6+fieldW+8,coordY},size={fieldW,19},title="QAY",fsize=11,value=r6Ay,limits={-inf,inf,stepQ},proc=R6Edit
//	SetVariable r6Bx,win=$parent,pos={2*cell+9,coordY},size={fieldW,19},title="QBX",fsize=11,value=r6Bx,limits={-inf,inf,stepQ},proc=R6Edit
	SetVariable r6Bx,win=$parent,pos={start6+1*spacing6,coordY},size={fieldW,19},title="QBX",fsize=11,value=r6Bx,limits={-inf,inf,stepQ},proc=R6Edit
//	SetVariable r6By,win=$parent,pos={2*cell+9+fieldW+8,coordY},size={fieldW,19},title="QBY",fsize=11,value=r6By,limits={-inf,inf,stepQ},proc=R6Edit
	SetVariable r6By,win=$parent,pos={start6+1*spacing6+fieldW+8,coordY},size={fieldW,19},title="QBY",fsize=11,value=r6By,limits={-inf,inf,stepQ},proc=R6Edit
//	SetVariable r6Cx,win=$parent,pos={3*cell+9,coordY},size={fieldW,19},title="QCX",fsize=11,value=r6Cx,limits={-inf,inf,stepQ},proc=R6Edit
	SetVariable r6Cx,win=$parent,pos={start6+2*spacing6,coordY},size={fieldW,19},title="QCX",fsize=11,value=r6Cx,limits={-inf,inf,stepQ},proc=R6Edit
//	SetVariable r6Cy,win=$parent,pos={3*cell+9+fieldW+8,coordY},size={fieldW,19},title="QCY",fsize=11,value=r6Cy,limits={-inf,inf,stepQ},proc=R6Edit
	SetVariable r6Cy,win=$parent,pos={start6+2*spacing6+fieldW+8,coordY},size={fieldW,19},title="QCY",fsize=11,value=r6Cy,limits={-inf,inf,stepQ},proc=R6Edit
End

Function R6ViewOverlay(parent,src,qs,ww,mode,fresh)
	String parent
	Wave src,qs
	Variable ww,mode,fresh
	String rawWin=parent+"#raw",fftWin=parent+"#fft",zoomWin,tag,mx,my
	Variable xr=abs(DimSize(src,0)*DimDelta(src,0)),yr=abs(DimSize(src,1)*DimDelta(src,1))
	Variable x0=min(DimOffset(src,0),DimOffset(src,0)+DimDelta(src,0)*(DimSize(src,0)-1))+0.04*xr
	Variable y0=min(DimOffset(src,1),DimOffset(src,1)+DimDelta(src,1)*(DimSize(src,1)-1))+0.02*yr
	Variable k,sg,qx,qy,radius=2*ln(2)/ww,halfWidth
	if (!fresh)
		DrawAction/W=$rawWin getgroup=r6WidthRing,delete
		DrawAction/W=$fftWin getgroup=r6FilterRings,delete
	endif
	SetDrawEnv/W=$rawWin gstart,gname=r6WidthRing
	SetDrawEnv/W=$rawWin xcoord=bottom,ycoord=left,linefgc=(65535,65535,65535),dash=7,linethick=2,fillpat=0
	DrawOval/W=$rawWin x0,y0,x0+ww,y0+ww
	SetDrawEnv/W=$rawWin gstop
	SetDrawEnv/W=$fftWin gstart,gname=r6FilterRings
	for (k=0;k<3;k+=1)
		qx=qs[k][0]
		qy=qs[k][1]
		for (sg=-1;sg<=1;sg+=2)
			SetDrawEnv/W=$fftWin xcoord=bottom,ycoord=left,linefgc=(0,38000,65535),dash=7,linethick=1.5,fillpat=0
			DrawOval/W=$fftWin sg*qx-radius,sg*qy-radius,sg*qx+radius,sg*qy+radius
		endfor
	endfor
	SetDrawEnv/W=$fftWin gstop
//	TitleBox r6WidthText,win=$parent,pos={210,6},frame=0,fsize=10,title="FWHM = W/pi = "+num2str(ww/pi)
	TitleBox r6WidthText,win=$parent,pos={210,6},frame=0,fsize=10,title="FWHM = W/pi = "+num2str(ww/pi)+" "+WaveUnits(src,0)
    if (mode==4)
        R6LFColours(src)
        if (fresh)
            R6LFPage("lf6Out")
        endif
    endif
	if (mode==4)
		return 0
	endif
	for (k=0;k<3;k+=1)
		tag=StringFromList(k,"A;B;C;")
		zoomWin=parent+"#zoom"+tag
		qx=qs[k][0]
		qy=qs[k][1]
		halfWidth=0.2*sqrt(qx^2+qy^2)
		mx="r6MarkX"+tag
		my="r6MarkY"+tag
		if (fresh)
			Make/O/D/N=1 $mx,$my
		endif
		Wave wx=$mx,wy=$my
		wx[0]=qx
		wy[0]=qy
		if (fresh)
			AppendToGraph/W=$zoomWin wy vs wx
			ModifyGraph/W=$zoomWin mode=3,marker=1,msize=5,mrkThick=2
		endif
		SetAxis/W=$zoomWin bottom qx-halfWidth*(1+1e-12),qx+halfWidth*(1+1e-12)
		SetAxis/W=$zoomWin left qy-halfWidth,qy+halfWidth
		ModifyGraph/W=$zoomWin width={Plan,1,bottom,left}
	endfor
End

// Modes 1, 2 and 3 are lock-in, FFT filtering and the combined view. Mode 4 is LF.
Function R6View(src,qs,ww,mode,fresh)
	Wave src,qs
	Variable ww,mode,fresh
	String parent="R6Combined",letter,part
	String title=StringFromList(mode-1,"2D Lock-in;FFT Filter;2D Lock-in and IFFT Filter;Lawler-Fujita drift correction;")
	Variable k,rows=4
	if (mode==4)
		parent="R6LFView"
	elseif (mode==3)
		rows=5
	elseif (mode==2)
		rows=3
	endif
	Variable cell,pitch,winX,winY
	R6Screen(rows,cell,pitch,winX,winY)
	Variable high=62+rows*pitch,infoY=high-pitch-20
	Wave fftMap=r6FFT
	if (mode==2 || mode==3)
		Wave/C spectrum=r6Spec
		Make/O/S/N=(DimSize(spectrum,0),DimSize(spectrum,1)) r6ViewAbs
		CopyScales/P spectrum,r6ViewAbs
		MultiThread r6ViewAbs=sqrt(real(spectrum)^2+imag(spectrum)^2)
	endif
	if (!fresh && WinType(parent)!=1)
		fresh=1
	endif
	if (fresh)
		DoWindow/K $parent
		Make/O/D/N=2 r6ViewLimits=NaN
		if (R6Histogram(NameOfWave(fftMap),lckView=1))
			Wave coefs=W_coef
			WaveStats/Q fftMap
			r6ViewLimits[0]=max(V_min,coefs[2]-150*sqrt(2)*coefs[3])
			r6ViewLimits[1]=min(V_max,coefs[2]+150*sqrt(2)*coefs[3])
		endif
		Display/N=$parent/W=(winX,winY,winX+4*cell,winY+high) as "C6    "+title
		ModifyGraph width=4*cell,height=high,margin(left)=-1,margin(right)=-1,margin(top)=-1,margin(bottom)=-1
		R6ViewTile(parent,"raw",src,"Raw (r)",0,0,rows,0,cell,pitch)
//		R6ViewTile(parent,"fft",fftMap,"FFT   ±QA, ±QB, ±QC",0,1,rows,3,cell,pitch)
		R6ViewTile(parent,"fft",fftMap,"FFT   ±QA, ±QB, ±QC",(mode==2 ? 1 : 0),(mode==2 ? 0 : 1),rows,3,cell,pitch)
		if (mode==4)
			Wave lfMap=r6LF,uxMap=r6Ux,uyMap=r6Uy
			R6ViewTile(parent,"lfMap",lfMap,"LF corrected",1,0,rows,0,cell,pitch)
			R6ViewTile(parent,"ux",uxMap,"u (x)",2,0,rows,0,cell,pitch)
			R6ViewTile(parent,"uy",uyMap,"u (y)",3,0,rows,0,cell,pitch)
		elseif (mode==2 || mode==3)
			Wave together=r6FtdAll,magMap=r6ViewAbs
			if (mode==3)
				R6ViewTile(parent,"allQ",together,"IFFT   A + B + C",0,2,rows,0,cell,pitch)
				R6ViewTile(parent,"spec",magMap,"Filtered FFT",0,3,rows,4,cell,pitch)
			else
//				R6ViewTile(parent,"allQ",together,"IFFT   A + B + C",1,1,rows,0,cell,pitch)
				R6ViewTile(parent,"allQ",together,"IFFT   A + B + C",2,0,rows,0,cell,pitch)
//				R6ViewTile(parent,"spec",magMap,"Filtered FFT",2,1,rows,4,cell,pitch)
				R6ViewTile(parent,"spec",magMap,"Filtered FFT",3,0,rows,4,cell,pitch)
			endif
		endif
		for (k=0;k<3;k+=1)
			letter=StringFromList(k,"A;B;C;")
			if (mode!=2)
				Wave phaseMap=$("r6Phi"+letter)
				R6ViewTile(parent,"phi"+letter,phaseMap,"Phase   Q"+letter+"  (rad)",k+1,1,rows,1,cell,pitch)
			endif
			if (mode==4)
				Wave unMap=$("r6Un"+letter),resMap=$("r6Res"+letter)
				R6ViewTile(parent,"un"+letter,unMap,"Unwrapped   Q"+letter,k+1,2,rows,0,cell,pitch)
				R6ViewTile(parent,"res"+letter,resMap,"Residual   Q"+letter+"  (rad)",k+1,3,rows,0,cell,pitch)
			elseif (mode==1 || mode==3)
				Wave ampMap=$("r6Amp"+letter),frMap=$("r6Fr"+letter)
				R6ViewTile(parent,"amp"+letter,ampMap,"Amplitude   Q"+letter,k+1,0,rows,0,cell,pitch)
				R6ViewTile(parent,"fr"+letter,frMap,"Contrast   F"+letter,k+1,rows-2,rows,2,cell,pitch)
			endif
			if (mode==2 || mode==3)
				Wave filterMap=$("r6Ftd"+letter)
//				R6ViewTile(parent,"ftd"+letter,filterMap,"IFFT   Q"+letter,k+1,(mode==2 ? 0 : 2),rows,0,cell,pitch)
				R6ViewTile(parent,"ftd"+letter,filterMap,"IFFT   Q"+letter,k+1,(mode==2 ? 1 : 2),rows,0,cell,pitch)
			endif
			if (mode!=4)
				part=SelectString(mode==1,"r6ViewAbs","r6FFT")
				Wave zoomMap=$part
				R6ViewTile(parent,"zoom"+letter,zoomMap,"Q"+letter+"   (Pad x3 FFT)",k+1,rows-1,rows,(mode==1 ? 6 : 5),cell,pitch)
			endif
		endfor
		R6ViewControls(parent,src,qs,mode,cell,pitch)
//		TitleBox r6Head,win=$parent,pos={12,infoY},title="C6    /    Three directions",frame=0,fstyle=1,fsize=12
		if (mode!=4)
        TitleBox r6Head,win=$parent,pos={12,infoY},title="C6    /    Three directions",frame=0,fstyle=1,fsize=12
		TitleBox r6Legend,win=$parent,pos={12,infoY+24},title="Edit Q below each column.",frame=0,fsize=11
//		TitleBox r6LegendC,win=$parent,pos={12,infoY+42},title="C follows A and B. Editing C shifts both.",frame=0,fsize=10
		TitleBox r6LegendC,win=$parent,pos={12,infoY+42},title="C follows A and B. Editing C shifts both.",frame=0,fsize=10
        endif
		if (mode==1 || mode==3)
			TitleBox r6Contrast,win=$parent,pos={12,infoY+70},title="FA = (2A - B - C) / (2A + B + C)",frame=0,fsize=10
			TitleBox r6Contrast2,win=$parent,pos={12,infoY+88},title="FB, FC use cyclic order.",frame=0,fsize=10
		elseif (mode==4)
//			TitleBox r6Units,win=$parent,pos={12,infoY+70},title="Cond A, B, C in units of pi",frame=0,fsize=10
//			TitleBox r6Residual,win=$parent,pos={12,infoY+88},title="Residual = phase - 2pi Q.u",frame=0,fsize=10
            SetVariable r6ca,win=$parent,help={"Cond A, B, C in units of pi."}
		endif
	endif
    if (!fresh && (mode==1 || mode==3))
        for (k=0;k<3;k+=1)
            letter=StringFromList(k,"A;B;C;")
            R6ContrastStyle($("r6Fr"+letter),parent+"#fr"+letter)
        endfor
    endif
	R6ViewOverlay(parent,src,qs,ww,mode,fresh)
End

// Local strain uses signed physical increments, one-sided differences at
// the edges and centered differences in the interior.
Static Function/WAVE R6LevelForTensor(u,removePlane)
    Wave u
    Variable removePlane
    Duplicate/FREE u out6
    if(removePlane)
        Variable nx=DimSize(u,0),ny=DimSize(u,1),mx=(nx-1)/2,my=(ny-1)/2
        WaveStats/Q u
        Variable center6=V_avg
        MultiThread out6=u*(p-mx)
        WaveStats/Q out6
        Variable slopeP=12*V_avg/(nx^2-1)
        MultiThread out6=u*(q-my)
        WaveStats/Q out6
        Variable slopeQ=12*V_avg/(ny^2-1)
        MultiThread out6=u-center6-(p-mx)*slopeP-(q-my)*slopeQ
    endif
    return out6
End

Static Function R6TensorCompute(src,qs,removePlane)
    Wave src,qs
    Variable removePlane
    Wave/Z ux6=r6Ux,uy6=r6Uy
    if(!WaveExists(ux6) || !WaveExists(uy6))
        Abort "Run C6 LF to obtain the two displacement components first."
    endif
    if(cmpstr(R6GridKey(ux6),R6GridKey(src)) || cmpstr(R6GridKey(uy6),R6GridKey(src)))
        Abort "C6 strain requires a displacement field on the current image grid."
    endif
    Wave sx6=R6LevelForTensor(ux6,removePlane)
    Wave sy6=R6LevelForTensor(uy6,removePlane)
    Variable xmax=DimSize(src,0)-1,ymax=DimSize(src,1)-1,dx=DimDelta(src,0),dy=DimDelta(src,1)
    Duplicate/O sx6 r6Exx
    SetScale d,0,0,"",r6Exx
    Duplicate/O r6Exx r6Eyy,r6Exy,r6Dilation,r6Rotation,r6Splitting
    Duplicate/FREE sx6 xy6,yx6
    MultiThread r6Exx[][]=(sx6[min(p+1,xmax)][q]-sx6[max(p-1,0)][q])/(dx*((p==0 || p==xmax) ? 1 : 2))
    MultiThread r6Eyy[][]=(sy6[p][min(q+1,ymax)]-sy6[p][max(q-1,0)])/(dy*((q==0 || q==ymax) ? 1 : 2))
    MultiThread xy6[][]=(sx6[p][min(q+1,ymax)]-sx6[p][max(q-1,0)])/(dy*((q==0 || q==ymax) ? 1 : 2))
    MultiThread yx6[][]=(sy6[min(p+1,xmax)][q]-sy6[max(p-1,0)][q])/(dx*((p==0 || p==xmax) ? 1 : 2))
    MultiThread r6Exy=(xy6+yx6)/2
    MultiThread r6Rotation=(yx6-xy6)/2
    SetScale d,0,0,"rad",r6Rotation
    MultiThread r6Dilation=r6Exx+r6Eyy
    MultiThread r6Splitting=sqrt((r6Exx-r6Eyy)^2+4*r6Exy^2)
    Variable idx,ax,ay
    String resultName
    for(idx=0;idx<3;idx+=1)
        ax=qs[idx][0]
        ay=qs[idx][1]
        resultName="r6Proj"+StringFromList(idx,"A;B;C;")
        Duplicate/O r6Exx $resultName
        Wave result6=$resultName
        MultiThread result6=(ax^2*r6Exx+2*ax*ay*r6Exy+ay^2*r6Eyy)/(ax^2+ay^2)
    endfor
    return 0
End

// Half peak-to-peak on a full line segment in physical space. The signed
// pixel increments account for axis reversals and unequal pixels.
ThreadSafe Function R6HalfRange(src,ix,iy,hx,hy,nSteps)
    Wave src
    Variable ix,iy,hx,hy,nSteps
    if(ix<abs(hx) || iy<abs(hy) || ix+abs(hx)>DimSize(src,0)-1 || iy+abs(hy)>DimSize(src,1)-1)
        return NaN
    endif
    Variable kk,t6,val6,hi6=-inf,lo6=inf
    for(kk=0;kk<=nSteps;kk+=1)
        t6=2*kk/nSteps-1
        val6=R6ResampleCubic(src,ix+t6*hx,iy+t6*hy)
        hi6=max(hi6,val6)
        lo6=min(lo6,val6)
    endfor
    return (hi6-lo6)/2
End

Static Function R6Swing(src,qs,idx,span6,theta)
    Wave src,qs
    Variable idx,span6,theta
    Variable ax=qs[idx][0],ay=qs[idx][1],d2=ax^2+ay^2
    Variable hx=(ax*cos(theta)-ay*sin(theta))*span6/(2*d2*DimDelta(src,0))
    Variable hy=(ay*cos(theta)+ax*sin(theta))*span6/(2*d2*DimDelta(src,1))
    Variable steps=2*ceil(max(12*span6,sqrt(hx^2+hy^2))),jj
    String tag=StringFromList(idx,"A;B;C;"),swingName="r6Swing"+tag,other
    Wave lockAmp=$("r6Amp"+tag)
    Duplicate/FREE src isolated6
    Redimension/D isolated6
    // A cut along Qi also samples the two oblique carriers. Subtract
    // their lock-in reconstructions before measuring the moving range.
    for(jj=0;jj<3;jj+=1)
        if(jj!=idx)
            other=StringFromList(jj,"A;B;C;")
            Wave amp6=$("r6Amp"+other),phi6=$("r6Phi"+other)
            ax=qs[jj][0]
            ay=qs[jj][1]
            MultiThread isolated6-=2*amp6*cos(2*pi*(ax*x+ay*y)-phi6)
        endif
    endfor
    Duplicate/O isolated6 $swingName
    Wave swing6=$swingName
    MultiThread swing6[][]=R6HalfRange(isolated6,p,q,hx,hy,steps)
    WaveStats/Q swing6
    Variable observed=V_avg
    MultiThread isolated6=numtype(swing6)==0 ? lockAmp : NaN
    WaveStats/Q isolated6
    if(V_npnts<1 || numtype(observed+V_avg) || V_avg<=0)
        return NaN
    endif
    return observed/V_avg
End

Static Function R6AmpHist(data,binWidth,dest)
    Wave data
    Variable binWidth
    String dest
    Make/O/D/N=80 $dest
    Wave bins6=$dest
    Histogram/B={0,binWidth,80} data,bins6
    Variable count6=sum(bins6)
    if(count6>0)
        bins6*=100/count6
    endif
End

Static Function R6AmpCompute(src,qs)
    Wave src,qs
    NVAR r6AmpPeriods,r6AmpAngle,r6AmpGain
    Wave/Z aa6=r6AmpA,bb6=r6AmpB,cc6=r6AmpC
    if(!WaveExists(aa6) || !WaveExists(bb6) || !WaveExists(cc6))
        Abort "Run C6 lock-in before correcting its amplitudes."
    endif
    if(cmpstr(R6GridKey(aa6),R6GridKey(src)) || cmpstr(R6GridKey(bb6),R6GridKey(src)) || cmpstr(R6GridKey(cc6),R6GridKey(src)))
        Abort "C6 amplitudes must be on the same grid as the image."
    endif
    Variable idx,upper6=0,binWidth
    String tag,outName
    Make/O/D/N=3 r6AmpRatios
    for(idx=0;idx<3;idx+=1)
        r6AmpRatios[idx]=R6Swing(src,qs,idx,r6AmpPeriods,r6AmpAngle*pi/180)
    endfor
    // A common gain leaves relative contrasts intact.
    WaveStats/Q r6AmpRatios
    if(V_npnts!=3 || V_avg<=0)
        Abort "No valid C6 calibration. Shorten the window or check all three peaks."
    endif
    r6AmpGain=V_avg
    for(idx=0;idx<3;idx+=1)
        tag=StringFromList(idx,"A;B;C;")
        Wave amp6=$("r6Amp"+tag),swing6=$("r6Swing"+tag)
        outName="r6Gain"+tag
        Duplicate/O amp6 $outName
        Wave corrected6=$outName
        MultiThread corrected6*=r6AmpGain
        WaveStats/Q corrected6
        upper6=max(upper6,V_max)
        binWidth=V_max
        WaveStats/Q swing6
        binWidth=max(binWidth,V_max)*1.00001/80
        R6AmpHist(swing6,binWidth,"r6SwingHist"+tag)
        R6AmpHist(corrected6,binWidth,"r6CalHist"+tag)
    endfor
    Wave r6GainA,r6GainB,r6GainC
    R6Contrast(r6GainA,r6GainB,r6GainC,"r6CalFrA")
    R6Contrast(r6GainB,r6GainC,r6GainA,"r6CalFrB")
    R6Contrast(r6GainC,r6GainA,r6GainB,"r6CalFrC")
    for(idx=0;idx<3;idx+=1)
        tag=StringFromList(idx,"A;B;C;")
        Wave contrast6=$("r6CalFr"+tag)
        outName="r6AbsFr"+tag
        Duplicate/O contrast6 $outName
        Wave positive6=$outName
        MultiThread positive6=abs(contrast6)
    endfor
    return upper6
End

Static Function R6ExtraTile(host6,img,caption,col6,row6,style6)
    String host6,caption
    Wave img
    Variable col6,row6,style6
    Variable left6=col6/3,top6=0.08+0.305*row6,ratio6=abs(DimSize(img,0)*DimDelta(img,0)/(DimSize(img,1)*DimDelta(img,1)))
    Variable ww6=min(218,197*ratio6),hh6=ww6/ratio6
    String tag="tile"+num2istr(row6*3+col6),name6=NameOfWave(img),cap="title"+tag
    TitleBox $cap,win=$host6,pos={300*col6+18,round(top6*820)},title=caption,frame=0,fsize=11,fstyle=1
    left6+=(238-ww6)/1800+0.01
    top6+=(197-hh6)/1640+0.032
    Display/HOST=$host6/N=$tag/W=(left6,top6,left6+(ww6+55)/900,top6+hh6/820)
    AppendImage img
    ModifyGraph noLabel=2,axThick=0,margin(left)=-1,margin(bottom)=-1,margin(top)=-1,margin(right)=54
    R6Plan(img,hh6)
    if(style6==1)
        NVAR r6AmpMin,r6AmpMax
        ModifyImage $name6 ctab={r6AmpMin,r6AmpMax,VioletOrangeYellow,0}
    elseif(style6==2)
//        ModifyImage $name6 ctab={-1,1,Grays,0}
//        if (WaveExists(root:Packages:NewColortable:dvg_LKong3))
//            ModifyImage $name6 ctab={-1,1,root:Packages:NewColortable:dvg_LKong3,0}
//        else
//            ModifyImage $name6 ctab={-1,1,RedWhiteBlue256,1}
//        endif
        R6ContrastStyle(img,"")
    elseif(style6==3)
        ModifyImage $name6 ctab={0,1,VioletOrangeYellow,0}
    else
        ModifyImage $name6 ctab={*,*,VioletOrangeYellow,0}
    endif
    ColorScale/C/N=r6Scale/A=LC/X=102/Y=0/F=0 frame=0,nticks=3,fsize=8,width=6,image=$name6
//    R6ViewBar(img)
    R6ViewBar(img,darkInk=(style6==2))
    SetActiveSubwindow ##
End

Static Function R6ExtraRefresh(host6,plane6,recalc)
    String host6
    Variable plane6,recalc
    String where6=GetUserData(host6,"","folder")
    if(!strlen(where6) || !DataFolderExists(where6))
        return -1
    endif
    DFREF saved6=GetDataFolderDFR()
    SetDataFolder $where6
    Wave/Z src=$GetUserData(host6,"","src6"),qs=$GetUserData(host6,"","qs6")
    if(!WaveExists(src) || !WaveExists(qs))
        SetDataFolder saved6
        return -1
    endif
    Variable idx,failed6=0
    String child6,name6
    try
        if(!cmpstr(host6,"R6TensorView"))
            NVAR r6RemovePlane
            if(plane6>=0)
                r6RemovePlane=plane6
            endif
            R6TensorCompute(src,qs,r6RemovePlane)
            AbortOnRTE
        else
            NVAR r6AmpMin,r6AmpMax
            if(recalc)
                R6AmpCompute(src,qs)
                AbortOnRTE
                for (idx=0;idx<3;idx+=1)
                    name6="r6CalFr"+StringFromList(idx,"A;B;C;")
                    R6ContrastStyle($name6,host6+"#tile"+num2istr(idx+6))
                endfor
            endif
            if(r6AmpMax>r6AmpMin)
                for(idx=0;idx<3;idx+=1)
                    child6=host6+"#tile"+num2istr(idx+3)
                    name6="r6Gain"+StringFromList(idx,"A;B;C;")
                    ModifyImage/W=$child6 $name6 ctab={r6AmpMin,r6AmpMax,VioletOrangeYellow,0}
                endfor
            endif
        endif
    catch
        failed6=GetRTError(1)
        SetDataFolder saved6
        DoAlert 0,"C6 update failed. Check the input waves and window size."
        return -1
    endtry
    SetDataFolder saved6
    return 0
End

Function R6ExtraButton(ctrlName) : ButtonControl
    String ctrlName
    if(!cmpstr(ctrlName,"tensorBack"))
        DoWindow/K R6TensorView
    elseif(!cmpstr(ctrlName,"ampBack"))
        DoWindow/K R6AmpView
    elseif(!cmpstr(ctrlName,"tensorRefresh"))
        R6ExtraRefresh("R6TensorView",-1,1)
    else
        R6ExtraRefresh("R6AmpView",-1,1)
    endif
End

Function R6ExtraPlane(ctrlName,checked) : CheckBoxControl
    String ctrlName
    Variable checked
    R6ExtraRefresh("R6TensorView",checked,1)
End

Function R6ExtraValue(ctrlName,varNum,varStr,varName) : SetVariableControl
    String ctrlName,varStr,varName
    Variable varNum
    R6ExtraRefresh("R6AmpView",-1,!cmpstr(ctrlName,"span6") || !cmpstr(ctrlName,"angle6"))
End

Function R6TensorMap(src,qs)
    Wave src,qs
    Variable/G r6RemovePlane=0
    R6TensorCompute(src,qs,r6RemovePlane)
    DoWindow/K R6TensorView
    Display/N=R6TensorView/K=1/W=(84,68,984,888) as "C6  |  Displacement gradients and local strain"
    SetWindow R6TensorView userdata(folder)=GetDataFolder(1)
    SetWindow R6TensorView userdata(src6)=GetWavesDataFolder(src,2)
    SetWindow R6TensorView userdata(qs6)=GetWavesDataFolder(qs,2)
    CheckBox remove6,title="Subtract fitted displacement planes",pos={14,11},size={248,18},value=0,proc=R6ExtraPlane
    Button tensorRefresh,title="Refresh",pos={529,8},size={92,20},proc=R6ExtraButton
    Button tensorBack,title="BACK",pos={638,8},size={72,20},fColor=(1,65535,33232),proc=R6ExtraButton
    TitleBox units6,pos={14,32},frame=0,title="Cartesian strain is dimensionless. Projections use the three measured Q directions.",fsize=10
    String vars6="r6Exx;r6Eyy;r6Exy;r6Dilation;r6Rotation;r6Splitting;r6ProjA;r6ProjB;r6ProjC;"
    String labels6="Normal strain xx;Normal strain yy;Shear strain xy;Dilation (trace);Rotation (rad);Principal strain difference;Strain along A;Strain along B;Strain along C;"
    Variable idx
    for(idx=0;idx<9;idx+=1)
        Wave img=$StringFromList(idx,vars6)
        R6ExtraTile("R6TensorView",img,StringFromList(idx,labels6),mod(idx,3),floor(idx/3),0)
    endfor
    return 0
End

Function R6CorrectAmp(src,qs)
    Wave src,qs
    Variable/G r6AmpPeriods=1,r6AmpAngle=0,r6AmpGain=1,r6AmpMin=0,r6AmpMax=1
    r6AmpMax=R6AmpCompute(src,qs)
    DoWindow/K R6AmpView
    Display/N=R6AmpView/K=1/W=(84,68,984,888) as "C6  |  Correct Amp"
    SetWindow R6AmpView userdata(folder)=GetDataFolder(1)
    SetWindow R6AmpView userdata(src6)=GetWavesDataFolder(src,2)
    SetWindow R6AmpView userdata(qs6)=GetWavesDataFolder(qs,2)
    SetVariable span6,title="Periods",pos={9,7},size={108,18},value=r6AmpPeriods,limits={0.1,10,0.1},proc=R6ExtraValue
    SetVariable angle6,title="Offset (°)",pos={124,7},size={120,18},value=r6AmpAngle,limits={-90,90,1},proc=R6ExtraValue
    SetVariable gain6,title="Gain",pos={252,7},size={112,18},value=r6AmpGain,limits={0,inf,0},noedit=1
    SetVariable min6,title="Min",pos={372,7},size={100,18},value=r6AmpMin,limits={0,inf,r6AmpMax/50},proc=R6ExtraValue
    SetVariable max6,title="Max",pos={480,7},size={99,18},value=r6AmpMax,limits={0,inf,r6AmpMax/50},proc=R6ExtraValue
    Button ampRefresh,title="Refresh",pos={586,6},size={76,20},proc=R6ExtraButton
    Button ampBack,title="BACK",pos={668,6},size={58,20},fColor=(1,65535,33232),proc=R6ExtraButton
    TitleBox hist6,pos={14,32},frame=0,title="Amplitude histograms (%)     Blue — moving window     Orange — calibrated lock-in",fsize=10
    Variable idx,left6
    String tag,sub6
    for(idx=0;idx<3;idx+=1)
        tag=StringFromList(idx,"A;B;C;")
        Wave moving6=$("r6SwingHist"+tag),calHist6=$("r6CalHist"+tag)
        Wave amp6=$("r6Gain"+tag),contrast6=$("r6CalFr"+tag)
        left6=idx/3
        sub6="hist"+tag
        Display/HOST=R6AmpView/N=$sub6/W=(left6+0.01,0.09,left6+0.32,0.36)
        AppendToGraph moving6,calHist6
        ModifyGraph mirror=2,tick=2,lsize=1.4,fSize=9,rgb($NameOfWave(moving6))=(0,31000,53000),rgb($NameOfWave(calHist6))=(57000,23000,0)
        TextBox/C/N=lbl6/F=0/A=LT/X=0/Y=0 tag
        SetActiveSubwindow ##
        R6ExtraTile("R6AmpView",amp6,"Calibrated amplitude "+tag,idx,1,1)
        R6ExtraTile("R6AmpView",contrast6,"Signed contrast "+tag,idx,2,2)
    endfor
    return 0
End

// C6 launch and controls. Keep the C4 selection, markers, and named outputs separate.
Function/S R6Top()
    String wn=WinName(0,1)
    if (strlen(wn))
        GetWindow $wn activeSW
        String im=StringFromList(0,ImageNameList(S_Value,";"))
        if (strlen(im))
            Wave/Z top=ImageNameToWaveRef(S_Value,im)
            if (WaveExists(top))
                return GetWavesDataFolder(top,2)
            endif
        endif
    endif
    return ""
End

Function/S R6Home()
    SVAR/Z folder=root:Packages:rqScopeC6:active
    if (!SVAR_Exists(folder))
        return ""
    endif
    return folder
End

Function R6Launch(src,interp)
    Wave src
    Variable interp
    Variable nx=DimSize(src,0),ny=DimSize(src,1)
    if (WaveDims(src)!=2 || nx<4 || ny<4 || !WaveType(src) || (WaveType(src) & 1) || !DimDelta(src,0) || !DimDelta(src,1))
        Abort "C6 Launch needs a real 2D image with calibrated X and Y axes."
    endif
    WaveStats/Q src
    Variable valid6=V_npnts
    if (!valid6)
        Abort "No finite image pixels."
    endif
    DFREF orig=GetDataFolderDFR()
    String path=GetWavesDataFolder(src,2),parent=GetWavesDataFolder(src,1),leaf=CleanupName("C6_"+NameOfWave(src),0)
    SetDataFolder $parent
    if (DataFolderExists(leaf))
        SVAR/Z old=$(parent+leaf+":r6Source")
        if (!SVAR_Exists(old))
            leaf=UniqueName("C6result",11,0)
        elseif (cmpstr(old,path))
            leaf=UniqueName("C6result",11,0)
        endif
    endif
    DoWindow/K R6CoefView
    DoWindow/K R6Combined
    DoWindow/K R6LFView
    DoWindow/K R6LaunchFFT
    DoWindow/K R6Refinement
    DoWindow/K R6TensorView
    DoWindow/K R6AmpView
    NewDataFolder/O root:Packages
    NewDataFolder/O root:Packages:rqScopeC6
    NewDataFolder/O/S $leaf
    String/G root:Packages:rqScopeC6:active=GetDataFolder(1)
    String/G r6Source=path
    Duplicate/O src r6Raw
    Redimension/D r6Raw
    MultiThread r6Raw=numtype(r6Raw) ? 0 : r6Raw
    if (valid6<nx*ny)
        Print "C6 Launch filled nonfinite pixels with zero in its working copy."
    endif
    Variable/G r6W=abs(nx*DimDelta(src,0))/2,r6ca=1,r6cb=1,r6cc=1,r6Factor=1
    Variable/G r6Ax=NaN,r6Ay=NaN,r6Bx=NaN,r6By=NaN,r6Cx=NaN,r6Cy=NaN
    Variable/G r6Auto=0,r6Mode=0,r6Grid=9,r6FieldOK=0,r6Choice=0
    Make/O/D/N=(3,2) r6Q=NaN,r6Measured=NaN
    Make/O/D/N=6 r6PickX=NaN,r6PickY=NaN
    Variable padx=3*nx+mod(nx,2),pady=3*ny+mod(ny,2)
    Make/FREE/D/C/N=(nx,ny) cIn
    CopyScales/P r6Raw,cIn
    MultiThread cIn=cmplx(r6Raw,0)
    if (interp)
        FFT/FREE/PAD={padx,pady}/OUT=1/WINF=Hanning/DEST=preview6 cIn
        Make/O/S/N=(padx,pady) r6Mod
        CopyScales/P preview6,r6Mod
        MultiThread r6Mod=sqrt(real(preview6)^2+imag(preview6)^2)
        R6GridInterp("r6Mod",3*padx,3*pady)
        Wave fine=r6Mod_INTER
        Duplicate/O fine r6FFT
        KillWaves/Z r6Mod,r6Mod1,r6Mod_INTER
    else
        FFT/PAD={padx,pady}/OUT=3/DEST=r6FFT cIn
    endif
    Wave fft6=r6FFT
    Display/N=R6LaunchFFT/W=(46,48,654,693) as "C6   FFT Engineer   /   "+NameOfWave(src)
    AppendImage fft6
    Variable ratio6=abs(DimDelta(fft6,0)*DimSize(fft6,0)/(DimDelta(fft6,1)*DimSize(fft6,1)))
    Variable plotH=min(671,1080/ratio6)
    R6Plan(fft6,plotH)
    ModifyGraph margin(top)=67,margin(right)=max(15,560-plotH*ratio6)
    ModifyImage r6FFT ctab={*,*,VioletOrangeYellow,1}
    AppendToGraph r6PickY vs r6PickX
    ModifyGraph mode(r6PickY)=3,marker(r6PickY)=1,msize(r6PickY)=5,mrkThick(r6PickY)=2,rgb(r6PickY)=(0,46000,65535)
    Button r6PickA,pos={6,4},size={53,19},title="Get A",proc=R6Btn,fsize=11
    Button r6PickB,pos={61,4},size={53,19},title="Get B",proc=R6Btn,fsize=11
    Button r6PickC,pos={116,4},size={53,19},title="Get C",proc=R6Btn,fsize=11
    Button r6Refine,pos={176,4},size={69,19},title="Refine Q",proc=R6Btn,fsize=11
    SetVariable r6N,pos={247,5},size={62,18},title="N",limits={3,61,2},value=r6Grid,fsize=11
    Button r6Save,pos={314,4},size={59,19},title="Save Q",proc=R6Btn,fsize=11
    Button r6Use,pos={375,4},size={69,19},title="Global Q",proc=R6Btn,fsize=11
    Button r6Manual,pos={446,4},size={63,19},title="Set A/B",proc=R6Btn,fsize=11
    Button r6Both,pos={6,26},size={96,19},title="Lckin/Ftd",proc=R6Btn,fsize=11,fColor=(65535,59881,43690)
    Button r6Filter,pos={104,26},size={78,19},title="FFT Filter",proc=R6Btn,fsize=11
    Button r6DriftBtn,pos={184,26},size={86,19},title="LF drift",proc=R6Btn,fsize=11
    Button r6Only,pos={272,26},size={75,19},title="2D Lock-in",proc=R6Btn,fsize=11
    Button r6Coef,pos={349,26},size={60,19},title="Coef",proc=R6Btn,fsize=11
    Button r6Warp,pos={411,26},size={68,19},title="Shear",proc=R6Btn,fsize=11
    Button r6DemoBtn,pos={481,26},size={75,19},title="Sym. All",proc=R6Btn,fsize=11
    TitleBox r6Status,pos={8,46},frame=0,fsize=10,title="Box peaks A and B at about 60 or 120 degrees. Get C optionally fits the third pair."
    R6Log("Launch",path)
    Print "C6 output folder: "+GetDataFolder(1)
    SetDataFolder orig
    return 0
End

// Known lengths in metres. An unfamiliar unit is never converted by guessing.
Static Function R6UnitMetres(label6)
    String label6
    if (!cmpstr(label6,"m",1))
        return 1
    elseif (!cmpstr(label6,"mm",1))
        return 1e-3
    elseif (!cmpstr(label6,"um",1) || !cmpstr(label6,"µm",1) || !cmpstr(label6,"μm",1))
        return 1e-6
    elseif (!cmpstr(label6,"nm",1))
        return 1e-9
    elseif (!cmpstr(label6,"Å",1) || !cmpstr(label6,"Å",1) || !cmpstr(label6,"angstrom"))
        return 1e-10
    elseif (!cmpstr(label6,"pm",1))
        return 1e-12
    endif
    return NaN
End

// Q is expressed in cycles per spatial unit. One cycle/nm is 0.1 cycle/Å.
Static Function R6UnitRatio(before6,after6)
    String before6,after6
    if (!cmpstr(before6,after6,1))
        return 1
    endif
    return R6UnitMetres(after6)/R6UnitMetres(before6)
End

// Complete the shortest sum or difference, with the sign fixed by the selected A and B.
Function R6Valid(mat)
    Wave mat
    Variable aa=mat[0][0]^2+mat[0][1]^2,bb=mat[1][0]^2+mat[1][1]^2
    if (numtype(aa+bb) || min(aa,bb)<=0 || max(aa,bb)>4*min(aa,bb))
        return 0
    endif
    Variable proj=abs(mat[0][0]*mat[1][0]+mat[0][1]*mat[1][1])/sqrt(aa*bb)
//    return proj>0.1 && proj<0.9
    if (proj<=0.1 || proj>=0.9)
        return 0
    endif
    // Verify the two selected peaks and the implied third peak, even for manual input.
    Wave/Z image6=r6Raw
    if (WaveExists(image6))
        Variable ax6,sg6=mat[0][0]*mat[1][0]+mat[0][1]*mat[1][1]>0 ? 1 : -1
        for (ax6=0;ax6<2;ax6+=1)
            Variable bound6=max(abs(mat[0][ax6]),abs(mat[1][ax6]))
            bound6=max(bound6,abs(mat[1][ax6]-sg6*mat[0][ax6]))
            if (bound6*abs(DimDelta(image6,ax6))>0.5+1e-12)
                return 0
            endif
        endfor
    endif
    return 1
End

Function R6Commit(mat)
    Wave mat
    Wave r6Q,r6PickX,r6PickY
    NVAR r6Ax,r6Ay,r6Bx,r6By,r6Cx,r6Cy,r6FieldOK
    Variable sign6=mat[0][0]*mat[1][0]+mat[0][1]*mat[1][1]>0 ? 1 : -1
    DoWindow/K R6CoefView
    r6Q=mat
    r6Q[2][]=r6Q[1][q]-sign6*r6Q[0][q]
    r6Ax=r6Q[0][0]
    r6Ay=r6Q[0][1]
    r6Bx=r6Q[1][0]
    r6By=r6Q[1][1]
    r6Cx=r6Q[2][0]
    r6Cy=r6Q[2][1]
    r6FieldOK=0
    r6PickX=(p<3 ? 1 : -1)*r6Q[mod(p,3)][0]
    r6PickY=(p<3 ? 1 : -1)*r6Q[mod(p,3)][1]
    String status
    sprintf status,"QA  (%.6g, %.6g)     QB  (%.6g, %.6g)     QC  (%.6g, %.6g)   =   %s",r6Ax,r6Ay,r6Bx,r6By,r6Cx,r6Cy,SelectString(sign6>0,"QB + QA","QB - QA")
    if (WinType("R6LaunchFFT"))
        TitleBox r6Status,win=R6LaunchFFT,title=status
    endif
    R6Log("Q",status)
    Print status
    return 0
End

Function R6Process(mode)
    Variable mode
    Wave r6Raw,r6Q
    NVAR r6W,r6Mode,r6Auto,r6ca,r6cb,r6cc,r6Factor,r6FieldOK
    if (!R6Valid(r6Q))
        DoAlert 0,"Use Get A and Get B on two first-order peaks separated by about 60 or 120 degrees."
        return -1
    endif
    Variable combined=WinType("R6Combined")==1
    Variable lfOpen=WinType("R6LFView")==1
    Variable showLF=mode==4 || r6Auto || lfOpen
    Variable needsLF=showLF || WinType("R6TensorView")
    Variable fresh=mode>0 && mode<4
    if (fresh)
        r6Mode=mode
        combined=1
    endif
    if (!combined && !needsLF && !WinType("R6AmpView"))
        return 0
    endif
    Variable job=combined ? r6Mode : 1
    if (job==2 && (needsLF || WinType("R6AmpView")))
        job=3
    endif
    r6FieldOK=0
    R6Calc(r6Raw,r6Q,r6W,job)
    if (needsLF)
        R6Drift(r6Raw,r6Q,r6ca,r6cb,r6cc,r6Factor)
        r6FieldOK=1
    endif
    if (combined)
        R6View(r6Raw,r6Q,r6W,r6Mode,fresh)
    endif
    if (showLF)
        R6View(r6Raw,r6Q,r6W,4,!lfOpen)
    endif
    if (WinType("R6TensorView"))
        R6ExtraRefresh("R6TensorView",-1,1)
    endif
    if (WinType("R6AmpView"))
        R6ExtraRefresh("R6AmpView",-1,1)
    endif
    R6Log("Update","Mode "+num2str(mode)+", W "+num2str(r6W)+", LF "+num2str(needsLF))
    if (mode==4)
        DoWindow/F R6LFView
    endif
    DoUpdate
    return 0
End

Function R6SetAB(ax6,ay6,bx6,by6)
    Variable ax6,ay6,bx6,by6
    Wave r6Measured,r6Q
    Duplicate/FREE r6Q next6
    next6[0][0]=ax6
    next6[0][1]=ay6
    next6[1][0]=bx6
    next6[1][1]=by6
    if (!R6Valid(next6))
        return -1
    endif
    r6Measured=next6
    r6Measured[2][]=NaN
    R6Commit(next6)
    return R6Process(0)
End

Function R6Accept(idx,xx,yy)
    Variable idx,xx,yy
    Wave r6Measured,r6Q,r6PickX,r6PickY
    Duplicate/FREE r6Measured obs
    if (numtype(xx+yy) || xx^2+yy^2==0)
        return -1
    endif
    if (idx<2)
        obs[idx][0]=xx
        obs[idx][1]=yy
        obs[2][]=NaN
        if (numtype(obs[1-idx][0]))
            r6Measured=obs
            r6PickX[idx]=xx
            r6PickY[idx]=yy
            r6PickX[idx+3]=-xx
            r6PickY[idx+3]=-yy
            String picked
            sprintf picked,"Q%s = (%.7g, %.7g). Box the other first-order peak.",StringFromList(idx,"A;B"),xx,yy
            TitleBox r6Status,win=R6LaunchFFT,title=picked
            return 0
        endif
        return R6SetAB(obs[0][0],obs[0][1],obs[1][0],obs[1][1])
    endif
    if (!R6Valid(obs))
        return -1
    endif
    // Measure either member of the C pair. Orthogonally project all
    // three observations onto C = B - s A, giving each fit equal weight.
    Variable sg=obs[0][0]*obs[1][0]+obs[0][1]*obs[1][1]>0 ? 1 : -1
    Variable xc=obs[1][0]-sg*obs[0][0],yc=obs[1][1]-sg*obs[0][1]
    Variable turn6=(xx*xc+yy*yc)<0 ? -1 : 1
    Variable dx=turn6*xx-xc,dy=turn6*yy-yc
    if (dx^2+dy^2>0.16*(xc^2+yc^2))
        return -1
    endif
    obs[2][0]=turn6*xx
    obs[2][1]=turn6*yy
    Duplicate/FREE obs best6
    best6[0][0]-=sg*dx/3
    best6[0][1]-=sg*dy/3
    best6[1][0]+=dx/3
    best6[1][1]+=dy/3
    if (!R6Valid(best6) || sg*(best6[0][0]*best6[1][0]+best6[0][1]*best6[1][1])<=0)
        return -1
    endif
    r6Measured=obs
    R6Commit(best6)
    return R6Process(0)
End

Function R6Edit(ctrlName,varNum,varStr,varName) : SetVariableControl
    String ctrlName,varStr,varName
    Variable varNum
    DFREF orig=GetDataFolderDFR()
    String folder=R6Home()
    if (!strlen(folder) || !DataFolderExists(folder))
        return -1
    endif
    SetDataFolder $folder
    NVAR r6W,r6Ax,r6Ay,r6Bx,r6By,r6Cx,r6Cy,r6Factor,r6ca,r6cb,r6cc,r6Auto
    Wave r6Q
    Variable err6=0
    if (WhichListItem(ctrlName,"r6Ax;r6Ay;r6Bx;r6By;r6Cx;r6Cy;")>=0)
        // A C edit is shared equally by A and B to retain the two-vector constraint.
        Variable oldSign=(r6Q[0][0]*r6Q[1][0]+r6Q[0][1]*r6Q[1][1])>0 ? 1 : -1
        if (!cmpstr(ctrlName,"r6Cx") || !cmpstr(ctrlName,"r6Cy"))
            Variable ex6=(r6Cx-r6Q[2][0])/2,ey6=(r6Cy-r6Q[2][1])/2
            r6Ax-=oldSign*ex6
            r6Ay-=oldSign*ey6
            r6Bx+=ex6
            r6By+=ey6
        endif
        if (oldSign*(r6Ax*r6Bx+r6Ay*r6By)<=0)
            err6=-1
        else
            err6=R6SetAB(r6Ax,r6Ay,r6Bx,r6By)
        endif
        if (err6)
            r6Ax=r6Q[0][0]
            r6Ay=r6Q[0][1]
            r6Bx=r6Q[1][0]
            r6By=r6Q[1][1]
            r6Cx=r6Q[2][0]
            r6Cy=r6Q[2][1]
        endif
    else
        r6Auto=round(limit(r6Auto,0,1))
        r6Factor=max(1,round(r6Factor))
//        r6W=max(1e-10,r6W)
        r6W=max(1e-12,r6W)
        r6ca=limit(r6ca,0.01,2)
        r6cb=limit(r6cb,0.01,2)
        r6cc=limit(r6cc,0.01,2)
        if (!cmpstr(ctrlName,"r6Auto") && !r6Auto)
            DoWindow/K R6LFView
        else
            R6Process(0)
        endif
    endif
    SetDataFolder orig
    if (err6)
//        DoAlert 0,"C6 needs two non-collinear, first-order reciprocal vectors at about 60 or 120 degrees."
        DoAlert 0,"Use first-order peaks about 60 or 120 degrees apart. All three peaks must lie inside the sampled FFT."
    endif
    return 0
End

Function R6Fit(idx,x1,x2,y1,y2)
    Variable idx,x1,x2,y1,y2
    Wave r6FFT
    if (abs(x2-x1)<3*abs(DimDelta(r6FFT,0)) || abs(y2-y1)<3*abs(DimDelta(r6FFT,1)))
        return -1
    endif
    Variable V_FitError=0
    CurveFit/Q gauss2D r6FFT(x1,x2)(y1,y2)
    Wave/Z co=W_coef
    if (V_FitError || !WaveExists(co))
        return -1
    endif
    if (co[2]<min(x1,x2) || co[2]>max(x1,x2) || co[4]<min(y1,y2) || co[4]>max(y1,y2))
        return -1
    endif
    return R6Accept(idx,co[2],co[4])
End

// The phase-gradient minimum refines one selected peak on an N by N grid.
Function R6Refine(x1,x2,y1,y2,nn)
    Variable x1,x2,y1,y2,nn
    Wave r6Raw
    Variable mx=(x1+x2)/2,my=(y1+y2)/2
    if (mx^2+my^2==0 || x1==x2 || y1==y2)
        return -1
    endif
    DoWindow/K R6Refinement
    nn=limit(round(nn),3,61)
    Make/O/D/N=(nn,nn) r6Slopes
    SetScale/I x,x1,x2,"",r6Slopes
    SetScale/I y,y1,y2,"",r6Slopes
    Variable ii,jj,qa6,qb6,ww=8/sqrt(mx^2+my^2),best=inf
    Variable/G r6RefX=mx,r6RefY=my
    Duplicate/FREE r6Raw tx6,ty6
    for (ii=0;ii<nn;ii+=1)
        qa6=x1+ii*(x2-x1)/(nn-1)
        for (jj=0;jj<nn;jj+=1)
            qb6=y1+jj*(y2-y1)/(nn-1)
            MultiThread tx6=r6Raw*cos(2*pi*(qa6*x+qb6*y))
            MultiThread ty6=r6Raw*sin(2*pi*(qa6*x+qb6*y))
            Wave c6=R6LowPass(tx6,2*sqrt(ln(2))/ww)
            Wave s6=R6LowPass(ty6,2*sqrt(ln(2))/ww)
            MultiThread tx6=atan2(s6,c6)
            ty6=tx6
            Differentiate/DIM=0 tx6
            Differentiate/DIM=1 ty6
            MultiThread tx6=sqrt(tx6^2+ty6^2)
            r6Slopes[ii][jj]=StatsMedian(tx6)
            if (r6Slopes[ii][jj]<best)
                best=r6Slopes[ii][jj]
                r6RefX=qa6
                r6RefY=qb6
            endif
        endfor
    endfor
    Display/N=R6Refinement/W=(80,80,502,482) as "C6   Refine Q   /   median phase gradient"
    AppendImage r6Slopes
    Variable ratio6=abs((x2-x1)/(y2-y1)),plotH=min(432,850/ratio6)
    R6Plan(r6Slopes,plotH)
    ModifyGraph margin(top)=45,margin(right)=max(15,400-plotH*ratio6)
    ModifyImage r6Slopes ctab={*,*,VioletOrangeYellow,1}
    SetVariable qrefx,title="x",pos={6,6},size={99,17},value=r6RefX
    SetVariable qrefy,title="y",pos={108,6},size={99,17},value=r6RefY
    Button r6SetA,pos={211,6},size={60,18},title="Save A",proc=R6Btn
    Button r6SetB,pos={273,6},size={60,18},title="Save B",proc=R6Btn
    Button r6SetC,pos={335,6},size={60,18},title="Save C",proc=R6Btn
    return 0
End

Function R6Dispatch(ctrlName)
    String ctrlName
    Wave r6Raw,r6Q
    NVAR r6W,r6ca,r6cb,r6cc,r6Auto,r6Factor,r6Grid,r6FieldOK,r6Mode
    Variable idx,rc=0
    strswitch(ctrlName)
        case "r6PickA":
        case "r6PickB":
        case "r6PickC":
        case "r6Refine":
            if (WinType("R6LaunchFFT")!=1)
                DoAlert 0,"Open Launch C6 first."
                return -1
            endif
            GetMarquee/W=R6LaunchFFT left,bottom
            if (!V_flag)
                DoAlert 0,"Use the marquee to draw a box around a single C6 FFT peak."
                return -1
            endif
            if (!cmpstr(ctrlName,"r6Refine"))
                return R6Refine(V_left,V_right,V_bottom,V_top,r6Grid)
            endif
            idx=WhichListItem(ctrlName,"r6PickA;r6PickB;r6PickC;")
            rc=R6Fit(idx,V_left,V_right,V_bottom,V_top)
            break
        case "r6SetA":
        case "r6SetB":
        case "r6SetC":
            NVAR r6RefX,r6RefY
            idx=WhichListItem(ctrlName,"r6SetA;r6SetB;r6SetC;")
            rc=R6Accept(idx,r6RefX,r6RefY)
            break
        case "r6Manual":
            Variable ax6=r6Q[0][0],ay6=r6Q[0][1],bx6=r6Q[1][0],by6=r6Q[1][1]
            Prompt ax6,"A(x)"
            Prompt ay6,"A(y)"
            Prompt bx6,"B(x)"
            Prompt by6,"B(y)"
            DoPrompt "C6  /  reciprocal vectors in cycles per axis unit",ax6,ay6,bx6,by6
            if (V_flag)
                return 0
            endif
            rc=R6SetAB(ax6,ay6,bx6,by6)
            break
        case "r6Use":
            Wave/Z saved=root:Packages:rqScopeC6:globalQ
            if (!WaveExists(saved))
                DoAlert 0,"Use Save Q on a C6 selection first."
                return -1
            endif
//            rc=R6SetAB(saved[0][0],saved[0][1],saved[1][0],saved[1][1])
            if (WaveDims(saved)!=2 || DimSize(saved,0)!=3 || DimSize(saved,1)!=2)
                DoAlert 0,"Global Q is not a C6 selection. Select peaks and save again."
                return -1
            endif
            String meta6=note(saved)
            Variable rx6=1,ry6=1
            if (!cmpstr(StringByKey("R6Units",meta6,"=","\r"),"1"))
                rx6=R6UnitRatio(StringByKey("X",meta6,"=","\r"),WaveUnits(r6Raw,0))
                ry6=R6UnitRatio(StringByKey("Y",meta6,"=","\r"),WaveUnits(r6Raw,1))
                if (numtype(rx6+ry6) || rx6!=ry6)
                    DoAlert 0,"Global Q units are incompatible. Use matching X and Y units and select peaks again."
                    return -1
                endif
            else
                Print "Legacy Global Q has no unit record. Verify the peak positions before use."
            endif
            rc=R6SetAB(saved[0][0]*rx6,saved[0][1]*ry6,saved[1][0]*rx6,saved[1][1]*ry6)
            if (rc)
                DoAlert 0,"Global Q does not fit this image. Check the units and FFT limits."
                return rc
            endif
            break
        case "r6Back":
            if (!cmpstr(WinName(0,1),"R6LFView"))
                r6Auto=0
                DoWindow/K R6LFView
            else
                DoWindow/K R6Combined
                r6Mode=0
            endif
            DoWindow/F R6LaunchFFT
            return 0
        default:
            if (!R6Valid(r6Q))
                DoAlert 0,"Choose two first-order peaks with Get A and Get B, or load Global Q."
                return -1
            endif
            strswitch(ctrlName)
                case "r6Save":
                    Duplicate/O r6Q root:Packages:rqScopeC6:globalQ
                    Wave global6=root:Packages:rqScopeC6:globalQ
                    Note/K global6,"R6Units=1\rX="+WaveUnits(r6Raw,0)+"\rY="+WaveUnits(r6Raw,1)+"\r"
                    R6Log("Save Q","globalQ")
                    Print "Saved QA, QB and QC for C6."
                    return 0
                case "r6Both":
                    return R6Process(3)
                case "r6Only":
                    return R6Process(1)
                case "r6Filter":
                    return R6Process(2)
                case "r6DriftBtn":
                    return R6Process(4)
                case "r6Tensor":
                    if (!r6FieldOK)
                        R6Process(4)
                    endif
                    R6TensorMap(r6Raw,r6Q)
                    return 0
                case "r6Correct":
                    if (!WinType("R6Combined") || r6Mode==2)
                        R6Calc(r6Raw,r6Q,r6W,1)
                    endif
                    R6CorrectAmp(r6Raw,r6Q)
                    return 0
                case "r6Def":
                case "r6Coef":
                    R6Shear(r6Raw,r6Q,0)
                    DoWindow/K R6CoefView
                    Wave r6Corrections,r6Strain,r6FitQ
                    Duplicate/O r6Q r6CoefQ
                    Edit/N=R6CoefView r6CoefQ,r6FitQ,r6Corrections,r6Strain as "C6   Q, corrected Q, correction and strain"
                    return 0
                case "r6Warp":
                    R6Shear(r6Raw,r6Q,1)
                    Wave r6Sheared
                    R6Show(r6Sheared,"C6   Shear correction")
                    return 0
            endswitch
    endswitch
    if (rc)
//        DoAlert 0,"Check the peak box. A and B must span a first-order hexagon. C must be near the predicted pair."
        DoAlert 0,"Check the peak selection. A, B and the predicted C must span a first-order hexagon inside the sampled FFT."
    endif
    return rc
End

Function R6Show(img,heading)
    Wave img
    String heading
    Display as heading
    AppendImage img
    ModifyImage $NameOfWave(img) ctab={*,*,VioletOrangeYellow,0}
    R6Plan(img,min(580,980*abs(DimDelta(img,1)*DimSize(img,1)/(DimDelta(img,0)*DimSize(img,0)))))
End

Function R6UseStack(cube,kind)
    Wave cube
    Variable kind
    Wave r6Q
    NVAR r6FieldOK
    if (kind)
        R6Shear(cube,r6Q,2)
        Wave r6Sheared3D
        R6Show(r6Sheared3D,"C6   Sheared stack")
    else
        if (!r6FieldOK)
            DoAlert 0,"Compute LF for this C6 image and its current peaks first."
            return -1
        endif
        R6Stack(cube)
        Wave r6LF3D
        R6Show(r6LF3D,"C6   LF stack")
    endif
    return 0
End

Function R6Btn(ctrlName) : ButtonControl
    String ctrlName
    DFREF orig=GetDataFolderDFR()
    String folder=R6Home(),imPath,stackName
    Variable opt=2,ang=0,kind,rc=0
    if (!cmpstr(ctrlName,"r6Launch"))
        imPath=R6Top()
        Prompt imPath,"Image wave"
        Prompt opt,"Hanning window and interpolated FFT",popup,"No;Yes"
        DoPrompt "C6   FFT Engineer",imPath,opt
        if (V_flag)
            return 0
        endif
        Wave/Z image=$imPath
        if (!WaveExists(image))
            DoAlert 0,"Select a two-dimensional image."
            return -1
        endif
        return R6Launch(image,opt==2)
    endif
    kind=WhichListItem(ctrlName,"r6Rot;r6Dih;r6M0;r6M1;r6M2;r6M3;r6M4;r6M5;r6DemoBtn;")
    if (kind>=0)
        imPath=R6Top()
        Prompt imPath,"FFT magnitude or other real image centered at (0,0)"
        Prompt ang,"Mirror reference angle (degrees)"
        DoPrompt "C6   Symmetrization",imPath,ang
        if (V_flag)
            return 0
        endif
        Wave/Z map6=$imPath
        if (!WaveExists(map6))
            DoAlert 0,"Select a 2D image."
            return -1
        endif
        if (kind==8)
            R6Demo(map6,ang)
        else
            R6Sym(map6,kind,ang)
            Wave r6SymOut
            String out6=CleanupName(NameOfWave(map6)+"_"+StringFromList(kind,"C6;D6;M0;M30;M60;M90;M120;M150;"),0)
            if (!cmpstr(out6,NameOfWave(map6)))
                out6=UniqueName("C6proj",1,0)
            endif
            Duplicate/O r6SymOut $out6
            R6Show($out6,"C6   "+out6)
        endif
        return 0
    endif
    if (!strlen(folder) || !DataFolderExists(folder))
        DoAlert 0,"Click Launch C6 on your real-space image first."
        return -1
    endif
    if (!cmpstr(ctrlName,"r6StackBtn") || !cmpstr(ctrlName,"r6Warp3"))
        stackName=StringFromList(0,WaveList("*",";","DIMS:3"))
        Prompt stackName,"Stack wave (X, Y, layer)"
        DoPrompt "C6   Choose a 3D map",stackName
        if (V_flag)
            return 0
        endif
        Wave/Z cube=$stackName
        if (!WaveExists(cube))
            DoAlert 0,"Select a 3D map."
            return -1
        endif
        SetDataFolder $folder
        rc=R6UseStack(cube,!cmpstr(ctrlName,"r6Warp3"))
    else
        SetDataFolder $folder
        rc=R6Dispatch(ctrlName)
    endif
    SetDataFolder orig
    return rc
End

Function R6Log(action,info)
    String action,info
    Wave/T/Z entries=r6History
    if (!WaveExists(entries))
        Make/T/O/N=0 r6History
    endif
    Wave/T history6=r6History
    Variable n6=numpnts(history6)
    InsertPoints n6,1,history6
    history6[n6]=Secs2Date(DateTime,0)+" "+Secs2Time(DateTime,3)+"  "+action+"  "+info
End

// C6 views deliberately own all their callbacks and graph names.
Function R6LFPage(ctrlName) : ButtonControl
    String ctrlName
    String keys6="lf6Out;lf6Phase;lf6Res;lf6FFT;"
    String tags6="raw;lfMap;ux;uy;phiA;phiB;phiC;unA;unB;unC;resA;resB;resC;fft;"
    String name6,wn6,cap6,key6
    Variable k6,page6=WhichListItem(ctrlName,keys6),show6
    if (page6<0 || !WinType("R6LFView"))
        return 0
    endif
    SetActiveSubwindow R6LFView
    for (k6=0;k6<14;k6+=1)
        name6=StringFromList(k6,tags6)
        wn6="R6LFView#"+name6
        cap6="lbl"+name6
        show6=(page6==0 && k6<4) || (page6==1 && k6>=4 && k6<10)
        show6=show6 || (page6==2 && ((k6>=4 && k6<7) || (k6>=10 && k6<13))) || (page6==3 && k6==13)
        SetWindow $wn6 hide=(!show6)
        TitleBox $cap6,win=R6LFView,disable=(!show6)
    endfor
    for (k6=0;k6<4;k6+=1)
        key6=StringFromList(k6,keys6)
        if (k6==page6)
            Button $key6,win=R6LFView,fColor=(36352,54016,65535)
        else
            Button $key6,win=R6LFView,fColor=(60928,61952,63232)
        endif
    endfor
    SetWindow R6LFView userdata(rqLFPage)=ctrlName
End

Function R6LFColours(src)
    Wave src
    Wave lf6=r6LF,dx6=r6Ux,dy6=r6Uy
    Variable low6=min(WaveMin(src),WaveMin(lf6)),high6=max(WaveMax(src),WaveMax(lf6))
    if (numtype(low6+high6)==0 && high6>low6)
        ModifyImage/W=R6LFView#raw $NameOfWave(src) ctab={low6,high6,VioletOrangeYellow,0}
        ModifyImage/W=R6LFView#lfMap r6LF ctab={low6,high6,VioletOrangeYellow,0}
    endif
    Variable bound6=max(max(abs(WaveMin(dx6)),abs(WaveMax(dx6))),max(abs(WaveMin(dy6)),abs(WaveMax(dy6))))
    if (numtype(bound6)==0 && bound6>0 && !cmpstr(WaveUnits(dx6,-1),WaveUnits(dy6,-1),1))
        ModifyImage/W=R6LFView#ux r6Ux ctab={-bound6,bound6,RedWhiteBlue256,1}
        ModifyImage/W=R6LFView#uy r6Uy ctab={-bound6,bound6,RedWhiteBlue256,1}
    endif
End

// Center the color scale on zero. Use finite samples from just this image.
Static Function R6ContrastStyle(im,child)
    Wave im
    String child
    WaveStats/Q/M=1 im
    Variable bound=max(abs(V_min),abs(V_max))
    if (numtype(bound) || bound<=0)
        bound=1    // Constant zero or no finite samples needs a nonzero display span.
    endif
    String palette="root:Packages:NewColortable:dvg_seismic"
    if (!WaveExists($palette))
        palette="root:Packages:NewColortable:dvg_LKong3"
    endif
    if (!WaveExists($palette))
        Print "Load KP_NewColorTables.itx to display signed contrast."
        return -1
    endif
    if (strlen(child))
        ModifyImage/W=$child $NameOfWave(im) ctab={-bound,bound,$palette,0}
    else
        ModifyImage $NameOfWave(im) ctab={-bound,bound,$palette,0}
    endif
End
