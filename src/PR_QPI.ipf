#pragma TextEncoding = "UTF-8"
#pragma rtGlobals=3				// Use modern global access method and strict wave access
#pragma DefaultTab={3,20,4}		// Set default tab width in Igor Pro 9 and later
//##############################################################
//** $ Defect bound state Phase referenced QPI to extract
//** $ superconducting pair phase
//** $ Ref. Phys. Rev. B 99,014507 (2019) & references therein
//##############################################################
Function ButtonProc_DBD_PRQPI(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_DBD_PRQPI","ctrlName="+RQL_S(ctrlName),1) // RQL29
	execute "DBD_PRQPI()"
End
Proc DBD_PRQPI(name,sel)
	string name = stringfromlist(0,getall3dwave())
	variable sel = 1
	prompt name,"3D conductance g matrix, require Zn = 2"
	prompt sel,"Select Mode",popup,"Phase FFT & cvtcmplx(src); Phase FFT & real(src);Phase Cal. & cvtcmplx(src); Phase Cal. & real(src)"
	RQL_Event("args","DBD_PRQPI","name="+RQL_S(name) + ", " + "sel="+RQL_N(sel),1) // RQL29
	variable mirrorIndex = -2*DimOffset($name,2)/DimDelta($name,2)
	if (numtype(mirrorIndex) || abs(mirrorIndex-round(mirrorIndex))>1e-3 || round(mirrorIndex)<0 || round(mirrorIndex)>2*(DimSize($name,2)-1))
		print "PR-QPI needs a grid with opposite bias partners."
		return
	endif
	if (sel == 1)
		DBD_PRQPI_FP_w($name)
	endif
	if (sel == 2)
		DBD_PRQPI_FP_wo($name)
	endif
	if (sel == 3)
		DBD_PRQPI_cP_w($name)
	endif
	if (sel == 4)
		if (!RQS_PRFourfoldGrid($name))
			return
		endif
		DBD_PRQPI_cP_wo($name)
	endif
	//** Call smart 3D displayer
		string PR_QPI = name+"_PR_QPI"
		string exe = "d3d(\""+PR_QPI+"\",2)"
		execute exe
		//

	//** Modify the 3D player for this special simulation use (band structure)
	string slicename = "Zslice_"+mat3dn_cons
	variable/G divcolor_cons
	divcolor_cons = 1

		ModifyImage/w=$grabwin(slicename) $slicename ctab= {-color3s_for3dmprqpi($slicename,100),color3s_for3dmprqpi($slicename,100),:Packages:NewColortable:dvg_seismic,0};
		//ColorScale/W=$grabwinchild(tpw())/C/N=textcc/X=-21.00/Y=5.00/F=0 heightPct=30,nticks=5,minor=1,tickLen=1.00,image=$tpw()//;ColorScale/W=$grabwinchild(Fexyd)/C/N=text0/F=0/A=MC/Y=-120 image=$Fexyd
		variable/G normornot_3dplot =2

	//** SetVariable of Layer energy
		SetVariable setvarz_cons win=$grabwin(slicename),title="Z",size={65,14},value=z_cons,proc=SetVarProc_Cons3dplotPRQPI
		SetVariable setvarz_cons win=$grabwin(slicename),limits={dimoffset($mat3dn_cons,zn_cons),(dimoffset($mat3dn_cons,zn_cons)+dimdelta($mat3dn_cons,zn_cons)*(dimsize($mat3dn_cons,zn_cons)-1)),dimdelta($mat3dn_cons,zn_cons)}

		variable/G ss_PRQPI=100
		SetVariable setvarzt_cons win=$grabwin(slicename),title="σ",size={60,14},pos={2,198},value=ss_PRQPI,limits={0,inf,10},proc=SetVarProc_PRQPI_setcolorratio

	string aa = slicename+"_FFT_Modula"
	killwindow $grabwinnonew(aa)

end

//////////////////////////////////////////////////////////////////////////////////
//## Main Functional Body
//////////////////////////////////////////////////////////////////////////////////
Function DBD_PRQPI_FP_w(wg)
	wave wg
	RQL_Event("call","DBD_PRQPI_FP_w","wg="+RQL_W(wg),1) // RQL29
	RQL_Input("DBD_PRQPI_FP_w",wg) // RQL29

	variable zn_consl =2
	//** Auto ordering layer index
		variable zn = zn_consl
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum
		//print num2str(xn)+" "+num2str(yn)
	variable znstart = dimoffset(wg,zn)
	variable zndelta = dimdelta(wg,zn)

		//znstart + p*zndelta = 0, p should a int
	variable ptest = -znstart/zndelta
	string PR_QPI = nameofwave(wg)+"_PR_QPI"

	variable i

	variable symmetrici
		//-(dimoffset(wg,zn)+i*dimdelta(wg,zn))=dimoffset(wg,zn)+symmetrici*dimdelta(wg,zn)

	string map_pE, map_mE
	map_pE="map_pE"
	map_mE="map_mE"

	print "Check for symmetric energy: the calculated step for 0 meV is "+num2str(ptest)
	print "Mirror index rounding error: "+num2str(abs(2*ptest-round(2*ptest)))

	if (abs(2*ptest-round(2*ptest)) <= 1e-3 && round(2*ptest) >= 0 && round(2*ptest) <= 2*(DimSize(wg,zn)-1))
			make/N=(dimsize(wg,xn),dimsize(wg,yn))/o $map_pE
			make/N=(dimsize(wg,xn),dimsize(wg,yn))/o $map_mE
			setscale/p x,dimoffset(wg,0),dimdelta(wg,0),"",$map_pE
			setscale/p y,dimoffset(wg,1),dimdelta(wg,1),"",$map_pE
			setscale/p x,dimoffset(wg,0),dimdelta(wg,0),"",$map_mE
			setscale/p y,dimoffset(wg,1),dimdelta(wg,1),"",$map_mE
			wave map_mEw = $map_mE
			wave map_pEw = $map_pE

			make/O/N=(dimsize(wg,xn),dimsize(wg,yn),dimsize(wg,zn)) $PR_QPI

			wave PR_QPIw = $PR_QPI

			i=0
			do
				symmetrici = round(2*ptest)-i
				if (symmetrici < 0 || symmetrici >= dimsize(wg,zn))
					PR_QPIw[][][i] = NaN
				else

					map_mEw[][] = wg[p][q][i]
					map_pEw[][] = wg[p][q][symmetrici]


					FFT/OUT=3/DEST=absmE  cvtcmplx(map_mEw)

					FFT/OUT=5/DEST=phasepE  cvtcmplx(map_pEw)
					FFT/OUT=5/DEST=phasemE  cvtcmplx(map_mEw)

					duplicate/o phasemE PRQPIslice

					PRQPIslice = absmE*(cos(phasemE-phasepE))
					//C4sym_PRQPI(PRQPIslice)

					PR_QPIw[][][i] = PRQPIslice[p][q]

				endif
				i+=1
			while(i<dimsize(wg,zn))

			setscale/p x,dimoffset(absmE,0),dimdelta(absmE,0),"",PR_QPIw
			setscale/p y,dimoffset(absmE,1),dimdelta(absmE,1),"",PR_QPIw
			setscale/p z,dimoffset(wg,zn),dimdelta(wg,zn),"",PR_QPIw
	RQL_Output("DBD_PRQPI_FP_w",PR_QPIw) // RQL29
			killwaves absmE PRQPIslice phasemE phasepE $map_mE $map_pE
	else
		print "PR-QPI needs a grid with opposite bias partners."
	endif
end

//////////////////////////////////////////////////////////////////////////////////
//## Control Color range
//////////////////////////////////////////////////////////////////////////////////
Function SetVarProc_PRQPI_setcolorratio(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_PRQPI_setcolorratio","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29

	variable/G ss_PRQPI
	colorPRQPI()
end

//////////////////////////////////////////////////////////////////////////////////
//## Control Z slice
//////////////////////////////////////////////////////////////////////////////////
Function SetVarProc_Cons3dplotPRQPI(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_Cons3dplotPRQPI","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29


	//Update layers
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G z_cons

	variable/G colorratio_consFFT
	wave mat3dnw = $mat3dn_cons
	variable Z_constp=(z_cons-dimoffset(mat3dnw,zn_cons))/dimdelta(mat3dnw,zn_cons)
	string bare3d
	string barename = replaceString("_G",mat3dn_cons,"")

	//** g(r,V)
	string slicename = "Zslice_"+mat3dn_cons
	wave slicenamew =$slicename

	if(zn_cons == 0)
		slicenamew[][]=mat3dnw[Z_constp][p][q]
	endif
	if(zn_cons == 1)
		slicenamew[][]=mat3dnw[p][Z_constp][q]
	endif
	if(zn_cons == 2)
		slicenamew[][]=mat3dnw[p][q][Z_constp]
	endif

	//func_zeroNaN($slicename)

	//variable/G divcolor_cons
	//if (divcolor_cons == 1)
	//	wavestats/Q slicenamew
	//	variable rangls = max(abs(V_max),abs(V_min))
	//	ModifyImage/W=$grabwinchild(slicename) $slicename ctab= {-color3s_for3dmprqpi($slicename,100),color3s_for3dmprqpi($slicename,100),:Packages:NewColortable:dvg_seismic,0};
	//	color3s_for3dmprqpi($slicename,100)
	//	ColorScale/W=$grabwinchild(slicename)/C/N=textcc/X=-21.00/Y=5.00/F=0 heightPct=30,nticks=5,minor=1,tickLen=1.00,image=$slicename//;ColorScale/W=$grabwinchild(Fexyd)/C/N=text0/F=0/A=MC/Y=-120 image=$Fexyd
	//endif

	//if (divcolor_cons == 0)
	//	color3s_for3d($slicename,3)
	//	ColorScale/K/N=textcc
	//endif

	colorPRQPI()

	//** Indicative line
	string Zpp = "Zpp_"+mat3dn_cons
	wave zppw = $zpp
	Zppw=z_cons
end

//////////////////////////////////////////////////////////////////////////////////
//## Set color
//////////////////////////////////////////////////////////////////////////////////
Function colorPRQPI()
	//Update layers
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G z_cons
	variable/G ss_PRQPI


	variable/G colorratio_consFFT
	wave mat3dnw = $mat3dn_cons
	variable Z_constp=(z_cons-dimoffset(mat3dnw,zn_cons))/dimdelta(mat3dnw,zn_cons)
	string bare3d
	string barename = replaceString("_G",mat3dn_cons,"")

	//** g(r,V)
	string slicename = "Zslice_"+mat3dn_cons
	wave slicenamew =$slicename

	// Leave unpaired layers missing in the displayed slice.

	variable/G divcolor_cons
	if (divcolor_cons == 1)
		wavestats/Q slicenamew
		variable rangls = max(abs(V_max),abs(V_min))
		ModifyImage/W=$grabwinchild(slicename) $slicename ctab= {-color3s_for3dmprqpi($slicename,ss_PRQPI),color3s_for3dmprqpi($slicename,ss_PRQPI),:Packages:NewColortable:dvg_seismic,0};
		color3s_for3dmprqpi($slicename,100)
		ColorScale/W=$grabwinchild(slicename)/C/N=textcc/X=-21.00/Y=5.00/F=0 heightPct=30,nticks=5,minor=1,tickLen=1.00,image=$slicename//;ColorScale/W=$grabwinchild(Fexyd)/C/N=text0/F=0/A=MC/Y=-120 image=$Fexyd
	endif
	if (divcolor_cons == 0)
		color3s_for3d($slicename,3)
		ColorScale/K/N=textcc
	endif
end

//##############################################################
//** $ Functional Functions
//##############################################################

//////////////////////////////////////////////////////////////////////////////////
//## Return the sigma range value
//////////////////////////////////////////////////////////////////////////////////
Function color3s_for3dmprqpi(name,tt)
	wave name
	variable tt
	Variable lc,lh
	RQS_ImageColorRange(name,tt,lc,lh)
	return max(abs(lc),abs(lh))
end

//////////////////////////////////////////////////////////////////////////////////
//## Half-FFT to full FFT image, do not rely on cvtcmplx()
//////////////////////////////////////////////////////////////////////////////////
// Igor stores real-input FFT rows 0 ... Nx/2 and centered columns.
// The centered full grid includes -Nx/2 once, and keeps the entire DC row.
// This helper extends an even *real* quantity such as the phase projection.
Function extendffterealimage(name)
	Wave name
	Variable hx=DimSize(name,0)-1, ny=DimSize(name,1), cy=floor(ny/2)
	Variable dx=DimDelta(name,0)
	Duplicate/FREE name, name2
	Redimension/N=(2*hx,ny) name
	name[0,hx-1][] = name2[hx-p][mod(2*cy-q+ny,ny)]
	name[hx,*][] = name2[p-hx][q]
	SetScale/P x,-hx*dx,dx,WaveUnits(name2,0),name
	SetScale/P y,DimOffset(name2,1),DimDelta(name2,1),WaveUnits(name2,1),name
End

Function extendffterealimage_c(name)
	Wave/C name
	Variable hx=DimSize(name,0)-1, ny=DimSize(name,1), cy=floor(ny/2)
	Variable dx=DimDelta(name,0)
	Duplicate/FREE name, name2
	Redimension/N=(2*hx,ny) name
	name[0,hx-1][] = conj(name2[hx-p][mod(2*cy-q+ny,ny)])
	name[hx,*][] = name2[p-hx][q]
	SetScale/P x,-hx*dx,dx,WaveUnits(name2,0),name
	SetScale/P y,DimOffset(name2,1),DimDelta(name2,1),WaveUnits(name2,1),name
End

// A quarter turn must map every bin to another point on the same grid.
Function RQS_PRFourfoldGrid(wg)
	Wave wg
	Variable dx=abs(DimDelta(wg,0)), dy=abs(DimDelta(wg,1))
	if (DimSize(wg,0)!=DimSize(wg,1) || numtype(dx+dy) || min(dx,dy)<=0 || abs(dx-dy)>1e-8*max(dx,dy))
		Print "PR-QPI C4 requires a square grid with equal spacing. Use mode 1, 2 or 3 for other grids."
		return 0
	endif
	return 1
End

Function C4sym_PRQPI(name)
	Wave name
	if (!RQS_PRFourfoldGrid(name))
		return -1
	endif
	// Centered FFT indices are periodic. On even grids the Nyquist bin
	// maps to itself and the origin is N/2, not the geometric midpoint.
	Variable n=DimSize(name,0), twiceCenter=2*floor(n/2)
	Duplicate/FREE name, temp
	name[][] = (temp[p][q] + temp[mod(twiceCenter-q+n,n)][p] + temp[mod(twiceCenter-p+n,n)][mod(twiceCenter-q+n,n)] + temp[q][mod(twiceCenter-p+n,n)])/4
	return 0
End

//##############################################################
//##############################################################
//##############################################################
//##############################################################
// Modes 2-4 keep intermediates in double precision through projection and C4.
//##############################################################
//##############################################################
//##############################################################
//##############################################################

//##############################################################
//** #01 Old version  No Phase FFT w/o cvtcmplx of source data
//##############################################################
Function DBD_PRQPI_cP_wo(wg)
	wave wg
	RQL_Event("call","DBD_PRQPI_cP_wo","wg="+RQL_W(wg),1) // RQL29
	RQL_Input("DBD_PRQPI_cP_wo",wg) // RQL29
	if (!RQS_PRFourfoldGrid(wg))
		return -1
	endif

	variable zn_consl =2
	//** Auto ordering layer index
		variable zn = zn_consl
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum
		//print num2str(xn)+" "+num2str(yn)
	variable znstart = dimoffset(wg,zn)
	variable zndelta = dimdelta(wg,zn)

		//znstart + p*zndelta = 0, p should a int
	variable ptest = -znstart/zndelta
	string PR_QPI = nameofwave(wg)+"_PR_QPI"
		//string Rmap = nameofwave(wg)+"_R_map"
		//string Rhomap = nameofwave(wg)+"_Rho_map"
	variable i
		//print ptest
		//print mod(ptest,1)
	variable symmetrici
		//-(dimoffset(wg,zn)+i*dimdelta(wg,zn))=dimoffset(wg,zn)+symmetrici*dimdelta(wg,zn)


	string map_pE, map_mE
	map_pE="map_pE"
	map_mE="map_mE"


	print "Check for symmetric energy: the calculated step for 0 meV is "+num2str(ptest)
	print "Mirror index rounding error: "+num2str(abs(2*ptest-round(2*ptest)))

	if (abs(2*ptest-round(2*ptest)) <= 1e-3 && round(2*ptest) >= 0 && round(2*ptest) <= 2*(DimSize(wg,zn)-1))
			Make/D/N=(dimsize(wg,xn),dimsize(wg,yn))/O $map_pE
			Make/D/N=(dimsize(wg,xn),dimsize(wg,yn))/O $map_mE
			setscale/p x,dimoffset(wg,0),dimdelta(wg,0),"",$map_pE
			setscale/p y,dimoffset(wg,1),dimdelta(wg,1),"",$map_pE
			setscale/p x,dimoffset(wg,0),dimdelta(wg,0),"",$map_mE
			setscale/p y,dimoffset(wg,1),dimdelta(wg,1),"",$map_mE
			wave map_mEw = $map_mE
			wave map_pEw = $map_pE

			map_mEw[][] = wg[p][q][0]
			FFT/OUT=1/DEST=map_pEw_cmplx  map_pEw
			extendffterealimage_c(map_pEw_cmplx)

			make/O/N=(dimsize(map_pEw_cmplx,0),dimsize(map_pEw_cmplx,1),dimsize(wg,zn)) $PR_QPI
			//setscale/p z,dimoffset(wg,zn),dimdelta(wg,zn),"",$Zmap
			//setscale/p x,dimoffset(wg,xn),dimdelta(wg,xn),"",$Zmap
			//setscale/p y,dimoffset(wg,yn),dimdelta(wg,yn),"",$Zmap

			wave PR_QPIw = $PR_QPI



			i=0
			do
				symmetrici = round(2*ptest)-i
				if (symmetrici < 0 || symmetrici >= dimsize(wg,zn))
					PR_QPIw[][][i] = NaN
				else

					map_mEw[][] = wg[p][q][i]
					map_pEw[][] = wg[p][q][symmetrici]

					//FFT/OUT=1/DEST=map_pEw_cmplx  cvtcmplx(map_pEw)
					//FFT/OUT=1/DEST=map_mEw_cmplx  cvtcmplx(map_mEw)

					FFT/OUT=1/DEST=map_pEw_cmplx  map_pEw
					FFT/OUT=1/DEST=map_mEw_cmplx  map_mEw
					extendffterealimage_c(map_pEw_cmplx)
					extendffterealimage_c(map_mEw_cmplx)

					Make/D/N=(dimsize(map_pEw_cmplx,0),dimsize(map_pEw_cmplx,1))/O absmE
					setscale/p x,dimoffset(map_pEw_cmplx,0),dimdelta(map_pEw_cmplx,0),"",absmE
					setscale/p y,dimoffset(map_pEw_cmplx,1),dimdelta(map_pEw_cmplx,1),"",absmE
					duplicate/o absmE abspE
					duplicate/o absmE realpE
					duplicate/o absmE realmE
					duplicate/o absmE imagpE
					duplicate/o absmE imagmE
					duplicate/o absmE PRQPIslice


					realpE = real(map_pEw_cmplx)
					realmE = real(map_mEw_cmplx)
					imagpE = imag(map_pEw_cmplx)
					imagmE = imag(map_mEw_cmplx)
					// Project onto the reference phase. A zero reference has no phase.
					abspE = sqrt(realpE^2+imagpE^2)

					PRQPIslice = abspE > 0 ? (realmE*realpE+imagmE*imagpE)/abspE : NaN
					C4sym_PRQPI(PRQPIslice)

					PR_QPIw[][][i] = PRQPIslice[p][q]

				endif
				i+=1
			while(i<dimsize(wg,zn))

			setscale/p x,dimoffset(map_pEw_cmplx,0),dimdelta(map_pEw_cmplx,0),"",PR_QPIw
			setscale/p y,dimoffset(map_pEw_cmplx,1),dimdelta(map_pEw_cmplx,1),"",PR_QPIw
			setscale/p z,dimoffset(wg,zn),dimdelta(wg,zn),"",PR_QPIw
	RQL_Output("DBD_PRQPI_cP_wo",PR_QPIw) // RQL29

			killwaves abspE absmE realpE realmE imagpE imagmE PRQPIslice $map_mE $map_pE map_pEw_cmplx
	else
		print "PR-QPI needs a grid with opposite bias partners."
	endif
end

//##############################################################
//** #02 Old version  No Phase FFT w/ cvtcmplx of source data
//##############################################################
Function DBD_PRQPI_cP_w(wg)
	wave wg
	RQL_Event("call","DBD_PRQPI_cP_w","wg="+RQL_W(wg),1) // RQL29
	RQL_Input("DBD_PRQPI_cP_w",wg) // RQL29

	variable zn_consl =2
	//** Auto ordering layer index
		variable zn = zn_consl
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum
		//print num2str(xn)+" "+num2str(yn)
	variable znstart = dimoffset(wg,zn)
	variable zndelta = dimdelta(wg,zn)

		//znstart + p*zndelta = 0, p should a int
	variable ptest = -znstart/zndelta
	string PR_QPI = nameofwave(wg)+"_PR_QPI"
		//string Rmap = nameofwave(wg)+"_R_map"
		//string Rhomap = nameofwave(wg)+"_Rho_map"
	variable i
		//print ptest
		//print mod(ptest,1)
	variable symmetrici
		//-(dimoffset(wg,zn)+i*dimdelta(wg,zn))=dimoffset(wg,zn)+symmetrici*dimdelta(wg,zn)


	string map_pE, map_mE
	map_pE="map_pE"
	map_mE="map_mE"

	print "Check for symmetric energy: the calculated step for 0 meV is "+num2str(ptest)
	print "Mirror index rounding error: "+num2str(abs(2*ptest-round(2*ptest)))

	if (abs(2*ptest-round(2*ptest)) <= 1e-3 && round(2*ptest) >= 0 && round(2*ptest) <= 2*(DimSize(wg,zn)-1))
			Make/D/N=(dimsize(wg,xn),dimsize(wg,yn))/O $map_pE
			Make/D/N=(dimsize(wg,xn),dimsize(wg,yn))/O $map_mE
			setscale/p x,dimoffset(wg,0),dimdelta(wg,0),"",$map_pE
			setscale/p y,dimoffset(wg,1),dimdelta(wg,1),"",$map_pE
			setscale/p x,dimoffset(wg,0),dimdelta(wg,0),"",$map_mE
			setscale/p y,dimoffset(wg,1),dimdelta(wg,1),"",$map_mE
			wave map_mEw = $map_mE
			wave map_pEw = $map_pE

			make/O/N=(dimsize(wg,xn),dimsize(wg,yn),dimsize(wg,zn)) $PR_QPI
			//setscale/p z,dimoffset(wg,zn),dimdelta(wg,zn),"",$Zmap
			//setscale/p x,dimoffset(wg,xn),dimdelta(wg,xn),"",$Zmap
			//setscale/p y,dimoffset(wg,yn),dimdelta(wg,yn),"",$Zmap

			wave PR_QPIw = $PR_QPI

			i=0
			do
				symmetrici = round(2*ptest)-i
				if (symmetrici < 0 || symmetrici >= dimsize(wg,zn))
					PR_QPIw[][][i] = NaN
				else

					map_mEw[][] = wg[p][q][i]
					map_pEw[][] = wg[p][q][symmetrici]

					//FFT/OUT=1/DEST=map_pEw_cmplx  cvtcmplx(map_pEw)
					//FFT/OUT=1/DEST=map_mEw_cmplx  cvtcmplx(map_mEw)

					FFT/OUT=1/DEST=map_pEw_cmplx  cvtcmplx(map_pEw)
					FFT/OUT=1/DEST=map_mEw_cmplx  cvtcmplx(map_mEw)

					Make/D/N=(dimsize(map_pEw_cmplx,0),dimsize(map_pEw_cmplx,1))/O absmE
					setscale/p x,dimoffset(map_pEw_cmplx,0),dimdelta(map_pEw_cmplx,0),"",absmE
					setscale/p y,dimoffset(map_pEw_cmplx,1),dimdelta(map_pEw_cmplx,1),"",absmE
					duplicate/o absmE abspE
					duplicate/o absmE realpE
					duplicate/o absmE realmE
					duplicate/o absmE imagpE
					duplicate/o absmE imagmE
					duplicate/o absmE PRQPIslice


					realpE = real(map_pEw_cmplx)
					realmE = real(map_mEw_cmplx)
					imagpE = imag(map_pEw_cmplx)
					imagmE = imag(map_mEw_cmplx)
					// Project onto the reference phase. A zero reference has no phase.
					abspE = sqrt(realpE^2+imagpE^2)

					PRQPIslice = abspE > 0 ? (realmE*realpE+imagmE*imagpE)/abspE : NaN
					//C4sym_PRQPI(PRQPIslice)

					PR_QPIw[][][i] = PRQPIslice[p][q]

				endif
				i+=1
			while(i<dimsize(wg,zn))

			setscale/p x,dimoffset(map_pEw_cmplx,0),dimdelta(map_pEw_cmplx,0),"",PR_QPIw
			setscale/p y,dimoffset(map_pEw_cmplx,1),dimdelta(map_pEw_cmplx,1),"",PR_QPIw
			setscale/p z,dimoffset(wg,zn),dimdelta(wg,zn),"",PR_QPIw
	RQL_Output("DBD_PRQPI_cP_w",PR_QPIw) // RQL29
			killwaves abspE absmE realpE realmE imagpE imagmE PRQPIslice $map_mE $map_pE map_pEw_cmplx

	else
		print "PR-QPI needs a grid with opposite bias partners."
	endif
end

//##############################################################
//** #03 Old version  Phase FFT w/o cvtcmplx of source data
//##############################################################
Function DBD_PRQPI_FP_wo(wg)
	wave wg
	RQL_Event("call","DBD_PRQPI_FP_wo","wg="+RQL_W(wg),1) // RQL29
	RQL_Input("DBD_PRQPI_FP_wo",wg) // RQL29

	variable zn_consl =2
	//** Auto ordering layer index
		variable zn = zn_consl
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum
		//print num2str(xn)+" "+num2str(yn)
	variable znstart = dimoffset(wg,zn)
	variable zndelta = dimdelta(wg,zn)

		//znstart + p*zndelta = 0, p should a int
	variable ptest = -znstart/zndelta
	string PR_QPI = nameofwave(wg)+"_PR_QPI"
		//string Rmap = nameofwave(wg)+"_R_map"
		//string Rhomap = nameofwave(wg)+"_Rho_map"
	variable i
		//print ptest
		//print mod(ptest,1)
	variable symmetrici
		//-(dimoffset(wg,zn)+i*dimdelta(wg,zn))=dimoffset(wg,zn)+symmetrici*dimdelta(wg,zn)


	string map_pE, map_mE
	map_pE="map_pE"
	map_mE="map_mE"


	print "Check for symmetric energy: the calculated step for 0 meV is "+num2str(ptest)
	print "Mirror index rounding error: "+num2str(abs(2*ptest-round(2*ptest)))

	if (abs(2*ptest-round(2*ptest)) <= 1e-3 && round(2*ptest) >= 0 && round(2*ptest) <= 2*(DimSize(wg,zn)-1))
			Make/D/N=(dimsize(wg,xn),dimsize(wg,yn))/O $map_pE
			Make/D/N=(dimsize(wg,xn),dimsize(wg,yn))/O $map_mE
			setscale/p x,dimoffset(wg,0),dimdelta(wg,0),"",$map_pE
			setscale/p y,dimoffset(wg,1),dimdelta(wg,1),"",$map_pE
			setscale/p x,dimoffset(wg,0),dimdelta(wg,0),"",$map_mE
			setscale/p y,dimoffset(wg,1),dimdelta(wg,1),"",$map_mE
			wave map_mEw = $map_mE
			wave map_pEw = $map_pE

			map_mEw[][] = wg[p][q][0]
			FFT/OUT=1/DEST=map_pEw_cmplx  map_pEw
			extendffterealimage_c(map_pEw_cmplx)

			make/O/N=(dimsize(map_pEw_cmplx,0),dimsize(map_pEw_cmplx,1),dimsize(wg,zn)) $PR_QPI
			//setscale/p z,dimoffset(wg,zn),dimdelta(wg,zn),"",$Zmap
			//setscale/p x,dimoffset(wg,xn),dimdelta(wg,xn),"",$Zmap
			//setscale/p y,dimoffset(wg,yn),dimdelta(wg,yn),"",$Zmap

			wave PR_QPIw = $PR_QPI



			i=0
			do
				symmetrici = round(2*ptest)-i
				if (symmetrici < 0 || symmetrici >= dimsize(wg,zn))
					PR_QPIw[][][i] = NaN
				else

					map_mEw[][] = wg[p][q][i]
					map_pEw[][] = wg[p][q][symmetrici]


					FFT/OUT=3/DEST=absmE  map_mEw

					FFT/OUT=5/DEST=phasepE  map_pEw
					FFT/OUT=5/DEST=phasemE  map_mEw

					// Conjugation reverses both phases. Their cosine is even.
					Duplicate/O phasemE PRQPIslice
					PRQPIslice = absmE*cos(phasemE-phasepE)
					extendffterealimage(PRQPIslice)

					PR_QPIw[][][i] = PRQPIslice[p][q]


				endif
				i+=1
			while(i<dimsize(wg,zn))

			setscale/p x,dimoffset(map_pEw_cmplx,0),dimdelta(map_pEw_cmplx,0),"",PR_QPIw
			setscale/p y,dimoffset(map_pEw_cmplx,1),dimdelta(map_pEw_cmplx,1),"",PR_QPIw
			setscale/p z,dimoffset(wg,zn),dimdelta(wg,zn),"",PR_QPIw
	RQL_Output("DBD_PRQPI_FP_wo",PR_QPIw) // RQL29

			killwaves  absmE PRQPIslice $map_mE $map_pE phasepE phasemE map_pEw_cmplx
	else
		print "PR-QPI needs a grid with opposite bias partners."
	endif
end

