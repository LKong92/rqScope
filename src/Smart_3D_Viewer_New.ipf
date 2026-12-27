#pragma TextEncoding = "UTF-8"
#pragma rtGlobals=3				// Use modern global access method and strict wave access
#pragma DefaultTab={3,20,4}		// Set default tab width in Igor Pro 9 and later
Function ButtonProc_Cons3dplot(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Cons3dplot","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "d3d()"
End
Proc d3d(mat3dn,zn)
	string mat3dn
	variable zn = zn_cons
	Prompt mat3dn,"Name of the", popup getall3dwave()
	Prompt zn,"Index of the Energy"
	RQL_Event("args","d3d","mat3dn="+RQL_S(mat3dn) + ", " + "zn="+RQL_N(zn),1) // RQL29
	string/G mat3dn_cons = mat3dn
	variable/G zn_cons = zn //the Energy in which dimension?
	variable/G z_cons = (dimoffset($mat3dn_cons,zn_cons)+dimdelta($mat3dn_cons,zn_cons)*round((dimsize($mat3dn_cons,zn_cons)-1)/2)) //energy to show
	variable/G Znorm_cons
	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
		Variable xn = (zn == 0), yn = 1 + (zn != 2)
		//print num2str(xn)+" "+num2str(yn)

	//** Scaling the layer to show
		string slicename = "Zslice_"+mat3dn_cons
		make/o/N=(dimsize($mat3dn_cons,xn),dimsize($mat3dn_cons,yn)) $slicename
		setscale/p x,dimoffset($mat3dn_cons,xn),dimdelta($mat3dn_cons,xn),"",$slicename
		setscale/p y,dimoffset($mat3dn_cons,yn),dimdelta($mat3dn_cons,yn),"",$slicename

	//** Generate the average curve
		variable Z_constp=(z_cons-dimoffset($mat3dn_cons,zn_cons))/dimdelta($mat3dn_cons,zn_cons)
		//Z_cons = dimoffset($mat3dn,zn)+dimdelta($mat3dn,zn)*(Z_constp)

		string singlespectra = "sgsg_"+mat3dn_cons
		variable/G FFTmarque_3dplot = 1
		sumoned(singlespectra,mat3dn,zn)
		//duplicate/o wout1 $singlespectra
		//setscale/p x,dimoffset($mat3dn_cons,zn),dimdelta($mat3dn_cons,zn),"",$singlespectra
		//killwaves wout

		//display $singlespectra
		//print num2str(wavemin($singlespectra))+" "+num2str(wavemax($singlespectra))
		//wavestats  $singlespectra
		//wavestats wout1
		//make/o/n=(dimsize($mat3dn_cons,zn)) $singlespectra
		//setscale/p x,dimoffset($mat3dn_cons,zn),dimdelta($mat3dn_cons,zn),"",$singlespectra
		string Zpp = "Zpp_"+mat3dn_cons
		make/o/n=(2) $Zpp
		RQS_SpectrumScale($singlespectra,$Zpp)
		$Zpp=z_cons

	//** Generate layer image
		if(zn_cons == 0)
			$slicename[][]=$mat3dn_cons[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			$slicename[][]=$mat3dn_cons[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			$slicename[][]=$mat3dn_cons[p][q][Z_constp]
		endif

	//** Display layer image
		di2lf($slicename)
		color3s_for3d($slicename,3)
//		modifygraph width=300,height=300
//		ModifyGraph width={Plan,1,bottom,left}
//		SetAxis bottom dimoffset($slicename,0),dimoffset($slicename,0)+(dimsize($slicename,0)-1)*dimdelta($slicename,0)
//		SetAxis left dimoffset($slicename,1),dimoffset($slicename,1)+(dimsize($slicename,1)-1)*dimdelta($slicename,1)

//		if(stringmatch(mat3dn_cons,"*_I") == 1)
//			Label left "\\Z16 I(r,V)"
//		Endif
//		if(stringmatch(mat3dn_cons,"*_Z_map") == 1)
//			Label left "\\Z16 Z(r,V) = g(r,V)/g(r,-V)"
//		Endif
//		if(stringmatch(mat3dn_cons,"*_R_map") == 1)
//			Label left "\\Z16 R(r,V) = I(r,V)/I(r,-V)"
//		Endif
//		if(stringmatch(mat3dn_cons,"*_Rho_map") == 1)
//			Label left "\\Z16 ρ(r,V) = I(r,V)-I(r,-V) "
//		Endif
//		if(stringmatch(mat3dn_cons,"*_G") == 1)
//			Label left "\\Z16 g(r,V)"
//		Endif
        RQV3Image($mat3dn_cons,$slicename,xn,yn)
        String qvEnergy=RQV3LayerLabel($mat3dn_cons,zn_cons)


	//** Display FFT of the layer image
		variable/G colorratio_consFFT =30
		f_for3d()
		String FFToutm = slicename+"_FFT"+"_Modula"
		String FFToutmsym =  slicename+"_FFT"+"_sym"
		duplicate/o $FFToutm $FFToutmsym

		//**Show subwindow***********************************************************************************\\
//		display/N=ThreeDPlotFTslicewin; ModifyGraph margin(top)=72; modifygraph width=400,height=700
//		Display/HOST=#/W=(0,0.065,1,0.525);
//		appendimage $FFToutm
//		ModifyImage $FFToutm ctab= {*,*,VioletOrangeYellow,1}
//		ModifyGraph mirror=2,axThick=3
//		ModifyGraph width={Plan,1,bottom,left}
//		color3s_for3dinv($FFToutm,colorratio_consFFT)
//		TextBox/C/N=text1a/F=0/A=RT/X=0.00/Y=0.00 "FT(kx,ky)"

//		setActiveSubwindow ##;
//		Display/HOST=#/W=(0,0.532,1,1);
//		appendimage $FFToutmsym
//		ModifyImage $FFToutmsym ctab= {*,*,VioletOrangeYellow,1}
//		ModifyGraph mirror=2,axThick=3
//		ModifyGraph width={Plan,1,bottom,left}
//		color3s_for3dinv($FFToutmsym,colorratio_consFFT)
//		TextBox/C/N=text1a/F=0/A=RT/X=0.00/Y=0.00 "Symmetrized FT(kx,ky)"

//		setActiveSubwindow ##;
        RQV3FFT($mat3dn_cons,$FFToutm,$FFToutmsym,xn,yn,colorratio_consFFT)

//		SetVariable setvarz_csfftm title="σ",value=colorratio_consFFT,limits={1,inf,1},proc=SetVarProc_colorratio_consFFT,pos={210,6},size={112,16},fSize=11
		SetVariable setvarz_csfftm title="Contrast σ",value=colorratio_consFFT,limits={1,inf,1},proc=SetVarProc_colorratio_consFFT,pos={250,9},size={152,18},fSize=11
		variable/G symmode_3dplot = 1
//		PopupMenu symMode,title="Sym.  Mode",proc=PopMenuProc_symmode_3dplot,value="Non;Octect(D4);M_dia;M_x;C4",pos={8,4},size={186,20},bodyWidth=126,fSize=11
		PopupMenu symMode,title="Symmetry",proc=PopMenuProc_symmode_3dplot,value="None;D4;Diagonal mirror;X mirror;C4",pos={14,7},size={215,21},bodyWidth=137,fSize=11

		variable/G GBK2dornot_3dplot = 2
		variable/G GBK2dsigma_3dplot = 0.001
//		PopupMenu GBK2dMode,title="Bkg.Rmv?",proc=PopMenuProc_bkgrmv2D_3dplot,value="Yes;No",mode=2,pos={8,24},size={186,20},bodyWidth=126,fSize=11
		PopupMenu GBK2dMode,title="Remove BG",proc=PopMenuProc_bkgrmv2D_3dplot,value="Yes;No",mode=2,pos={14,34},size={215,21},bodyWidth=137,fSize=11
//		SetVariable setvarz_GBK2d title="σ_bkg",value=GBK2dsigma_3dplot,limits={0.0001,inf,0.01},proc=SetVarProc_bkgrmv2D_3dplot,pos={210,26},size={112,16},fSize=11
		SetVariable setvarz_GBK2d title="BG width",value=GBK2dsigma_3dplot,limits={0.0001,inf,0.01},proc=SetVarProc_bkgrmv2D_3dplot,pos={250,36},size={152,18},fSize=11


	//** Make subwindow to show average curve
		String rqsSliceHost = grabwin(slicename)
//		DoWindow/F $rqsSliceHost; ModifyGraph/W=$rqsSliceHost margin(bottom)=176,margin(left)=221,margin(top)=20,lblPosMode(left)=0,lblMargin(left)=164,lblPos(left)=44
//		Display/HOST=$rqsSliceHost/W=(0.282,0.714,1,1) $singlespectra
        DoWindow/F $rqsSliceHost
        GetWindow $rqsSliceHost wsize
        Variable qvWidth=V_right-V_left,qvHeight=V_bottom-V_top
//        Display/HOST=$rqsSliceHost/W=(196/qvWidth,(qvHeight-173)/qvHeight,1,1) $singlespectra
        Display/HOST=$rqsSliceHost/W=(196/qvWidth,(qvHeight-173)/qvHeight,1,(qvHeight-7)/qvHeight) $singlespectra
		String rqsSpectrum = rqsSliceHost+"#"+StringFromList(0,ChildWindowList(rqsSliceHost))
//		ModifyGraph/W=$rqsSpectrum rgb($singlespectra)=(52428,52428,52428)
        ModifyGraph/W=$rqsSpectrum rgb($singlespectra)=(28160,34560,39680),lsize($singlespectra)=1.6
		appendtoGraph/W=$rqsSpectrum/VERT $Zpp
//		ModifyGraph/W=$rqsSpectrum lsize($Zpp)=2,rgb($Zpp)=(0,0,0),nticks(bottom)=10,minor(bottom)=1
        ModifyGraph/W=$rqsSpectrum lsize($Zpp)=1.25,rgb($Zpp)=(58700,27700,13000),nticks(bottom)=7,minor(bottom)=1
		SetActiveSubwindow $rqsSliceHost	// The trace may no longer be the active subwindow.
	//** SetVariable of Layer energy
//		SetVariable setvarz_cons win=$grabwin(slicename),title="Z",value=z_cons,proc=SetVarProc_Cons3dplot,pos={8,34},size={131,18},fSize=11
		SetVariable setvarz_cons win=$grabwin(slicename),title=qvEnergy,value=z_cons,proc=SetVarProc_Cons3dplot,pos={14,45},size={180,18},fSize=11
		SetVariable setvarz_cons win=$grabwin(slicename),limits={dimoffset($mat3dn_cons,zn_cons),(dimoffset($mat3dn_cons,zn_cons)+dimdelta($mat3dn_cons,zn_cons)*(dimsize($mat3dn_cons,zn_cons)-1)),dimdelta($mat3dn_cons,zn_cons)}

	//**PopoMenu of Normalization or not
		variable setnormcurrentitem
		if (Znorm_cons == 2)
			setnormcurrentitem = 2
		else
			setnormcurrentitem = 1
		endif
//		PopupMenu popupnormornot win=$grabwin(slicename),proc=PopMenuProc_Znormornot,value="No;Norm",mode=setnormcurrentitem ,pos={54,109},size={86,20},bodyWidth=86,fSize=11//Yes is 2, No is 1
		PopupMenu popupnormornot win=$grabwin(slicename),proc=PopMenuProc_Znormornot,value="Raw;Normalize",mode=setnormcurrentitem ,pos={100,132},size={94,21},bodyWidth=94,fSize=11//Yes is 2, No is 1

	//** Knob to launch linecut
//		Button launchLinecut win=$grabwin(slicename),title="Launch Linecut",proc=ButtonProc_Cons3dplotlc,pos={8,140},size={132,22},fSize=11,fColor=(58082,61423,63736)
		Button launchLinecut win=$grabwin(slicename),title="Launch Linecut",proc=ButtonProc_Cons3dplotlc,pos={14,162},size={180,23},fSize=11,fColor=(65535,59881,43690)

	//** Cursor moving sts
		Cursor/W=$grabwin(slicename)/P/I/C=(1,65535,33232)/T=6 A $slicename 0,0
		//ShowInfo
		getsinglests($mat3dn_cons,0,0,zn_cons)

		string ssn = "sts_"+mat3dn_cons
		//display $ssn
		appendtoGraph/W=$rqsSpectrum/R $ssn
        RQV3Spectrum(rqsSliceHost,rqsSpectrum,$ssn,qvEnergy,qvHeight)
		SetWindow $grabwin(slicename) hook(myHook)=myCursorMovedHook
		SetWindow $grabwin(slicename) userData(rqSource)=GetWavesDataFolder($mat3dn_cons,2)
		SetWindow $grabwin(slicename) userData(rqEnergyDim)=num2istr(zn)
		UpdateControls_3dp(slicename, "A", 0,0)

	//** Knob to launch MultiMap, <only happen when use g(r,V) map, and ZMap exist>
		string multiexist = mat3dn_cons+"_Z_map"
		if(stringmatch(mat3dn_cons,"*_G") == 1)
			if (waveexists($multiexist) == 1)
//				Button launchMultiMap win=$grabwin(slicename),title="MultiMap",proc=ButtonProc_Cons3dplotmulti,pos={8,333},size={64,22},fSize=10
				Button launchMultiMap win=$grabwin(slicename),title="Multi-map",proc=ButtonProc_Cons3dplotmulti,pos={14,407},size={87,22},fSize=11
			endif
		Endif

	//** Button to lauch GapMap
//		Button launchGapMap win=$grabwin(slicename),title="GapMap",proc=ButtonProc_Cons3dplotgapmap,pos={8,360},size={132,22},fSize=11,fColor=(56283,61937,60652)
		Button launchGapMap win=$grabwin(slicename),title="Gap map",proc=ButtonProc_Cons3dplotgapmap,pos={14,435},size={180,22},fSize=11,fColor=(56283,61937,60652)
		variable/G l1_gapfit_3dplot = -3
		variable/G l2_gapfit_3dplot = -1
		variable/G r1_gapfit_3dplot = 1
		variable/G r2_gapfit_3dplot = 3
		variable/G mod_gapfit_3dplot = 1

	//** Knob to append T(r) or Δ(r)
		string appendvalue
		string gapmap = mat3dn_cons+"_Gap_map"
		if (waveexists($gapmap) == 1)
			appendvalue = "Remove;T(r);Δ(r)"
		else
			appendvalue = "Remove;T(r)"
		endif
		//PopupMenu appendtord win=$grabwin(slicename),pos={1,20},title="Append",proc=PopMenuProc_appendimage,value=appendvalue//appendvalue
		string winn = grabwinnonew(slicename)
//		string exbody ="PopupMenu appendtord win="+winn+",value= \""+appendvalue+"\""+",pos={8,83},size={131,20},bodyWidth=87,fSize=11,title=\"Append\",proc=PopMenuProc_appendimage"
		string exbody ="PopupMenu appendtord win="+winn+",value= \""+appendvalue+"\""+",pos={14,102},size={180,21},bodyWidth=112,fSize=11,title=\"Overlay\",proc=PopMenuProc_appendimage"
		execute exbody

	//** Knob to Calculate Shearing parameters
//		Button Getshear win=$grabwin(slicename),title="Shear(V)",proc=ButtonProc_Cons3dplotgetshear,pos={8,387},size={64,22},fSize=10
		Button Getshear win=$grabwin(slicename),title="Shear (V)",proc=ButtonProc_Cons3dplotgetshear,pos={14,463},size={180,22},fSize=11

	//** MultiFunctional FFT
//		PopupMenu FFTMode win=$grabwin(slicename),title="",proc=PopMenuProc_FFTmode_3dplot,value="Magnitude;Phase;Real;Imaginary;Complex",pos={8,202},size={132,20},bodyWidth=132,fSize=11
		PopupMenu FFTMode win=$grabwin(slicename),title="Output",proc=PopMenuProc_FFTmode_3dplot,value="Magnitude;Phase;Real;Imaginary;Complex",pos={14,242},size={180,21},bodyWidth=120,fSize=11
//		PopupMenu FFTwindow win=$grabwin(slicename),title="",proc=PopMenuProc_FFTWin_3dplot,value="None;Hanning;Hamming;Bartlet;Blackman;KaiserBessel20;KaiserBessel25;KaiserBessel30",pos={8,226},size={132,20},bodyWidth=132,fSize=11
		PopupMenu FFTwindow win=$grabwin(slicename),title="Window",proc=PopMenuProc_FFTWin_3dplot,value="None;Hanning;Hamming;Bartlet;Blackman;KaiserBessel20;KaiserBessel25;KaiserBessel30",pos={14,270},size={180,21},bodyWidth=120,fSize=11
//		Button FFTgo win=$grabwin(slicename),title="Apply",proc=ButtonProc_FFTapply_3dplot,pos={8,274},size={132,22},fSize=11,fColor=(58082,61423,63736)
		Button FFTgo win=$grabwin(slicename),title="Apply 3D FFT",proc=ButtonProc_FFTapply_3dplot,pos={14,326},size={180,23},fSize=11,fColor=(58082,61423,63736)

		// The Whole default is set before the initial spectrum is calculated.
//		PopupMenu FFTmarque win=$grabwin(slicename),title="",proc=PopMenuProc_FFTmarquearea_3dplot,value="Whole;In Marquee",pos={8,250},size={132,20},bodyWidth=132,fSize=11
		PopupMenu FFTmarque win=$grabwin(slicename),title="Area",proc=PopMenuProc_FFTmarquearea_3dplot,value="Whole;In Marquee",pos={14,298},size={180,21},bodyWidth=120,fSize=11


//		SetDrawEnv xcoord=abs,ycoord=abs,fillfgc=(58082,61423,63736),linethick=0
//		DrawRect 4,4,144,26
//		SetDrawEnv xcoord=abs,ycoord=abs,textrgb=(5911,12079,17990),fSize=11,fStyle=1
//		DrawText 10,22,"Spectra"
//		SetDrawEnv xcoord=abs,ycoord=abs,fillfgc=(58082,61423,63736),linethick=0
//		DrawRect 4,173,144,195
//		SetDrawEnv xcoord=abs,ycoord=abs,textrgb=(5911,12079,17990),fSize=11,fStyle=1
//		DrawText 10,191,"3D FFT"
//		SetDrawEnv xcoord=abs,ycoord=abs,fillfgc=(58082,61423,63736),linethick=0
//		DrawRect 4,305,144,327
//		SetDrawEnv xcoord=abs,ycoord=abs,textrgb=(5911,12079,17990),fSize=11,fStyle=1
//		DrawText 10,323,"Mapping"
        // Sidebar headings are drawn in RQV3Image before opening the FFT.

	//** Multi 2D lock-in
//		Button MultiLockin win=$grabwin(slicename), title="M-lockin",proc=ButtonProc_2dlockinmultifft,pos={76,333},size={64,22},fSize=10
		Button MultiLockin win=$grabwin(slicename), title="M-lockin",proc=ButtonProc_2dlockinmultifft,pos={107,407},size={87,22},fSize=11

	//** Lattice Segregation
//		Button Latticesegregation win=$grabwin(slicename), title="Latt.Serg",proc=ButtonProc_ls3dcons,pos={76,387},size={64,22},fSize=10
		Button Latticesegregation win=$grabwin(slicename), title="Lattice segregation",proc=ButtonProc_ls3dcons,pos={14,491},size={180,22},fSize=11

	//** Select subgroup average dI/dV
//		Button subavedidv win=$grabwin(slicename), title="Grp.dI/dV",proc=ButtonProc_subavedidv,pos={8,414},size={132,22},fSize=11
		Button subavedidv win=$grabwin(slicename), title="Group dI/dV",proc=ButtonProc_subavedidv,pos={14,519},size={180,22},fSize=11

	//** SetColor style
		variable/G divcolor_cons = 0
//		SetVariable setdiv_cons win=$grabwin(slicename),title="DivC",value=divcolor_cons,limits={0,1,1},proc=SetVarProc_Cons3dplotdivc,pos={8,58},size={131,18},fSize=11
		SetVariable setdiv_cons win=$grabwin(slicename),title="Diverging scale",value=divcolor_cons,limits={0,1,1},proc=SetVarProc_Cons3dplotdivc,pos={14,73},size={180,18},fSize=11,help={"0 uses the data range. 1 centers the colour scale on zero."}

	//** Turn off
//		Button turnoffls3d title="BACK",valueColor=(0,0,0),proc=ButtonProc_lsturnoff3d,pos={8,454},size={132,22},fSize=11,fColor=(58082,61423,63736)
//		Button turnoffls3d title="BACK",valueColor=(0,0,0),proc=ButtonProc_lsturnoff3d,pos={14,655},size={180,23},fSize=11,fColor=(1,65535,33232),win=$rqsSliceHost
		Button turnoffls3d title="BACK",valueColor=(0,0,0),proc=ButtonProc_lsturnoff3d,pos={14,qvHeight-38},size={180,23},fSize=11,fColor=(1,65535,33232),win=$rqsSliceHost

	//** make single spectra
//		Button selecshowsp title="P",proc=ButtonProc_selecshowsp,pos={8,109},size={39,20},fSize=11
		Button selecshowsp title="Plot STS",proc=ButtonProc_selecshowsp,pos={14,132},size={80,21},fSize=11,win=$rqsSliceHost,help={"Plot the spectrum at cursor A with the existing normalization and smoothing."}

	//** Tile window
//		tilewindows/WINS=grabwinnonew(slicename)/R/w=(3,0,83,85)/A=(1,1)
//		tilewindows/WINS="ThreeDPlotFTslicewin"/R/w=(40,0,94,85)/A=(1,1)
        DoWindow/F $rqsSliceHost
		//tilewindows/WINS=WinList("*", ";","WIN:1")/R/w=(3,0,83,85)/A=(2,3)
		//Dowindow/F $grabwin(slicename)
end

////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Interactive Cursor, to get 1D sts }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Static Function/S RQS_CursorGrid(traceName)
    String traceName
    SVAR/Z current=mat3dn_cons
    if (StringMatch(traceName,"Zslice_*"))
        String owner=KP_GridFromSlice(traceName)
        if (StringMatch(owner,"*_FFT3d"))
            owner=owner[0,strlen(owner)-7]
        endif
        Wave/Z src=$owner
        if (WaveExists(src) && WaveDims(src)==3)
            return owner
        endif
        return ""
    endif
    if (SVAR_Exists(current))
        return current
    endif
    return ""
End

Function myCursorMovedHook(s)
	STRUCT WMWinHookStruct &s
	Variable statusCode= 0
	strswitch( s.eventName )
		case "cursormoved":
			// see "Members of WMWinHookStruct Used with cursormoved Code"
            String ownerPath=GetUserData(s.winName,"","rqSource")
            if (strlen(ownerPath))
                Wave/Z localGrid=$RQS_CursorGrid(s.traceName)
                if (!WaveExists(localGrid))
                    return 0
                endif
                if (CmpStr(ownerPath,GetWavesDataFolder(localGrid,2)))
                    return 0
                endif
            endif
			UpdateControls_3dp(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)

			//Check if the FFT matrix exist
//			string/G mat3dn_cons
			String mat3dn_cons=RQS_CursorGrid(s.traceName)
			string fftslice = "Zslice_"+mat3dn_cons+"_FFT3d"
			wave fftslicew = $fftslice
			if (waveexists(fftslicew) == 0)
			else
				checkDisplayed/W=$grabwinnonew(fftslice) fftslicew
				if (V_flag == 1)
					UpdateControls_3dpf(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)
				endif
			endif

			break
	endswitch
	return statusCode
End

Function UpdateControls_3dp(traceName, cursorName, pointNumber, yPointNumber)
	String traceName, cursorName
	Variable pointNumber,yPointNumber
//	string/G mat3dn_cons
//	variable/G zn_cons
    String mat3dn_cons=RQS_CursorGrid(traceName)
    if (!strlen(mat3dn_cons))
        return 0
    endif
    Wave/Z grid=$mat3dn_cons
    if (!WaveExists(grid))
        return 0
    endif
    Variable zn_cons=RQS_LayerAxis(grid)
    if (zn_cons<0 || numtype(pointNumber+yPointNumber) || pointNumber<0 || yPointNumber<0)
        return 0
    endif
    if (pointNumber>=DimSize(grid,(zn_cons == 0)) || yPointNumber>=DimSize(grid,1+(zn_cons != 2)))
        return 0
    endif
	variable/G pointNumberx_3dp = pointNumber
	variable/G PointNumbery_3dp = yPointNumber


	getsinglests($mat3dn_cons,pointNumber,yPointNumber,zn_cons)
	//string ssn = "sts_"+mat3dn_cons
	//wave ssnw =$ssn
	//string singlespectra = "sgsg_"+mat3dn_cons
	//wave singlespectraw=$singlespectra
	//singlespectraw = ssnw
	//print pointNumber
	//print yPointNumber


	//Update the FFT cursor if displayed
		string fftslice = "Zslice_"+mat3dn_cons+"_FFT3d"
		wave fftslicew = $fftslice

		if (waveexists(fftslicew) == 0)
		else
			checkDisplayed/W=$grabwinnonew(fftslice) fftslicew
			if (V_flag == 1)
				Cursor/W=$grabwin_sfft(fftslice)/P/I/C=(1,65535,33232)/T=6 A $fftslice pointNumberx_3dp,PointNumbery_3dp
			endif
		endif
End
Function getsinglests(name,pp,qq,zn)
	wave name
	variable pp
	variable qq
	variable zn
	RQL_Event("call","getsinglests","name="+RQL_W(name) + ", " + "pp="+RQL_N(pp) + ", " + "qq="+RQL_N(qq) + ", " + "zn="+RQL_N(zn),2) // RQL29
	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
		//print num2str(xn)+" "+num2str(yn)
	string ssn = "sts_"+nameofwave(name)
	make/N=(dimsize(name,zn))/O $ssn
	setscale/p x,dimoffset(name,zn),dimdelta(name,zn),"",$ssn
	wave ssnw = $ssn
	//** Generate sts
		if(zn == 0)
			ssnw[] = name[p][pp][qq]
		endif
		if(zn == 1)
			ssnw[] = name[pp][p][qq]
		endif
		if(zn == 2)
			ssnw[] = name[pp][qq][p]
		endif

	RQS_NormalizeSpectrum(ssnw)
end

Function myCursorMovedHook2(s)
	STRUCT WMWinHookStruct &s
	string/G mat3dn_cons
	string slicename = "Zslice_"+mat3dn_cons

	UpdateControls_3dp(slicename,"A", s.pointNumber, s.yPointNumber)

End
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ normalize 3D by sts }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function PopMenuProc_Znormornot(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_Znormornot","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29

	string/G mat3dn_cons
	variable/G zn_cons
	variable/G Znorm_cons

	Znorm_cons=popNum

	Norma3dmatrix($mat3dn_cons,zn_cons)

	//Update layer
		Cons3dplotc()

	//Update FFT
		f_for3d()
		String FFToutm = "Zslice_"+mat3dn_cons+ "_FFT"	+"_Modula"
		color3s_for3d($FFToutm,30)

	//Update 2d-lock-in if exist
		string flagexis2dlockin = "Zslice_"+mat3dn_cons+"_phi_A"
		if (cmpstr(grabwinnonew(flagexis2dlockin),"") == 0)
		else
			execute "Const2dlockinc()"
		endif

	//Update FFTfilter if exist
		string flagexisfilter = "Zslice_"+mat3dn_cons+"_ftd"
		if (cmpstr(grabwinnonew(flagexisfilter),"") == 0)
		else
			execute "Const2dfilterc()"
		endif

	//Update extracted 1D wave
		//STRUCT WMWinHookStruct s
		//myCursorMovedHook2(s)
		variable/G pointNumberx_3dp, PointNumbery_3dp
		string slicename = "Zslice_"+mat3dn_cons
		UpdateControls_3dp(slicename,"A",pointNumberx_3dp,PointNumbery_3dp)
end

////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Dsiplay 3D matrix by selected layer:control function }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function SetVarProc_Cons3dplot(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_Cons3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29

	removeappendimage()
	string/G mat3dn_cons = KP_GridFromSlice(tpw())

	string barename = KP_GridStemFromG(mat3dn_cons)
	string sliceI = "Zslice_"+barename+"_I"
	string sliceZ = "Zslice_"+mat3dn_cons+"_Z_map"
	string sliceR = "Zslice_"+mat3dn_cons+"_R_map"
	string sliceRho = "Zslice_"+mat3dn_cons+"_Rho_map"

	//Update layers
		Cons3dplotc()

	//Update the FFT matrix if displayed
		string fftslice = "Zslice_"+mat3dn_cons+"_FFT3d"
		wave fftslicew = $fftslice

		if (waveexists(fftslicew) == 0)
		else
			checkDisplayed/W=$grabwinnonew(fftslice) fftslicew
			if (V_flag == 1)
				Cons3dplotcf()
			endif
		endif

	//Update 2d-lock-in if exist
		string flagexis2dlockin
		flagexis2dlockin = "Zslice_"+mat3dn_cons+"_phi_A"
		if (cmpstr(grabwinnonew(flagexis2dlockin),"") == 0)
		else
			execute "Const2dlockinc()"
		endif

		flagexis2dlockin = sliceI+"_phi_A"
		if (cmpstr(grabwinnonew(flagexis2dlockin),"") == 0)
		else
			execute "Const2dlockinc()"
		endif

		flagexis2dlockin = sliceZ+"_phi_A"
		if (cmpstr(grabwinnonew(flagexis2dlockin),"") == 0)
		else
			execute "Const2dlockinc()"
		endif

		flagexis2dlockin = sliceR+"_phi_A"
		if (cmpstr(grabwinnonew(flagexis2dlockin),"") == 0)
		else
			execute "Const2dlockinc()"
		endif

		flagexis2dlockin = sliceRho+"_phi_A"
		if (cmpstr(grabwinnonew(flagexis2dlockin),"") == 0)
		else
			execute "Const2dlockinc()"
		endif

	//Update lattice segregation if exist
		string lscheck = "segmatrix_Zslice_"+mat3dn_cons
		if (cmpstr(grabwinchild(lscheck),"") == 0)
		else
			MDoLSegrereapply()
		endif

	//Update FFTfilter if exist
		string flagexisfilter
		flagexisfilter = "Zslice_"+mat3dn_cons+"_ftd"
		if (cmpstr(grabwinnonew(flagexisfilter),"") == 0)
		else
			execute "Const2dfilterc()"
		endif

		flagexisfilter = sliceI+"_ftd"
		if (cmpstr(grabwinnonew(flagexisfilter),"") == 0)
		else
			execute "Const2dfilterc()"
		endif

		flagexisfilter = sliceZ+"_ftd"
		if (cmpstr(grabwinnonew(flagexisfilter),"") == 0)
		else
			execute "Const2dfilterc()"
		endif

		flagexisfilter = sliceR+"_ftd"
		if (cmpstr(grabwinnonew(flagexisfilter),"") == 0)
		else
			execute "Const2dfilterc()"
		endif

		flagexisfilter = sliceRho+"_ftd"
		if (cmpstr(grabwinnonew(flagexisfilter),"") == 0)
		else
			execute "Const2dfilterc()"
		endif

		//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif

	//Update symmetrized FT if exist
		variable/G colorratio_consFFT
		variable/G symmode_3dplot
		string slicename = "Zslice_"+mat3dn_cons
		String FFToutm = slicename+"_FFT"+"_Modula"
		String FFToutmsym = slicename+"_FFT"+"_sym"
		duplicate/o $FFToutm $FFToutmsym

		if (symmode_3dplot == 2)
			D4_sym_3dplot($FFToutmsym)
			color3s_subfor3dFFT($FFToutmsym,colorratio_consFFT)
		endif

		if (symmode_3dplot == 3)
			Mdiag_sym_3dplot($FFToutmsym)
			color3s_subfor3dFFT($FFToutmsym,colorratio_consFFT)
		endif

		if (symmode_3dplot == 4)
			Mx_sym_3dplot($FFToutmsym)
			color3s_subfor3dFFT($FFToutmsym,colorratio_consFFT)
		endif

		if (symmode_3dplot == 5)
			C4_sym_3dplot($FFToutmsym)
			color3s_subfor3dFFT($FFToutmsym,colorratio_consFFT)
		endif




End

////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Update layer }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function Cons3dplotc()
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G z_cons

	variable/G colorratio_consFFT
	wave mat3dnw = $mat3dn_cons
	variable Z_constp=(z_cons-dimoffset(mat3dnw,zn_cons))/dimdelta(mat3dnw,zn_cons)
	string bare3d
	string barename = KP_GridStemFromG(mat3dn_cons)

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


	variable/G divcolor_cons
	if (divcolor_cons == 1)
		RQS_ApplyDivColor(slicenamew)
	endif

	if (divcolor_cons == 0)
		color3s_for3d($slicename,3)
		ColorScale/K/N=textcc
	endif

//	if (checkmultiopen(12) == 0)
	if (checkmultiopen(14) == 0)
	else
		color3s_for3dm($slicename,3)
	endif
	f_for3d()
	String FFToutm = "Zslice_"+mat3dn_cons+ "_FFT"	+"_Modula"
	color3s_subfor3dFFT($FFToutm,colorratio_consFFT)
//	if (checkmultiopen(12) == 0)
	if (checkmultiopen(14) == 0)
	else
		color3s_for3dm($FFToutm,colorratio_consFFT)
	endif




//	if (checkmultiopen(12) == 0)
	if (checkmultiopen(14) == 0)
	else
	//** I(r,V)
		bare3d = barename+"_I"
		string sliceI = "Zslice_"+bare3d
		//make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceI
		//setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceI
		//setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceI
		wave sliceIw = $sliceI
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceIw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceIw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceIw[][]=bare3dw[p][q][Z_constp]
		endif

		color3s_for3dm(sliceIw,3)
		f_for3dmulti($sliceI)
		String FFTI = sliceI+"_FFT"+"_Modula"
		color3s_for3dm($FFTI,30)
	//** Z(r,V)
		bare3d = mat3dn_cons+"_Z_map"
		string sliceZ = "Zslice_"+bare3d
		//make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceZ
		//setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceZ
		//setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceZ
		wave sliceZw = $sliceZ
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceZw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceZw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceZw[][]=bare3dw[p][q][Z_constp]
		endif
		color3s_for3dm(sliceZw,3)
		f_for3dmulti($sliceZ)
		String FFTZ = sliceZ+"_FFT"+"_Modula"
		color3s_for3dm($FFTZ,30)


	//** R(r,V)
		bare3d = mat3dn_cons+"_R_map"
		string sliceR = "Zslice_"+bare3d
		//make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceR
		//setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceR
		//setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceR
		wave sliceRw = $sliceR
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceRw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceRw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceRw[][]=bare3dw[p][q][Z_constp]
		endif
		color3s_for3dm(sliceRw,3)
		f_for3dmulti($sliceR)
		String FFTR = sliceR+"_FFT"+"_Modula"
		color3s_for3dm($FFTR,30)


	//** Rho(r,V)
		bare3d = mat3dn_cons+"_Rho_map"
		string sliceRho = "Zslice_"+bare3d
		//make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceRho
		//setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceRho
		//setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceRho
		wave sliceRhow = $sliceRho
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceRhow[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceRhow[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceRhow[][]=bare3dw[p][q][Z_constp]
		endif
		color3s_for3dm(sliceRhow,3)
		f_for3dmulti($sliceRho)
		String FFTRho = sliceRho+"_FFT"+"_Modula"
//		color3s_for3dm($FFTRho,30)
		color3s_for3dm($FFTRho,30)
        String sliceLM="Zslice_"+mat3dn_cons+"_L_map"
        String fftLM=sliceLM+"_FFT_Modula"
        RQMultiL(mat3dnw,zn_cons,Z_constp,slicenamew,sliceIw)
        color3s_for3dm($sliceLM,3)
        color3s_for3dm($fftLM,30)
	endif




	//** Indicative line
	string Zpp = "Zpp_"+mat3dn_cons
	wave zppw = $zpp
	Zppw=z_cons
end
/////////////////////////////////////////////////////////////////////////////////////////////////
Function Norma3dmatrix(name,Zn)
	wave name
	variable zn
	RQL_Event("call","Norma3dmatrix","name="+RQL_W(name) + ", " + "Zn="+RQL_N(Zn),1) // RQL29
	RQL_Input("Norma3dmatrix",name) // RQL29

	variable/G Znorm_cons
	RQL_Event("state","Norma3dmatrix","Znorm_cons="+RQL_N(Znorm_cons),1) // RQL29

	//** Auto ordering layer index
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


		string nname = "Raw_"+nameofwave(name)

		variable avefactor
		variable i,j,k

	if (Znorm_cons == 1)
		wave nnnamew=$nname
		name = nnnamew
	else

		if (waveexists($nname) == 1)
		else
			duplicate/o name $nname
		endif
		wave nnnamew=$nname
		name = nnnamew
		k=0
		do
			j=0
			do
				avefactor=0
				i=0
				do
					if(zn == 0)
						avefactor+=nnnamew[i][j][k]
					endif
					if(zn == 1)
						avefactor+=nnnamew[j][i][k]
					endif
					if(zn == 2)
						avefactor+=nnnamew[j][k][i]
					endif
					i+=1
				while(i<dimsize(name,zn))


				if(zn == 0)
					name[][j][k]/=(avefactor/dimsize(nnnamew,zn))
				endif
				if(zn == 1)
					name[j][][k]/=(avefactor/dimsize(nnnamew,zn))
				endif
				if(zn == 2)
					name[j][k][]/=(avefactor/dimsize(nnnamew,zn))
				endif

				j+=1
			while(j<dimsize(name,xn))
			k+=1
		while(k<dimsize(name,yn))
	endif
	RQL_Output("Norma3dmatrix",name) // RQL29
end


//** End First Stage
//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&]
//** Start Second Stage



////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Launch arbitary Linecut extraction }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_Cons3dplotlc(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Cons3dplotlc","ctrlName="+RQL_S(ctrlName),1) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	RQL_Event("state","ButtonProc_Cons3dplotlc","mat3dn_cons="+RQL_S(mat3dn_cons) + ", " + "zn_cons="+RQL_N(zn_cons),1) // RQL29
	string slicename = "Zslice_"+mat3dn_cons

	variable/G angle_3dplot=0
	variable/G addY_3dplot=0
	variable/G addX_3dplot=0
	variable/G normornot_3dplot =1
	variable/G smornot_3dplot =0

	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn_cons)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
        Variable xn=(zn_cons == 0),yn=1+(zn_cons != 2)

	//** append H indicating line (Blue)
		variable qqs,qqe,pps,ppe,xxs,xxe,yys,yye
		variable Nx,Ny,Nz
		Nx = dimsize($mat3dn_cons,xn)
		Ny = dimsize($mat3dn_cons,yn)
		Nz = dimsize($mat3dn_cons,zn_cons)
		pps=findstartpp(mat3dn_cons,angle_3dplot,zn_cons,addY_3dplot)
		ppe=findendpp(mat3dn_cons,angle_3dplot,zn_cons,addY_3dplot)
		xxs = dimoffset($mat3dn_cons,xn)+pps*dimdelta($mat3dn_cons,xn)
		xxe = dimoffset($mat3dn_cons,xn)+ppe*dimdelta($mat3dn_cons,xn)
		qqs = round(tan(angle_3dplot*pi/180)*(pps-round(Nx/2))+round(Ny/2)+addY_3dplot)
		qqe = round(tan(angle_3dplot*pi/180)*(ppe-round(Nx/2))+round(Ny/2)+addY_3dplot)
		yys = dimoffset($mat3dn_cons,yn)+qqs*dimdelta($mat3dn_cons,yn)
		yye = dimoffset($mat3dn_cons,yn)+qqe*dimdelta($mat3dn_cons,yn)

		string linetest="linetest_"+mat3dn_cons
		make/N=2/o $linetest
		wave linetestw =$linetest
		linetestw={yys,yye}
		setscale/I x, xxs,xxe,"",linetestw
		appendtograph/W=$grabwin(slicename) linetestw
		ModifyGraph/W=$grabwin(slicename) lsize($linetest)=2,rgb($linetest)=(0,0,65535)

	//** append V indicating line (Green)**************
		variable qqsv,qqev,ppsv,ppev,xxsv,xxev,yysv,yyev
		qqsv=findstartqq(mat3dn_cons,angle_3dplot,zn_cons,addX_3dplot)
		qqev=findendqq(mat3dn_cons,angle_3dplot,zn_cons,addX_3dplot)
		yysv = dimoffset($mat3dn_cons,yn)+qqsv*dimdelta($mat3dn_cons,yn)
		yyev = dimoffset($mat3dn_cons,yn)+qqev*dimdelta($mat3dn_cons,yn)
		ppsv = round(tan(-angle_3dplot*pi/180)*(qqsv-round(Ny/2))+round(Nx/2)+addX_3dplot)
		ppev = round(tan(-angle_3dplot*pi/180)*(qqev-round(Ny/2))+round(Nx/2)+addX_3dplot)
		xxsv = dimoffset($mat3dn_cons,xn)+ppsv*dimdelta($mat3dn_cons,xn)
		xxev = dimoffset($mat3dn_cons,xn)+ppev*dimdelta($mat3dn_cons,xn)

		string linetestv="linetestv_"+mat3dn_cons
		make/N=2/o $linetestv
		wave linetestvw = $linetestv
		linetestvw={yysv,yyev}
		if(abs(angle_3dplot) < 0.1)
			setscale/I x, xxsv,1.0000001*xxsv,"",linetestvw
		else
			setscale/I x, xxsv,xxev,"",linetestvw
		endif
		appendtograph/W=$grabwin(slicename) linetestvw
		ModifyGraph/W=$grabwin(slicename) lsize($linetestv)=2,rgb($linetestv)=(16385,65535,41303)


	//**Extract LinecutH and make graph
		anglelinecutH(mat3dn_cons,angle_3dplot,zn_cons,addY_3dplot,normornot_3dplot,smornot_3dplot)
		string linecutH = "LH_"+mat3dn_cons

		//di($linecutH)
		//Modifygraph/W=$grabwinnonew(linecutH) width=250, height=450
		//PauseUpdate
		//Silent 1
		//ModifyGraph/W=$grabwinnonew(linecutH) axThick=3,axRGB=(0,0,65535),tlblRGB=(0,0,65535),alblRGB=(0,0,65535)


	//**Extract LinecutV and make graph
		anglelinecutV(mat3dn_cons,angle_3dplot,zn_cons,addX_3dplot,normornot_3dplot,smornot_3dplot)
		string linecutV = "LV_"+mat3dn_cons

		//di($linecutV)
		//Modifygraph/W=$grabwinnonew(linecutV) width=250, height=450
		//PauseUpdate
		//Silent 1
		//ModifyGraph/W=$grabwinnonew(linecutV) axThick=3,axRGB=(16385,65535,41303),tlblRGB=(16385,65535,41303),alblRGB=(16385,65535,41303)

	//**Calculate FT_y for LinecutH and LinecutV
		FFTL2_3dplot($linecutH)
		FFTL2_3dplot($linecutV)
		string FTy_linecutH = linecutH+ "_FTyM"
		string FTy_linecutV = linecutV+ "_FTyM"


	//**Show subwindow***********************************************************************************\\

//		display/N=ThreeDPlotlinecutwin; ModifyGraph margin(top)=72; modifygraph width=800,height=400
//		Display/HOST=#/W=(0,0.05,0.3,1);
//		appendimage $linecutH
//		ModifyImage $linecutH ctab= {*,*,VioletOrangeYellow,0}
//		ModifyGraph mirror=2,axThick=3
//		ModifyGraph axRGB=(0,0,65535),tlblRGB=(0,0,65535),alblRGB=(0,0,65535)
//		TextBox/C/N=text1a/F=0/A=RT/X=0.00/Y=0.00 "g(E,x)"

//		setActiveSubwindow ##;
//		Display/HOST=#/W=(0.7,0.05,1,1);
//		appendimage $linecutV
//		ModifyImage $linecutV ctab= {*,*,VioletOrangeYellow,0}
//		ModifyGraph mirror=2,axThick=3
//		ModifyGraph axRGB=(1,39321,19939),tlblRGB=(1,39321,19939),alblRGB=(1,39321,19939)
//		TextBox/C/N=text1a/F=0/A=RT/X=0.00/Y=0.00 "g(E,y)"

//		setActiveSubwindow ##;
//		Display/HOST=#/W=(0.25,0.05,0.75,0.53);
//		appendimage $FTy_linecutH
//		ModifyImage $FTy_linecutH ctab= {*,*,VioletOrangeYellow,1}
//		ModifyGraph mirror=2,axThick=3,axRGB=(0,0,65535),tlblRGB=(0,0,65535),alblRGB=(0,0,65535)
//		color3s_subfor3dFFT($FTy_linecutH,10)
//		TextBox/C/N=text1a/F=0/A=RT/X=0.00/Y=0.00 "FT(kx,E)"


//		setActiveSubwindow ##;
//		Display/HOST=#/W=(0.25,0.52,0.75,1);
//		appendimage $FTy_linecutV
//		ModifyImage $FTy_linecutV ctab= {*,*,VioletOrangeYellow,1}
//		ModifyGraph mirror=2,axThick=3,axRGB=(1,39321,19939),tlblRGB=(1,39321,19939),alblRGB=(1,39321,19939)
//		color3s_subfor3dFFT($FTy_linecutV,10)
//		TextBox/C/N=text1a/F=0/A=RT/X=0.00/Y=0.00 "FT(ky,E)"


//		setActiveSubwindow ##;
        RQV3Cuts($mat3dn_cons,$linecutH,$linecutV,$FTy_linecutH,$FTy_linecutV,xn,yn,zn_cons)
        SetWindow ThreeDPlotlinecutwin userdata(rqCutHost)=grabwinnonew(slicename)
        GetWindow ThreeDPlotlinecutwin wsize
        Variable stepX=(V_right-V_left)/4,fieldW=min(192,floor(stepX)-16)
        Variable colA=round((stepX-fieldW)/2),colB=round(colA+stepX)
        Variable colC=round(colA+2*stepX),colD=round(colA+3*stepX),actionW=floor((fieldW-8)/2)
        Variable/G sel_L_3dplot=0

	//**PopoMenu of Normalization or not
		//PopupMenu popupnormornot win=$grabwin(linecutV),title="Norm?",proc=PopMenuProc_normornot,value="Yes;No" //Yes is 1, No is 2
//		PopupMenu popupnormornot win=ThreeDPlotlinecutwin,title="Norm?",proc=PopMenuProc_normornot,value="Yes;No" //Yes is 1, No is 2
//		PopupMenu popupnormornot win=ThreeDPlotlinecutwin,title="Normalize",proc=PopMenuProc_normornot,value="Yes;No",pos={15,8},size={156,21},bodyWidth=80,fSize=11
		PopupMenu popupnormornot win=ThreeDPlotlinecutwin,title="Normalize",proc=PopMenuProc_normornot,value="Yes;No",pos={colA,8},size={fieldW,21},bodyWidth=fieldW-76,fSize=11


	//**PopoMenu of FT_Y or not
		variable/G FTy_3dplot = 1
//		PopupMenu popupFTYornot win=ThreeDPlotlinecutwin,title="FT_y?",proc=PopMenuProc_ftyornot,value="Yes;No",pos={450,1} //Yes is 1, No is 2
//		PopupMenu popupFTYornot win=ThreeDPlotlinecutwin,title="Update FFT",proc=PopMenuProc_ftyornot,value="Yes;No",pos={15,36},size={156,21},bodyWidth=80,fSize=11
		PopupMenu popupFTYornot win=ThreeDPlotlinecutwin,title="Update FFT",proc=PopMenuProc_ftyornot,value="Yes;No",pos={colA,35},size={fieldW,21},bodyWidth=fieldW-76,fSize=11
		variable/G Ftysigma_3dplot	= 10
//		SetVariable popupFTYornotsigma win=ThreeDPlotlinecutwin,title="σ_H",value=Ftysigma_3dplot,proc=SetVarProc_ftyornotsigma,limits={0,inf,0.5},size={65,14},pos={421,18}
//		SetVariable popupFTYornotsigma win=ThreeDPlotlinecutwin,title="H contrast σ",value=Ftysigma_3dplot,proc=SetVarProc_ftyornotsigma,limits={0,inf,0.5},size={144,18},pos={190,38},fSize=11
		SetVariable popupFTYornotsigma win=ThreeDPlotlinecutwin,title="H contrast σ",value=Ftysigma_3dplot,proc=SetVarProc_ftyornotsigma,limits={0,inf,0.5},size={fieldW,18},pos={colC,37},fSize=11
		variable/G Ftysigma2_3dplot	= 10
//		SetVariable popupFTYornotsigma2 win=ThreeDPlotlinecutwin,title="σ_V",value=Ftysigma2_3dplot,proc=SetVarProc_ftyornotsigma2,limits={0,inf,0.5},size={65,14},pos={493,18}
//		SetVariable popupFTYornotsigma2 win=ThreeDPlotlinecutwin,title="V contrast σ",value=Ftysigma2_3dplot,proc=SetVarProc_ftyornotsigma2,limits={0,inf,0.5},size={144,18},pos={351,38},fSize=11
		SetVariable popupFTYornotsigma2 win=ThreeDPlotlinecutwin,title="V contrast σ",value=Ftysigma2_3dplot,proc=SetVarProc_ftyornotsigma2,limits={0,inf,0.5},size={fieldW,18},pos={colD,37},fSize=11

		variable/G q0remove_3dplot = 2
//		PopupMenu popupq0removeornot win=ThreeDPlotlinecutwin,title="Gaus_bkg?",proc=PopMenuProc_bkgornot,value="Yes;No", pos={645,1},mode=2 //Yes is 1, No is 2
//		PopupMenu popupq0removeornot win=ThreeDPlotlinecutwin,title="Remove BG",proc=PopMenuProc_bkgornot,value="Yes;No", pos={511,36},mode=2,size={161,21},bodyWidth=78,fSize=11
		PopupMenu popupq0removeornot win=ThreeDPlotlinecutwin,title="Remove BG",proc=PopMenuProc_bkgornot,value="Yes;No", pos={colA,62},mode=2,size={fieldW,21},bodyWidth=fieldW-76,fSize=11

		variable/G sigmaremover_3dplot = 0.01
//		SetVariable popupq0removesigma win=ThreeDPlotlinecutwin,title="σ_Gaus",value=sigmaremover_3dplot,proc=SetVarProc_bkgornotsigma,limits={0.0001,inf,0.01},size={100,14},pos={650,18}
//		SetVariable popupq0removesigma win=ThreeDPlotlinecutwin,title="BG width",value=sigmaremover_3dplot,proc=SetVarProc_bkgornotsigma,limits={0.0001,inf,0.01},size={146,18},pos={696,38},fSize=11
		SetVariable popupq0removesigma win=ThreeDPlotlinecutwin,title="BG width",value=sigmaremover_3dplot,proc=SetVarProc_bkgornotsigma,limits={0.0001,inf,0.01},size={fieldW,18},pos={colB,64},fSize=11


	//**SetVar of Smooth
		//SetVariable setvarsmooth3dplot win=$grabwin(linecutV),title="Smooth?",pos={1,21},size={88,14},value=smornot_3dplot,proc=SetVarProc_smornot_3dplot
		//SetVariable setvarsmooth3dplot win=$grabwin(linecutV),limits={0,inf,1}
//		SetVariable setvarsmooth3dplot win=ThreeDPlotlinecutwin,title="Smooth?",pos={91,3},size={70,14},value=smornot_3dplot,proc=SetVarProc_smornot_3dplot,limits={0,inf,1}
//		SetVariable setvarsmooth3dplot win=ThreeDPlotlinecutwin,title="Smooth",pos={190,10},size={144,18},value=smornot_3dplot,proc=SetVarProc_smornot_3dplot,limits={0,inf,1},fSize=11
		SetVariable setvarsmooth3dplot win=ThreeDPlotlinecutwin,title="Smooth",pos={colB,37},size={fieldW,18},value=smornot_3dplot,proc=SetVarProc_smornot_3dplot,limits={0,inf,1},fSize=11

	//**SetVar of Rotation
//		SetVariable setvarangle win=ThreeDPlotlinecutwin,title="Rotate",size={65,14},value=angle_3dplot,proc=SetVarProc_rotate3dplot,pos={203,18}
//		SetVariable setvarangle win=ThreeDPlotlinecutwin,title="Angle (°)",size={144,18},value=angle_3dplot,proc=SetVarProc_rotate3dplot,pos={351,10},fSize=11
		SetVariable setvarangle win=ThreeDPlotlinecutwin,title="Angle (°)",size={fieldW,18},value=angle_3dplot,proc=SetVarProc_rotate3dplot,pos={colB,10},fSize=11
		SetVariable setvarangle win=ThreeDPlotlinecutwin,limits={-89,89,1}

	//**SetVar of AddY [set the Yrange(angel) by auto search]
//		SetVariable setaddY win=ThreeDPlotlinecutwin,title="LH",size={65,14},value=addY_3dplot,proc=SetVarProc_addY3dplot,pos={169,3}
//		SetVariable setaddY win=ThreeDPlotlinecutwin,title="H offset (px)",size={161,18},value=addY_3dplot,proc=SetVarProc_addY3dplot,pos={511,10},fSize=11
		SetVariable setaddY win=ThreeDPlotlinecutwin,title="H offset (px)",size={fieldW,18},value=addY_3dplot,proc=SetVarProc_addY3dplot,pos={colC,10},fSize=11
		duplicate/o findrangeforangle_LH(mat3dn_cons,angle_3dplot,zn_cons) rotateYlimit
		SetVariable setaddY win=ThreeDPlotlinecutwin,limits={rotateYlimit[0],rotateYlimit[1],1}

	//**SetVar of AddX [set the Xrange(angel) by auto search]
//		SetVariable setaddX win=ThreeDPlotlinecutwin,title="LV",size={65,14},value=addX_3dplot,proc=SetVarProc_addX3dplot,pos={236,3}
//		SetVariable setaddX win=ThreeDPlotlinecutwin,title="V offset (px)",size={146,18},value=addX_3dplot,proc=SetVarProc_addX3dplot,pos={696,10},fSize=11
		SetVariable setaddX win=ThreeDPlotlinecutwin,title="V offset (px)",size={fieldW,18},value=addX_3dplot,proc=SetVarProc_addX3dplot,pos={colD,10},fSize=11
		duplicate/o findrangeforangle_LV(mat3dn_cons,angle_3dplot,zn_cons) rotateXlimit
		SetVariable setaddX win=ThreeDPlotlinecutwin,limits={rotateXlimit[0],rotateXlimit[1],1}



	//** Control of Advanced Modes
//		popupmenu popselectmode3d win=ThreeDPlotlinecutwin,bodyWidth=65,proc=PopMenuProc_selmode3dplot,value="2Point;FreeHand;Circular",bodyWidth=68,pos={330,1}
//        PopupMenu popselectmode3d win=ThreeDPlotlinecutwin,title="Path",proc=PopMenuProc_selmode3dplot,value="2Point;FreeHand;Circular",bodyWidth=100,pos={860,8},size={142,20},fSize=11
        PopupMenu popselectmode3d win=ThreeDPlotlinecutwin,title="Path",proc=PopMenuProc_selmode3dplot,value="2Point;FreeHand;Circular",bodyWidth=fieldW-40,pos={colC,62},size={fieldW,21},fSize=11
//		Button Bfreehandprofile3d win=ThreeDPlotlinecutwin, title="Go",proc=ButtonProc_L3dplotdo,fSize=11,size={30,10},pos={350,20}
//		Button Bfreehandprofile3d win=ThreeDPlotlinecutwin, title="Go",proc=ButtonProc_L3dplotdo,fSize=11,size={72,21},pos={1016,8},fColor=(65535,59881,43690)
		Button Bfreehandprofile3d win=ThreeDPlotlinecutwin, title="Go",proc=ButtonProc_L3dplotdo,fSize=11,size={actionW,21},pos={colD,62},fColor=(65535,59881,43690)
        PopupMenu popselectmode3d,win=ThreeDPlotlinecutwin,mode=0,popvalue="Select"
        Button Bfreehandprofile3d,win=ThreeDPlotlinecutwin,disable=2,help={"Trace with cursor A on the 3D image, then click Go."}


	//** Turn off
//		Button turnoffls3d valueColor=(0,0,0),fColor=(1,65535,33232),proc=ButtonProc_lsturnoff3d,title="X",size={25,18},pos={771,6}
//		Button turnoffls3d valueColor=(0,0,0),fColor=(1,65535,33232),proc=RQV3CloseCuts,title="BACK",size={72,21},pos={1016,36},fSize=11
		Button turnoffls3d valueColor=(0,0,0),fColor=(1,65535,33232),proc=RQV3CloseCuts,title="BACK",size={actionW,21},pos={colD+fieldW-actionW,62},fSize=11



	//** Tile window
		//tilewindows/WINS=grabwinnonew(linecutV)/R/w=(29.5,0,92,100)/A=(1,1)
		//tilewindows/WINS=grabwinnonew(linecutH)/R/w=(51,0,92,100)/A=(1,1)
//		tilewindows/WINS="ThreeDPlotlinecutwin"/R/w=(29.5,0,92,100)/A=(1,1)
        DoWindow/F ThreeDPlotlinecutwin
end


Function SetVarProc_ftyornotsigma(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_ftyornotsigma","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29

	string/G mat3dn_cons
	variable/G zn_cons
	string slicename = "Zslice_"+mat3dn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot
	variable/G FTy_3dplot
	variable/G Ftysigma_3dplot
	variable/G Ftysigma2_3dplot

	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"



	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
		color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif
end

Function SetVarProc_ftyornotsigma2(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_ftyornotsigma2","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29

	string/G mat3dn_cons
	variable/G zn_cons
	string slicename = "Zslice_"+mat3dn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot
	variable/G FTy_3dplot
	variable/G Ftysigma_3dplot
	variable/G Ftysigma2_3dplot

	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"



	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
		color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif
end


Function PopMenuProc_bkgornot(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_bkgornot","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29

	string/G mat3dn_cons
	variable/G zn_cons
	string slicename = "Zslice_"+mat3dn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot
	variable/G FTy_3dplot

	variable/G q0remove_3dplot


	q0remove_3dplot=popNum
	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"

//	variable/G Ftysigma_3dplot
        Variable/G Ftysigma_3dplot,Ftysigma2_3dplot

	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
//		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
        color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif
end

Function SetVarProc_bkgornotsigma(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_bkgornotsigma","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29

	string/G mat3dn_cons
	variable/G zn_cons
	string slicename = "Zslice_"+mat3dn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot
	variable/G FTy_3dplot
	variable/G Ftysigma_3dplot
	variable/G Ftysigma2_3dplot

	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"



	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
		color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif
end

Function PopMenuProc_ftyornot(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_ftyornot","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29

	string/G mat3dn_cons
	variable/G zn_cons
	string slicename = "Zslice_"+mat3dn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot
	variable/G FTy_3dplot

	FTy_3dplot=popNum
	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"

//	variable/G Ftysigma_3dplot
        Variable/G Ftysigma_3dplot,Ftysigma2_3dplot

	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
//		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
        color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif
end

Function color3s_subfor3dFFT(name,tt)
	wave name
	variable tt
	Variable lc,lh
	RQS_ImageColorRange(name,tt,lc,lh)
//	ModifyImage/W=$grabwinchild(nameofwave(name)) $nameofwave(name) ctab={lc,lh,VioletOrangeYellow,1}
    String targetM=grabwinchild(NameOfWave(name))
    if (WinType("ThreeDPlotFTslicewin")==1)
        if (WhichListItem(NameOfWave(name),ImageNameList("ThreeDPlotFTslicewin#G0",";"))>=0)
            targetM="ThreeDPlotFTslicewin#G0"
        endif
    endif
    ModifyImage/W=$targetM $NameOfWave(name) ctab={lc,lh,VioletOrangeYellow,1}
end

////////////////////////////////////////////////////////////////////////////////////////////////////////////
//##000
//** 1D FT along y for the linecuts
Function FFTL2_3dplot(name)
	wave name
	func_NaN0(name)
	String FFTout,nameout
	variable pc,qc
		FFTout = nameofWave(name) + "_FTy"
		FFT/WINF=Hanning/ROWS/DEST=$FFTout cvtcmplx(name)
		Complextorealf_3dplot($FFTout)

		nameout =FFTout+"M"
		wave nameoutw = $nameout

		matrixtranspose nameoutw
		pc = round((-dimoffset(nameoutw,0))/dimdelta(nameoutw,0))
		qc=round((-dimoffset(nameoutw,1))/dimdelta(nameoutw,1))

		nameoutw[pc][] = mean(nameoutw)
		killwaves $FFTout

		variable/G q0remove_3dplot
		variable/G sigmaremover_3dplot
		if (q0remove_3dplot == 1)
			FTgremover_3dploty(nameoutw,sigmaremover_3dplot)
		endif
    if (WinType("ThreeDPlotlinecutwin")==1 && StringMatch(NameOfWave(name),"LH_*"))
        String pathKind=GetUserData("ThreeDPlotlinecutwin","","rqCutKind")
        if (strlen(pathKind))
            TitleBox qvCut2,win=ThreeDPlotlinecutwin,title=pathKind+" FFT"
            Label/W=ThreeDPlotlinecutwin#G2 bottom GetUserData("ThreeDPlotlinecutwin","","rqCutFreq")
        endif
    endif
end

Function Complextorealf_3dplot(name1w)
	wave name1w
	string name
	string name1 = nameOfWave(name1w)
		name=name1+"M"
		make/o/N=(dimsize(name1w,0),dimsize(name1w,1)) $name
		wave namew = $name
		namew=sqrt(real(name1w)^2+imag(name1w)^2)
	setscale/i x,dimoffset(name1w,0),dimoffset(name1w,0)+dimdelta(name1w,0)*(dimsize(name1w,0)-1),"",namew
	setscale/i y,dimoffset(name1w,1),dimoffset(name1w,1)+dimdelta(name1w,1)*(dimsize(name1w,1)-1),"",namew
end

Function FTgremover_3dploty(name,sigma)
	wave name
	variable sigma
	duplicate/o name gmask
	make/n=4 gmaskpara
	gmaskpara = {0,1,0,sigma}
	gmask = 1-Gauss1D(gmaskpara,x)

	name *= gmask
	killwaves gmaskpara gmask
end


////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//** INTERACTING FUNCTIONAL: Control Function
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////

////////////////////////////////////////////////////////////////////////////////////////////////////////////
//##01
//** Control Function:Change addY,
//** Call to change LinecutH and change the indicative line
Function SetVarProc_addY3dplot(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_addY3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot


	anglelinecutH(mat3dn_cons,angle_3dplot,zn_cons,addY_3dplot,normornot_3dplot,smornot_3dplot)
	angleline_3dp()

	//
	//slicesMDC($linecutH)

	variable/G FTy_3dplot
	variable/G Ftysigma_3dplot
	variable/G Ftysigma2_3dplot

	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"

	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
		color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif

	TextBox/W=$grabwinchild(linecutH)/K/N=text0





end
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//##02
//** Control Function:Change addX,
//** Call to change LinecutH and change the indicative line
Function SetVarProc_addX3dplot(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_addX3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot

	anglelinecutV(mat3dn_cons,angle_3dplot,zn_cons,addX_3dplot,normornot_3dplot,smornot_3dplot)
	angleline_3dp()

	variable/G FTy_3dplot
	variable/G Ftysigma_3dplot
	variable/G Ftysigma2_3dplot

	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"

	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
		color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif

	//string linecutH = "LH_"+mat3dn_cons
	//slicesMDC($linecutH)
end

////////////////////////////////////////////////////////////////////////////////////////////////////////////
//##03
//** Control Function:Change Rotation,
//** Call to change LinecutH, LinecutV and change the indicative line, and Setvariable range setaddX/setaddY
Function SetVarProc_rotate3dplot(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_rotate3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot

	string slicename = "Zslice_"+mat3dn_cons

	//Update Linecut
		anglelinecutH(mat3dn_cons,angle_3dplot,zn_cons,addY_3dplot,normornot_3dplot,smornot_3dplot)
		anglelinecutV(mat3dn_cons,angle_3dplot,zn_cons,addX_3dplot,normornot_3dplot,smornot_3dplot)

	//Update indicative line
		angleline_3dp()

	//Reset the range for addY
		duplicate/o findrangeforangle_LH(mat3dn_cons,angle_3dplot,zn_cons) rotateYlimit
		SetVariable setaddY win=ThreeDPlotlinecutwin,limits={rotateYlimit[0],rotateYlimit[1],1}

	//Reset the range for addX
		duplicate/o findrangeforangle_LV(mat3dn_cons,angle_3dplot,zn_cons) rotateXlimit
		SetVariable setaddX win=ThreeDPlotlinecutwin,limits={rotateXlimit[0],rotateXlimit[1],1}

		//string linecutH = "LH_"+mat3dn_cons
		//slicesMDC($linecutH)

	variable/G FTy_3dplot
	variable/G Ftysigma_3dplot
	variable/G Ftysigma2_3dplot

	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"

	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
		color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif

	TextBox/W=$grabwinchild(linecutH)/K/N=text0


end

////////////////////////////////////////////////////////////////////////////////////////////////////////////
//##04
//** Control Function:Change Normalization or not,
//**
Function PopMenuProc_normornot(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_normornot","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29

	string/G mat3dn_cons
	variable/G zn_cons
	string slicename = "Zslice_"+mat3dn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot
	normornot_3dplot=popNum
	//print normornot
	//String toexecute1,toexecute2,toexecute
	//topgraphcolorinv=num2str(popNum-1)
	string linecutH = "LH_"+mat3dn_cons
	wave linecutHw=$linecutH
	string linecutV = "LV_"+mat3dn_cons
	wave linecutVw=$linecutV
	string rawH = "Raw_"+linecutH
	wave rawHw=$rawH
	string rawV = "Raw_"+linecutV
	wave rawVw=$rawV

	if (normornot_3dplot == 1)
		Normalinecut($linecutH)
		Normalinecut($linecutV)
	endif
	if (normornot_3dplot == 2)
		if (waveexists(rawHw) == 1)
		linecutHw = rawHw
		endif
		if (waveexists(rawVw) == 1)
		linecutVw = rawVw
		endif
	endif

	variable/G FTy_3dplot
	variable/G Ftysigma_3dplot
	variable/G Ftysigma2_3dplot

	//string linecutH = "LH_"+mat3dn_cons
	//string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"

	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
		color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif

	//Execute toexecute
End

////////////////////////////////////////////////////////////////////////////////////////////////////////////
//##05
//** Control Function:Change Smooth
//**
Function SetVarProc_smornot_3dplot(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_smornot_3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot


	anglelinecutH(mat3dn_cons,angle_3dplot,zn_cons,addY_3dplot,normornot_3dplot,smornot_3dplot)
	anglelinecutV(mat3dn_cons,angle_3dplot,zn_cons,addX_3dplot,normornot_3dplot,smornot_3dplot)

	variable/G FTy_3dplot
	variable/G Ftysigma_3dplot
	variable/G Ftysigma2_3dplot

	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"

	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
		color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif

END

////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//** INTERACTING FUNCTIONAL: Update indicative lines
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
Function angleline_3dp()
	string/G mat3dn_cons
	variable/G zn_cons
	string slicename = "Zslice_"+mat3dn_cons

	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot

	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn_cons)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
        Variable xn=(zn_cons == 0),yn=1+(zn_cons != 2)

	//** The part for horizental line (blue)
		variable qqs,qqe,pps,ppe,xxs,xxe,yys,yye
		variable Nx,Ny,Nz
		Nx = dimsize($mat3dn_cons,xn)
		Ny = dimsize($mat3dn_cons,yn)
		Nz = dimsize($mat3dn_cons,zn_cons)
		pps=findstartpp(mat3dn_cons,angle_3dplot,zn_cons,addY_3dplot)
		ppe=findendpp(mat3dn_cons,angle_3dplot,zn_cons,addY_3dplot)
		xxs = dimoffset($mat3dn_cons,xn)+pps*dimdelta($mat3dn_cons,xn)
		xxe = dimoffset($mat3dn_cons,xn)+ppe*dimdelta($mat3dn_cons,xn)
		qqs = round(tan(angle_3dplot*pi/180)*(pps-round(Nx/2))+round(Ny/2)+addY_3dplot)
		qqe = round(tan(angle_3dplot*pi/180)*(ppe-round(Nx/2))+round(Ny/2)+addY_3dplot)
		yys = dimoffset($mat3dn_cons,yn)+qqs*dimdelta($mat3dn_cons,yn)
		yye = dimoffset($mat3dn_cons,yn)+qqe*dimdelta($mat3dn_cons,yn)

		string linetest="linetest_"+mat3dn_cons
		wave linetestw = $linetest
		//make/N=2/o linetest
		linetestw={yys,yye}
		setscale/I x, xxs,xxe,"",linetestw

	//** The part for vertical line (white)
		variable qqsv,qqev,ppsv,ppev,xxsv,xxev,yysv,yyev
		qqsv=findstartqq(mat3dn_cons,angle_3dplot,zn_cons,addX_3dplot)
		qqev=findendqq(mat3dn_cons,angle_3dplot,zn_cons,addX_3dplot)
		yysv = dimoffset($mat3dn_cons,yn)+qqsv*dimdelta($mat3dn_cons,yn)
		yyev = dimoffset($mat3dn_cons,yn)+qqev*dimdelta($mat3dn_cons,yn)
		ppsv = round(tan(-angle_3dplot*pi/180)*(qqsv-round(Ny/2))+round(Nx/2)+addX_3dplot)
		ppev = round(tan(-angle_3dplot*pi/180)*(qqev-round(Ny/2))+round(Nx/2)+addX_3dplot)
		xxsv = dimoffset($mat3dn_cons,xn)+ppsv*dimdelta($mat3dn_cons,xn)
		xxev = dimoffset($mat3dn_cons,xn)+ppev*dimdelta($mat3dn_cons,xn)

		string linetestv="linetestv_"+mat3dn_cons
		wave linetestvw = $linetestv
		//make/N=2/o linetest
		linetestvw={yysv,yyev}
		if(abs(angle_3dplot) < 0.1)
			setscale/I x, xxsv,1.0000001*xxsv,"",linetestvw
		else
			setscale/I x, xxsv,xxev,"",linetestvw
		endif
end

////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//** INTERACTING FUNCTIONAL: Normalization or not
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
Proc Normalinecutc(name)
	String name = tpw()
	RQL_Event("args","Normalinecutc","name="+RQL_S(name),1) // RQL29
	Normalinecut($name)
end
Function Normalinecut(name)
	wave name
	RQL_Event("call","Normalinecut","name="+RQL_W(name),1) // RQL29
	RQL_Input("Normalinecut",name) // RQL29
	string nname = "Raw_"+nameofwave(name)
	duplicate/o name $nname
	wave nnnamew=$nname
	variable avefactor
	variable i,j
	j=0
	do
		avefactor=0
		i=0

		do
			avefactor+=nnnamew[i][j]
			i+=1
		while(i<dimsize(name,0))
		name[][j]/=(avefactor/dimsize(nnnamew,0))
		j+=1
	while(j<dimsize(name,1))
	RQL_Output("Normalinecut",name) // RQL29
end

Function ButtonProc_Normalinecut(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Normalinecut","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "Normalinecutc2()"
End
Proc Normalinecutc2(name,sel)
	String name = tpw()
	variable sel = 1
	prompt name,"The Name of Linecut"
	Prompt sel,"Mode",popup"along X;along Y"
	RQL_Event("args","Normalinecutc2","name="+RQL_S(name) + ", " + "sel="+RQL_N(sel),1) // RQL29
	if(sel == 1)
		NormalinecutX($name)
	endif
	if(sel == 2)
		NormalinecutY($name)
	endif
end
Function NormalinecutX(name)
	wave name
	RQL_Event("call","NormalinecutX","name="+RQL_W(name),1) // RQL29
	RQL_Input("NormalinecutX",name) // RQL29
	string nname = "Raw_"+nameofwave(name)
	duplicate/o name $nname
	wave nnnamew=$nname
	variable avefactor
	variable i,j
	j=0
	do
		avefactor=0
		i=0

		do
			avefactor+=nnnamew[i][j]
			i+=1
		while(i<dimsize(name,0))
		name[][j]/=(avefactor/dimsize(nnnamew,0))
		j+=1
	while(j<dimsize(name,1))
	RQL_Output("NormalinecutX",name) // RQL29
end

Function NormalinecutY(name)
	Wave name
	RQL_Event("call","NormalinecutY","name="+RQL_W(name),1) // RQL29
	RQL_Input("NormalinecutY",name) // RQL29
	if (WaveDims(name)!=2 || !WaveType(name) || (WaveType(name) & 1))
		Print "Norm Matrix along Y requires a real matrix."
	RQL_Event("reject","NormalinecutY","Norm Matrix along Y requires a real matrix.",1) // RQL29
		return -1
	endif
	// Check all columns before replacing either the input or its backup.
	Variable i, nx=DimSize(name,0), ny=DimSize(name,1)
	Make/FREE/D/N=(nx) divisor
	Make/FREE/D/N=(ny) profile
	for (i=0; i<nx; i+=1)
		profile = name[i][p]
		WaveStats/Q/M=1 profile
		if (!V_npnts || numtype(V_avg) || V_avg==0)
			Print "No finite nonzero Y mean at x index ",i,". Matrix unchanged."
	RQL_Event("reject","NormalinecutY","No finite nonzero Y mean at x index" + ", " + "i="+RQL_N(i),1) // RQL29
			return -1
		endif
		divisor[i] = V_avg
	endfor
	String nname="Raw_"+NameOfWave(name)
	Wave/Z previous=$nname
	if (WaveExists(previous))
		String keep=UniqueName("RQSPrevRaw",1,0)
		Duplicate previous,$keep
		Print "Previous "+nname+" retained as "+keep
	endif
	Duplicate/O name,$nname
	if (WaveType(name)!=2 && WaveType(name)!=4)
		Redimension/D name
	endif
	name[][] = numtype(name[p][q])==0 ? name[p][q]/divisor[p] : NaN
	SetScale d,0,0,"",name
	RQL_Output("NormalinecutY",name) // RQL29
	return 0
end

////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//** INTERACTING FUNCTIONAL: Smooth times update
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
Function smoothtimes(name)
	wave name
	string nname = "SRaw_"+nameofwave(name)
	duplicate/o name $nname
	wave nnnamew=$nname

	variable/G smornot_3dplot
	if (smornot_3dplot ==0)
		name=nnnamew
	else
		//variable avefactor
		variable i,j
		make/n=(dimsize(nnnamew,0))/o slicetemp
		name=nnnamew
		j=0
		do
			//avefactor=0
			//i=0

			//do
			slicetemp[]=nnnamew[p][j]
			smooth smornot_3dplot,slicetemp
			//	i+=1
			//while(i<dimsize(name,0))
			name[][j]= slicetemp[p]
			j+=1
		while(j<dimsize(name,1))
	endif

	killwaves slicetemp
end

////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//** INTERACTING FUNCTIONAL: Extract rotated Horizental Linecut
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//%%%%%%%%%%%%** get rotated H-linecut, addY here is counted from center.
//%%%%%%%%%%%%** H-linecut can move in Y direction, addY is DQ(Int)
////////////////////////////////////////////////////////////////////////////////////////////////////////////

//*****************************************************
//## 01
//** Main Function
Function anglelinecutH(mat,angle,Zn,addY,normornot,smornot)
	String mat
	variable angle
	variable Zn
	variable addY
	variable normornot
	variable smornot
	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
        Variable xn=(zn == 0),yn=1+(zn != 2)
		//print num2str(xn)+" "+num2str(yn)

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)
		variable pp, qq

	//** Determine Limit for Assignment Loop
		variable qqs,qqe,pps,ppe,xxs,xxe,yys,yye  //** qq = tan(angle*pi/180)*(pp-round(Nx/2))+round(Ny/2)+addY

		//** Determine the First and Last P when extracting the rotated Linecut
			pps=findstartpp(mat,angle,Zn,addY) //** First P at certain Rotation[angle] and shift[addY]
			ppe=findendpp(mat,angle,Zn,addY)   //** Last P at certain Rotation[angle] and shift[addY]

		//** Calculate Q and X, Y
			xxs = dimoffset(matw,xn)+pps*dimdelta(matw,xn)
			xxe = dimoffset(matw,xn)+ppe*dimdelta(matw,xn)
			qqs = round(tan(angle*pi/180)*(pps-round(Nx/2))+round(Ny/2)+addY)
			qqe = round(tan(angle*pi/180)*(ppe-round(Nx/2))+round(Ny/2)+addY)
			yys = dimoffset(matw,yn)+qqs*dimdelta(matw,yn)
			yye = dimoffset(matw,yn)+qqe*dimdelta(matw,yn)

		//** Calculate Linecut Scale
			variable len = sqrt((xxe-xxs)^2+(yye-yys)^2)
			string linecutH = "LH_"+mat
			make/N=(Nz,(ppe-pps+1))/o $linecutH
			wave linecutHw = $linecutH
			setscale/p x,dimoffset(matw,zn),dimdelta(matw,zn),"",linecutHw
			setscale/i y,xxs,xxs+len,"",linecutHw

	//** Extract value from 3D matrix
		//** The value assignment loop is runing along P
		variable i
		i=0
		pp=pps
		do
			qq= round(tan(angle*pi/180)*(pp-round(Nx/2))+round(Ny/2)+addY) //[Formula of Rotated HLine]
			//linecutHw[][i] = matw[pp][qq][p]
			if(zn == 0)
				linecutHw[][i] = matw[p][pp][qq]
			endif
			if(zn == 1)
				linecutHw[][i] = matw[pp][p][qq]
			endif
			if(zn == 2)
				linecutHw[][i] = matw[pp][qq][p]
			endif
			pp+=1
			i+=1
		while(pp < ppe+1)
		//di(linecutHw)

	//** Normalization
		if (normornot == 1)
			Normalinecut(linecutHw)
		endif

	//** Smooth
		//string smnname = "SRaw_"+nameofwave(linecutHw)
		//wave smnnamew = $smnname
		//if (smornot == 0)
		//	if (waveexists(smnnamew) == 1)
		//		linecutHw = smnnamew
		//	endif
		//else
		smoothtimes(linecutHw)
		//endif
        RQV3CutCaption("Horizontal",mat,Zn)
end

//*****************************************************
//## 02
//** Determine the First P for assignment loop
Function findstartpp(mat,angle,Zn,addY)
	String mat
	variable angle
	variable Zn
	variable addY

	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
        Variable xn=(zn == 0),yn=1+(zn != 2)
		//print num2str(xn)+" "+num2str(yn)

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)

	//** Search for the Start P
		variable pp, qq,pps
		variable i
		pps=nan
		i=0 //## Search from the smallest P [i.e. 0], calculate when Q is in range, that position is pps
		do
			qq = tan(angle*pi/180)*(i-round(Nx/2))+round(Ny/2)+addY //[Formula of Rotated HLine]
			//print qq
			if(round(qq) >= 0 && round(qq) <= Ny-1 ) //** condition of Q in range
				pps = i
				break
			endif
			i+=1
		while(i < Nx)
		return pps
end

//*****************************************************
//## 03
//** Determine the Last P for assignment loop
Function findendpp(mat,angle,Zn,addY)
	String mat
	variable angle
	variable Zn
	variable addY

	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
        Variable xn=(zn == 0),yn=1+(zn != 2)
		//print num2str(xn)+" "+num2str(yn)

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)

	//** Search for the End P
		variable pp, qq,ppe
		variable i
		ppe=nan
		i=Nx-1 //## Search from the largest P, calculate when Q is in range, that position is ppe
		do
			qq = tan(angle*pi/180)*(i-round(Nx/2))+round(Ny/2)+addY //[Formula of Rotated HLine]
				//print qq
			if(round(qq) <= Ny-1 && round(qq) >= 0) //** condition of Q in range
				ppe = i
				break
			endif
			i-=1
		while(i >= 0)
		return ppe
end

//*****************************************************
//## 04
//** Find the addY Range for rotated H-Linecut
Function/Wave findrangeforangle_LH(mat,angle,Zn)
	String mat
	variable angle
	variable Zn

	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
        Variable xn=(zn == 0),yn=1+(zn != 2)

	//** Search for high limit
		variable addY, addYmax, addYmin,body
		addY =0
		do
			body = mod(Round(findendpp(mat,angle,Zn,addY)),1)
			if (body != 0)
				addYmax = addY-1
				break
			endif
			addY+=1
		while(addY < 3*dimsize($mat,yn))

	//** Search for low limit
		addY =0
		do
			body = mod(Round(findendpp(mat,angle,Zn,addY)),1)
			if (body != 0)
				addYmin = addY+1
				break
			endif
			addY-=1
		while(addY >  -3*dimsize($mat,yn))

	//** Return the limit wave
		make/N=2/o Hcut_Vrange
		//print addYmin
		//print addYmax
		Hcut_Vrange={addYmin,addYmax}
		return Hcut_Vrange
end

////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//** INTERACTING FUNCTIONAL: Extract rotated Vertical Linecut
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//%%%%%%%%%%%%** get rotated V-linecut, addX here is counted from center.
//%%%%%%%%%%%%** V-linecut can move in X direction, addX is DP(Int)
////////////////////////////////////////////////////////////////////////////////////////////////////////////

//*****************************************************
//## 01
//** Main Function
Function anglelinecutV(mat,angle,Zn,addX,normornot,smornot)
	String mat
	variable angle
	variable Zn
	variable addX
	variable normornot
	variable smornot
	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
        Variable xn=(zn == 0),yn=1+(zn != 2)
		//print num2str(xn)+" "+num2str(yn)

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)
		variable pp, qq

	//** Determine Limit for Assignment Loop
		//## Play with vertical Line
		//## Logistically, we swap P and Q
		//## that mean, set Q as independent variable
		//## and check P the dependent variable

		//** Determine the First and Last Q for value assignment loop
			variable qqs,qqe,pps,ppe,xxs,xxe,yys,yye //pp = tan(angle*pi/180)*(qq-round(Ny/2))+round(Nx/2)+addX
			qqs=findstartqq(mat,angle,Zn,addX) //First Q
			qqe=findendqq(mat,angle,Zn,addX)   //Last Q

		//** Calculate P and X, Y
			yys = dimoffset(matw,yn)+qqs*dimdelta(matw,yn)
			yye = dimoffset(matw,yn)+qqe*dimdelta(matw,yn)
			pps = tan(-angle*pi/180)*(qqs-round(Ny/2))+round(Nx/2)+addX
			ppe = tan(-angle*pi/180)*(qqe-round(Ny/2))+round(Nx/2)+addX
			xxs = dimoffset(matw,xn)+pps*dimdelta(matw,xn)
			xxe = dimoffset(matw,xn)+ppe*dimdelta(matw,xn)


		//** Calculate linecut scale
			variable len = sqrt((xxe-xxs)^2+(yye-yys)^2)
			string linecutV = "LV_"+mat
			make/N=(Nz,(qqe-qqs+1))/o $linecutV
			wave linecutVw = $linecutV
			setscale/p x,dimoffset(matw,zn),dimdelta(matw,zn),"",linecutVw
			setscale/i y,yys,yys+len,"",linecutVw

	//** Extract value from 3D matrix
		//** The value assignment loop is runing along Q
		variable i
		i=0
		qq=qqs
		do
			//qq= round(tan(-angle*pi/180)*(pp-round(Nx/2))+round(Ny/2)+addY)
			pp = round(tan(-angle*pi/180)*(qq-round(Ny/2))+round(Nx/2)+addX) //[Formula of Rotated VLine]

			//linecutHw[][i] = matw[pp][qq][p]

			if(zn == 0)
				linecutVw[][i] = matw[p][pp][qq]
			endif
			if(zn == 1)
				linecutVw[][i] = matw[pp][p][qq]
			endif
			if(zn == 2)
				linecutVw[][i] = matw[pp][qq][p]
			endif
			qq+=1
			i+=1
		while(qq < qqe+1)
		//di(linecutHw)

	//** Normalization
		if (normornot == 1)
			Normalinecut(linecutVw)
		endif
	//** Smooth
		smoothtimes(linecutVw)

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		//if (err != 0)
		//	Print "Error in Demo: " + msg
		//	Print "Continuing execution"
		//endif


end

//*****************************************************
//## 02
//** Determine the First Q for assignment loop
Function findstartqq(mat,angle,Zn,addX)
	String mat
	variable angle
	variable Zn
	variable addX

	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
        Variable xn=(zn == 0),yn=1+(zn != 2)
		//print num2str(xn)+" "+num2str(yn)

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)

	//** Search for the Start Q
		variable pp, qq,qqs
		variable i
		qqs=nan
		i=0 //## Search from the smallest Q [i.e. 0], calculate when P is in range, that position is pps
		do
			pp = tan(-angle*pi/180)*(i-round(Ny/2))+round(Nx/2)+addX //[Formula of Rotated VLine]
			if(round(pp) >= 0 && round(pp) <= Nx-1 ) //Condition for P in range
				qqs = i
				break
			endif
			i+=1
		while(i < Ny)
		return qqs
end

//*****************************************************
//## 03
//** Determine the Last Q for assignment loop
Function findendqq(mat,angle,Zn,addX)
	String mat
	variable angle
	variable Zn
	variable addX

	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
        Variable xn=(zn == 0),yn=1+(zn != 2)
		//print num2str(xn)+" "+num2str(yn)

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)

	//** Search for the End Q
		variable pp, qq,qqe
		variable i
		qqe=nan
		i=Nx-1 //## Search from the largest Q, calculate when P is in range, that position is pps
		do
			pp = tan(-angle*pi/180)*(i-round(Ny/2))+round(Nx/2)+addX //[Formula of Rotated VLine]
			//print qq
			if(round(pp) >= 0 && round(pp) <= Nx-1) //Condition for P in range
				qqe = i
				break
			endif
			i-=1
		while(i >= 0)
		return qqe
end

//*****************************************************
//## 04
//** Find the addX Range for rotated V-Linecut
Function/Wave findrangeforangle_LV(mat,angle,Zn)
	String mat
	variable angle
	variable Zn

	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
        Variable xn=(zn == 0),yn=1+(zn != 2)

	//** High Limit
		variable addX, addXmax, addXmin,body
		addX =0
		do
			body = mod(Round(findendqq(mat,angle,Zn,addX)),1)
			if (body != 0)
				addXmax = addX-1
				break
			endif
			addX+=1
		while(addX < 3*dimsize($mat,xn))

	//** Low Limit
		addX =0
		do
			body = mod(Round(findendpp(mat,angle,Zn,addX)),1)
			if (body != 0)
				addXmin = addX+1
				break
			endif
			addX-=1
		while(addX >  -3*dimsize($mat,xn))

	//** Return Limit
		make/N=2/o Vcut_Vrange
		//print addYmin
		//print addYmax
		Vcut_Vrange={addXmin,addXmax}
		return Vcut_Vrange
end


////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** Auxiliary Functions
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////

//*****************************************************
//## 01
//** Special FFT
Function f_for3d()
	string/G mat3dn_cons
	string slicename = "Zslice_"+mat3dn_cons
	Wave name = $slicename
	if (!f_for3dmulti(name))
		return 0
	endif
	String FFToutm = slicename+"_FFT_Modula"
	variable/G GBK2dornot_3dplot
	variable/G GBK2dsigma_3dplot
	if (GBK2dornot_3dplot == 1)
		FTguassianremover($FFToutm,GBK2dsigma_3dplot)
	endif
end
Function Complextorealf_for3d(name1w,select)
	wave name1w
	variable select
	string name
	string name1 = nameOfWave(name1w)

		name=name1+"_Modula"
		make/o/N=(dimsize(name1w,0),dimsize(name1w,1)) $name
		wave namew = $name
		namew=sqrt(real(name1w)^2+imag(name1w)^2)

	setscale/i x,dimoffset(name1w,0),dimoffset(name1w,0)+dimdelta(name1w,0)*(dimsize(name1w,0)-1),"",namew
	setscale/i y,dimoffset(name1w,1),dimoffset(name1w,1)+dimdelta(name1w,1)*(dimsize(name1w,1)-1),"",namew
	//dilf(namew)
end

//*****************************************************
//## 02
//** Special Color Range
Function color3s_for3d(name,tt)
	wave name
	variable tt
	Variable lc,lh
	RQS_ImageColorRange(name,tt,lc,lh)
	ModifyImage/W=$grabwinnonew(nameofwave(name)) $nameofwave(name) ctab={lc,lh,VioletOrangeYellow,0}
end

Function color3s_for3dFFT(name,tt)
	wave name
	variable tt
	Variable lc,lh
	RQS_ImageColorRange(name,tt,lc,lh)
	ModifyImage/W=$grabwinnonew(nameofwave(name)) $nameofwave(name) ctab={lc,lh,VioletOrangeYellow,1}
end

Function color3s_for3dinv(name,tt)
	wave name
	variable tt
	Variable lc,lh
	RQS_ImageColorRange(name,tt,lc,lh)
	ModifyImage/W=$grabwinnonew(nameofwave(name)) $nameofwave(name) ctab={lc,lh,VioletOrangeYellow,1}
end

//*****************************************************
//## 03
//** Special Grabwindown with open new
Function/s grabwinnonew(name)
	string name
 	string fulllist = WinList("*", ";","WIN:1")
	string nn,waveong,cmdn,out
	out = ""
	variable i
	for(i=0; i<itemsinlist(fulllist); i +=1)
        nn= stringfromlist(i, fulllist)
        cmdn="WIN:"+nn
        waveong = stringfromlist(0,WaveList("*", ";",cmdn))  //Only detect the first element.
        if (CmpStr(name,waveong) == 0)
        	out = nn
        else
        endif
    endfor
    Return out
end

//*****************************************************
//## 04
//** Average out two dimensions for a 3D Matrix
Function ButtonProc_sumonedc(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_sumonedc","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "sumonedc()"
end
Proc sumonedc(orin,dest,zn)
	string orin //Input 3D matrix
	string dest = "_Itg1D"//Output name
	variable zn
	prompt orin,"3D wave",popup getall3dwave()
	Prompt dest,"Suffix of averaged 1D wave"
	Prompt zn,"Dimension Index to retain"
	RQL_Event("args","sumonedc","orin="+RQL_S(orin) + ", " + "dest="+RQL_S(dest) + ", " + "zn="+RQL_N(zn),1) // RQL29
	string dd = orin+dest
	sumoned(dd,orin,zn)
end
Function RQS_SpectrumScale(spectrum,marker)
	Wave spectrum,marker
	Variable lo,hi
	RQS_ImageColorRange(spectrum,0,lo,hi)
	SetScale/I x,lo,hi,"",marker
End

Static Function RQS_NormalizeSpectrum(spectrum)
	Wave spectrum
	WaveStats/Q/M=1 spectrum
	Variable norm = V_npnts == numpnts(spectrum) ? mean(spectrum) : V_avg
	if (V_npnts > 0 && numtype(norm) == 0 && norm != 0)
		spectrum /= norm
	endif
End
Function sumoned(dest,orin,zn)
	string dest //Output name
	string orin //Input 3D matrix
	variable zn //Index of your interesting dimension that keep in the end.

	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
		Variable xn = (zn == 0), yn = 1 + (zn != 2)

	wave orinw = $orin
	make/N=(dimsize(orinw,zn))/o $dest
	wave destw = $dest
	destw=0
	variable i,j

	variable is,ie,js,je
	variable/G FFTmarque_3dplot// 1 for whole, 2 for in marque
	if (FFTmarque_3dplot != 2)
		is = 0
		ie = dimsize(orinw,xn)
		js = 0
		je = dimsize(orinw,yn)
	endif
	if (FFTmarque_3dplot == 2)
		getmarquee/W=$winname(0,1) left, bottom
	RQL_Event("region","sumoned","left="+RQL_N(V_left) + ", " + "right="+RQL_N(V_right) + ", " + "bottom="+RQL_N(V_bottom) + ", " + "top="+RQL_N(V_top),2) // RQL29
		variable p1,p2,q1,q2
		is = round((v_left-dimoffset($tpw(),0))/dimdelta($tpw(),0))
		ie = round((v_right-dimoffset($tpw(),0))/dimdelta($tpw(),0))+1
		js = round((v_bottom-dimoffset($tpw(),1))/dimdelta($tpw(),1))
		je = round((v_top-dimoffset($tpw(),1))/dimdelta($tpw(),1))+1
			//print is, ie ,js, je
			//print tpw()
	endif

	// Keep the original sum before normalization when all planes have equal coverage.
	Make/FREE/D/N=(dimsize(orinw,zn)) pixelValue,validCount=0
	for (i=is; i<ie; i+=1)
		for (j=js; j<je; j+=1)
			if (zn == 0)
				pixelValue = orinw[p][i][j]
			elseif (zn == 1)
				pixelValue = orinw[i][p][j]
			else
				pixelValue = orinw[i][j][p]
			endif
			validCount += numtype(pixelValue[p]) == 0
			destw += numtype(pixelValue[p]) == 0 ? pixelValue[p] : 0
		endfor
	endfor
	if (WaveMin(validCount) == 0 || WaveMin(validCount) != WaveMax(validCount) || mean(destw) == 0)
		destw = validCount[p] > 0 ? destw[p]/validCount[p] : NaN
	endif
	RQS_NormalizeSpectrum(destw)
	setscale/p x,dimoffset(orinw,zn),dimdelta(orinw,zn),"",destw
	//display destw
End

//*****************************************************
//## 05
//** Function to get a stringlist containing the name of
//** all the three dimensional data.
Function/S getall3dwave()
	variable num=itemsinList(WaveList("*",";",""))
	variable i
	string namewave = ""
	i=0
	do
		if(waveDims($stringfromlist(i,WaveList("*",";",""))) == 3)
		namewave+=stringfromlist(i,WaveList("*",";",""))+";"
		endif
		i+=1
	while(i<num)
	Return namewave
end

//*****************************************************
//## 06
//** Function to get a stringlist containing the name of
//** all the 2 dimensional data.
Function/S getall2dwave()
	variable num=itemsinList(WaveList("*",";",""))
	variable i
	string namewave = ""
	i=0
	do
		if(waveDims($stringfromlist(i,WaveList("*",";",""))) == 2)
		namewave+=stringfromlist(i,WaveList("*",";",""))+";"
		endif
		i+=1
	while(i<num)
	Return namewave
end

//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
//** 3D Advanced EMDC Mode
//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////

//#1 control of Advanced mode (select modes)
Function PopMenuProc_selmode3dplot(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_selmode3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29


	variable/G sel_L_3dplot
	sel_L_3dplot = popNum
    Button Bfreehandprofile3d,win=ThreeDPlotlinecutwin,disable=(popNum==2 ? 0 : 2)

	string/G mat3dn_cons
	string slicename = "Zslice_"+mat3dn_cons

	string/G mat3dn_cons //= mat3dn
	variable/G zn_cons//the Energy in which dimension?
	//** Auto ordering layer index
		variable zn =zn_cons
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
	string ZoutI

    // Detach the old path callback before repositioning either cursor.
    SetWindow $grabwin(slicename) hook(myHook)=$""
	if (sel_L_3dplot == 1) //Two Points Mode
		//Cursor/W=$winname(0,1)/P/I/C=(1,65535,33232)/T=6 A $tpw() 0,0
		//Cursor/W=$winname(0,1)/P/I/C=(0,65535,65535)/T=6 B $tpw() round(dimsize($tpw(),0)/2),round(dimsize($tpw(),1)/2)
		//SetWindow $winname(0,1) hook(myHook)=myCursorMovedHook3Dfdn
			Cursor/W=$grabwin(slicename)/P/I/C=(1,65535,33232)/T=6 A $slicename 0,0
			Cursor/W=$grabwin(slicename)/P/I/C=(0,65535,65535)/T=6 B $slicename round(dimsize($slicename,0)/2),round(dimsize($slicename,1)/2)
			SetWindow $grabwin(slicename) hook(myHook)=myCursorMovedHook3Dfdn

		//ZoutI = "ZoutI_"+mat3dn_cons
			ZoutI = "LH_"+mat3dn_cons
			Dowindow/F $grabwin(slicename)
		make/N =(dimsize($mat3dn_cons,zn),(abs(pcsr(B)-pcsr(A))+1))/o $ZoutI
		wave ZoutIw = $ZoutI
		ZoutIw = nan
		//di(ZoutIw)
		//Modifygraph width=250, height=450
		//tilewindows/WINS=grabwin(ZoutI)/R/w=(73,0,100,50)/A=(1,1)
	endif

	if (sel_L_3dplot == 2) //Free Hand Mode
		//Cursor/W=$winname(0,1)/P/I/C=(1,65535,33232)/T=6 A $tpw() 0,0
		//SetWindow $winname(0,1) hook(myHook)=myCursorMovedHook3Dfreehand
            SetWindow $grabwin(slicename) hook(myHook)=myCursorMovedHook
            Make/O/N=0 $("Xout_"+mat3dn_cons),$("Yout_"+mat3dn_cons)
            Make/O/N=(DimSize($mat3dn_cons,zn),1) $("Zwave_"+mat3dn_cons)
            SetScale/P x,DimOffset($mat3dn_cons,zn),DimDelta($mat3dn_cons,zn),"",$("Zwave_"+mat3dn_cons)
			Cursor/W=$grabwin(slicename)/P/I/C=(1,65535,33232)/T=6 A $slicename 0,0
			SetWindow $grabwin(slicename) hook(myHook)=myCursorMovedHook3Dfreehand

		//ZoutI = "ZoutI_"+mat3dn_cons
			ZoutI = "LH_"+mat3dn_cons
			Dowindow/F $grabwin(slicename)
//		make/N =(dimsize($mat3dn_cons,zn),(abs(pcsr(B)-pcsr(A))+1))/o $ZoutI
        make/N=(dimsize($mat3dn_cons,zn),1)/o $ZoutI
		wave ZoutIw = $ZoutI
		ZoutIw = nan
		//di(ZoutIw)
		//Modifygraph width=250, height=450
		//tilewindows/WINS=grabwin(ZoutI)/R/w=(73,0,100,50)/A=(1,1)
		//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
	endif

	if (sel_L_3dplot == 3) //Circle Mode
		//Cursor/W=$winname(0,1)/P/I/C=(1,65535,33232)/T=6 A $tpw() 0,round(dimsize($tpw(),1)/2)
		//Cursor/W=$winname(0,1)/P/I/C=(0,65535,65535)/T=6 B $tpw() round(dimsize($tpw(),0)/2),round(dimsize($tpw(),1)/2)
		//SetWindow $winname(0,1) hook(myHook)=myCursorMovedHook3Dcc
			Cursor/W=$grabwin(slicename)/P/I/C=(1,65535,33232)/T=6 A $slicename 0,round(dimsize($slicename,1)/2)
			Cursor/W=$grabwin(slicename)/P/I/C=(0,65535,65535)/T=6 B $slicename round(dimsize($slicename,0)/2),round(dimsize($slicename,1)/2)
			SetWindow $grabwin(slicename) hook(myHook)=myCursorMovedHook3Dcc

		//ZoutI = "ZoutI_"+mat3dn_cons
			ZoutI = "LH_"+mat3dn_cons
			Dowindow/F $grabwin(slicename)
		make/N =(dimsize($mat3dn_cons,zn),(abs(pcsr(B)-pcsr(A))+1))/o $ZoutI
		wave ZoutIw = $ZoutI
		ZoutIw = nan
		//di(ZoutIw)
		//Modifygraph width=250, height=450
		//tilewindows/WINS=grabwin(ZoutI)/R/w=(73,0,100,50)/A=(1,1)

	endif

end

//#2 Update freehand modes
Function ButtonProc_L3dplotdo(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_L3dplotdo","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Variable/G sel_L_3dplot

	RQL_Event("state","ButtonProc_L3dplotdo","sel_L_3dplot="+RQL_N(sel_L_3dplot),1) // RQL29
    SVAR cutGrid=mat3dn_cons
    Wave/Z cutX=$("Xout_"+cutGrid),cutZ=$("Zwave_"+cutGrid)
    if (sel_L_3dplot!=2 || !WaveExists(cutX) || !WaveExists(cutZ))
        return 0
    endif
    if (numpnts(cutX)<2 || DimSize(cutZ,1)!=numpnts(cutX))
        return 0
    endif
	makefreehandwave_3dplot()
	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
end

////////////////////////////////////////////////////////////////////
//#3** (1): Two Points Method

//#3_01 Cursor Hook
Function myCursorMovedHook3Dfdn(s)
	STRUCT WMWinHookStruct &s
	Variable statusCode= 0
	strswitch( s.eventName )
		case "cursormoved":
			twopgetline3d()
			UpdateControls_3dp(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)
			break
	endswitch
	return statusCode
End

//#3_02 Hook Called: Extract Line profile from two points
//		{Note: this function will be called every time cursor moves}
FUnction twopgetline3d()
	variable dx = abs(pcsr(A) - pcsr(B))
	variable dy = abs(qcsr(A) - qcsr(B))
	if (dx > dy)
		twopgetline3dx()
	else
		twopgetline3dy()
	endif


	//** Normalization
		variable/G normornot_3dplot
		string/G mat3dn_cons
		string ZoutI = "LH_"+mat3dn_cons
		if (normornot_3dplot == 1)
			Normalinecut($ZoutI)
		endif

	variable/G FTy_3dplot
	variable/G Ftysigma_3dplot
	variable/G Ftysigma2_3dplot

	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"

	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
		color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif
end

Function twopgetline3dx()
	variable k,b
	// define the line parameters
	k = (qcsr(A)-qcsr(B))/(pcsr(A)-pcsr(B))
	b = qcsr(A) - k*pcsr(A)


	string/G mat3dn_cons //= mat3dn
	variable/G zn_cons//the Energy in which dimension?
	//** Auto ordering layer index
		variable zn = zn_cons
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

	wave tpww = $mat3dn_cons
	//string ZoutI = "ZoutI_"+mat3dn_cons
	 string ZoutI = "LH_"+mat3dn_cons

	make/N =(dimsize($mat3dn_cons,zn),(abs(pcsr(B)-pcsr(A))+1))/o $ZoutI
	wave ZoutIw = $ZoutI

	variable i , yy, signw,signwq
	signw = pcsr(A) - pcsr(B)
	signwq=qcsr(A) - qcsr(B)
	variable xx1 = dimoffset(tpww,0)+dimdelta(tpww,0)*pcsr(A)
	variable xx2 = dimoffset(tpww,0)+dimdelta(tpww,0)*pcsr(B)
	variable yy1 = dimoffset(tpww,1)+dimdelta(tpww,1)*qcsr(A)
	variable yy2 = dimoffset(tpww,1)+dimdelta(tpww,1)*qcsr(B)
	variable len = sqrt((xx1-xx2)^2+(yy1-yy2)^2)

	//Make Z wave follow the two-point line
	i = pcsr(A)
	if (signw < 0)
		do
			yy = round(k*i+b)

			if(zn_cons == 0)
				ZoutIw[][i-pcsr(A)] = tpww[p][i][yy]
			endif
			if(zn_cons == 1)
				ZoutIw[][i-pcsr(A)] = tpww[i][p][yy]
			endif
			if(zn_cons == 2)
				ZoutIw[][i-pcsr(A)] = tpww[i][yy][p]
			endif

			//ZoutIw[i-pcsr(A)] = tpww[i][yy]
			i+=1
		while(i< pcsr(B)+1)
	endif

	variable j =pcsr(A)
	if (signw > 0)
		do
			yy = round(k*i+b)

			if(zn_cons == 0)
				ZoutIw[][j-pcsr(A)] = tpww[p][i][yy]
			endif
			if(zn_cons == 1)
				ZoutIw[][j-pcsr(A)] = tpww[i][p][yy]
			endif
			if(zn_cons == 2)
				ZoutIw[][j-pcsr(A)] = tpww[i][yy][p]
			endif

			//ZoutIw[j-pcsr(A)] = tpww[i][yy]
			j+=1
			i-=1
		while(i > pcsr(B)-1)
	endif

	if (signw == 0)
		i = qcsr(A)
		if (signwq < 0)
		do
			yy = round((i-b)/k)
			//ZoutIw[i-qcsr(A)] = tpww[yy][i]
			if(zn_cons == 0)
				ZoutIw[][i-qcsr(A)] = tpww[p][yy][i]
			endif
			if(zn_cons == 1)
				ZoutIw[][i-qcsr(A)] = tpww[yy][p][i]
			endif
			if(zn_cons == 2)
				ZoutIw[][i-qcsr(A)] = tpww[yy][i][p]
			endif
			i+=1
		while(i< qcsr(B)+1)
		endif

		j =qcsr(A)
		if (signwq > 0)
		do
			yy = round((i-b)/k)

			if(zn_cons == 0)
				ZoutIw[][i-qcsr(A)] = tpww[p][yy][i]
			endif
			if(zn_cons == 1)
				ZoutIw[][i-qcsr(A)] = tpww[yy][p][i]
			endif
			if(zn_cons == 2)
				ZoutIw[][i-qcsr(A)] = tpww[yy][i][p]
			endif

			//ZoutIw[j-qcsr(A)] = tpww[yy][i]
			j+=1
			i-=1
		while(i > qcsr(B)-1)
		endif
	endif
	setscale/I y,0,len, "",ZoutIw
	setscale/p x,dimoffset($mat3dn_cons,zn),dimdelta($mat3dn_cons,zn), "",ZoutIw



	//Make the X&Y wave for indication
	string xwaveout = "Xout_"+mat3dn_cons
	string ywaveout = "Yout_"+mat3dn_cons
	make/N=2/O $ywaveout
	make/N=2/O $Xwaveout
	wave xwaveoutw = $xwaveout
	wave ywaveoutw = $ywaveout
	ywaveoutw[0]=yy1
	ywaveoutw[1]=yy2
	xwaveoutw={xx1,xx2}

	//Append indicative Ywave vs Xwave if it is not on graph
	string slicename = "Zslice_"+mat3dn_cons
	checkDisplayed ywaveoutw
	if(V_flag == 0)
		appendtograph/W=$grabwinnonew(slicename) ywaveoutw vs Xwaveoutw
		ModifyGraph/W=$grabwinnonew(slicename) lsize($ywaveout)=1,rgb($ywaveout)=(3690,43690,43690),mode($ywaveout)=4	,lstyle($ywaveout)=7, mrkThick($ywaveout)=2,useMrkStrokeRGB($ywaveout)=1,mrkStrokeRGB($ywaveout)=(1,52428,26586),msize($ywaveout)=1
	else
	endif

//	TextBox/W=$grabwinchild(ZoutI)/C/N=text0/F=0/A=LT/X=0.00/Y=0.00 "Two Points Mode"
    RQV3CutCaption("Two-point",mat3dn_cons,zn_cons)

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
end

Function twopgetline3dy()
	variable k,b
	// define the line parameters
	k = (pcsr(A)-pcsr(B))/(qcsr(A)-qcsr(B))
	b = pcsr(A) - k*qcsr(A)


	string/G mat3dn_cons //= mat3dn
	variable/G zn_cons//the Energy in which dimension?
	//** Auto ordering layer index
		variable zn = zn_cons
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

	wave tpww = $mat3dn_cons
	//string ZoutI = "ZoutI_"+mat3dn_cons
	string ZoutI = "LH_"+mat3dn_cons
	make/N =(dimsize($mat3dn_cons,zn),(abs(qcsr(B)-qcsr(A))+1))/o $ZoutI
	wave ZoutIw = $ZoutI

	variable i , yy, signw,signwq
	signw = qcsr(A) - qcsr(B)
	signwq=pcsr(A) - pcsr(B)
	variable xx1 = dimoffset(tpww,1)+dimdelta(tpww,1)*qcsr(A)
	variable xx2 = dimoffset(tpww,1)+dimdelta(tpww,1)*qcsr(B)
	variable yy1 = dimoffset(tpww,0)+dimdelta(tpww,0)*pcsr(A)
	variable yy2 = dimoffset(tpww,0)+dimdelta(tpww,0)*pcsr(B)
	variable len = sqrt((xx1-xx2)^2+(yy1-yy2)^2)

	//Make Z wave follow the two-point line
	i = qcsr(A)
	if (signw < 0)
		do
			yy = round(k*i+b)

			if(zn_cons == 0)
				ZoutIw[][i-qcsr(A)] = tpww[p][yy][i]
			endif
			if(zn_cons == 1)
				ZoutIw[][i-qcsr(A)] = tpww[yy][p][i]
			endif
			if(zn_cons == 2)
				ZoutIw[][i-qcsr(A)] = tpww[yy][i][p]
			endif

			//ZoutIw[i-pcsr(A)] = tpww[i][yy]
			i+=1
		while(i< qcsr(B)+1)
	endif

	variable j =qcsr(A)
	if (signw > 0)
		do
			yy = round(k*i+b)

			if(zn_cons == 0)
				ZoutIw[][j-qcsr(A)] = tpww[p][yy][i]
			endif
			if(zn_cons == 1)
				ZoutIw[][j-qcsr(A)] = tpww[yy][p][i]
			endif
			if(zn_cons == 2)
				ZoutIw[][j-qcsr(A)] = tpww[yy][i][p]
			endif

			//ZoutIw[j-pcsr(A)] = tpww[i][yy]
			j+=1
			i-=1
		while(i > qcsr(B)-1)
	endif

	if (signw == 0)
		i = pcsr(A)
		if (signwq < 0)
		do
			yy = round((i-b)/k)
			//ZoutIw[i-pcsr(A)] = tpww[i][yy]
			if(zn_cons == 0)
				ZoutIw[][i-pcsr(A)] = tpww[p][i][yy]
			endif
			if(zn_cons == 1)
				ZoutIw[][i-pcsr(A)] = tpww[i][p][yy]
			endif
			if(zn_cons == 2)
				ZoutIw[][i-pcsr(A)] = tpww[i][yy][p]
			endif
			i+=1
		while(i< pcsr(B)+1)
		endif

		j =pcsr(A)
		if (signwq > 0)
		do
			yy = round((i-b)/k)

			if(zn_cons == 0)
				ZoutIw[][i-pcsr(A)] = tpww[p][i][yy]
			endif
			if(zn_cons == 1)
				ZoutIw[][i-pcsr(A)] = tpww[i][p][yy]
			endif
			if(zn_cons == 2)
				ZoutIw[][i-pcsr(A)] = tpww[i][yy][p]
			endif

			//ZoutIw[j-qcsr(A)] = tpww[yy][i]
			j+=1
			i-=1
		while(i > pcsr(B)-1)
		endif
	endif
	setscale/I y,0,len, "",ZoutIw
	setscale/p x,dimoffset($mat3dn_cons,zn),dimdelta($mat3dn_cons,zn), "",ZoutIw



	//Make the X&Y wave for indication
	string xwaveout = "Xout_"+mat3dn_cons
	string ywaveout = "Yout_"+mat3dn_cons
	make/N=2/O $ywaveout
	make/N=2/O $Xwaveout
	wave xwaveoutw = $xwaveout
	wave ywaveoutw = $ywaveout
	ywaveoutw[0]=xx1
	ywaveoutw[1]=xx2
	xwaveoutw={yy1,yy2}

	//Append indicative Ywave vs Xwave if it is not on graph
	string slicename = "Zslice_"+mat3dn_cons
	checkDisplayed ywaveoutw
	if(V_flag == 0)
		appendtograph/W=$grabwinnonew(slicename) ywaveoutw vs Xwaveoutw
		ModifyGraph/W=$grabwinnonew(slicename) lsize($ywaveout)=1,rgb($ywaveout)=(3690,43690,43690),mode($ywaveout)=4	,lstyle($ywaveout)=7, mrkThick($ywaveout)=2,useMrkStrokeRGB($ywaveout)=1,mrkStrokeRGB($ywaveout)=(1,52428,26586),msize($ywaveout)=1
	else
	endif

//	TextBox/W=$grabwinchild(ZoutI)/C/N=text0/F=0/A=LT/X=0.00/Y=0.00 "Two Points Mode"
    RQV3CutCaption("Two-point",mat3dn_cons,zn_cons)

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
end
////////////////////////////////////////////////////////////////////
//#3** (2): Free hand Mode

//#3_03 Cursor Hook
Function myCursorMovedHook3Dfreehand(s)
	STRUCT WMWinHookStruct &s
	Variable statusCode= 0
	strswitch( s.eventName )
		case "cursormoved":
			// see "Members of WMWinHookStruct Used with cursormoved Code"
			//UpdateControls_2df(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)
			UpdateControls_3df(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)
			UpdateControls_3dp(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)

			break
	endswitch
	return statusCode
End

//#3_04 Extract line profile by free hand draw
//		{Note: this function will be called every time cursor moves}
Function UpdateControls_3df(traceName, cursorName, pointNumber, yPointNumber)
	String traceName, cursorName
	Variable pointNumber,yPointNumber


	string/G mat3dn_cons //= mat3dn
	variable/G zn_cons//the Energy in which dimension?

	//** Auto ordering layer index
		variable zn = zn_cons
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

	wave tpww = $mat3dn_cons
	//pointNumber = pcsr(A)
	//ypointNumber = qcsr(A)

	//**Initialize indicative X&Y wave and [temporary profile Z wave]
	string xwaveout = "Xout_"+mat3dn_cons
	string ywaveout = "Yout_"+mat3dn_cons
	string zwave = "Zwave_"+mat3dn_cons
	if (waveexists($xwaveout) == 1)
	else
		make/n=(0)/o $xwaveout
		wave xwaveoutw = $xwaveout
	endif
	if (waveexists($ywaveout) == 1)
	else
		make/n=(0)/o $ywaveout
		wave ywaveoutw = $ywaveout
	endif
	if (waveexists($zwave) == 1)
	else
		make/n=(dimsize($mat3dn_cons,zn),1)/o $zwave
		wave zwavew = $zwave
		setscale/p x,dimoffset($mat3dn_cons,zn),dimdelta($mat3dn_cons,zn),"",zwavew
	endif

	wave zwavew = $zwave
	wave xwaveoutw = $xwaveout
	wave ywaveoutw = $ywaveout

    Variable lastPt=numpnts(xwaveoutw)-1
    if (lastPt>=0)
        if (abs((xwaveoutw[lastPt]-DimOffset(tpww,xn))/DimDelta(tpww,xn)-pointNumber)<0.25 && abs((ywaveoutw[lastPt]-DimOffset(tpww,yn))/DimDelta(tpww,yn)-yPointNumber)<0.25)
            return 0
        endif
    endif
	InsertPoints dimsize(xwaveoutw,0),1, xwaveoutw
//	xwaveoutw[dimsize(xwaveoutw,0)-1]= dimoffset(tpww,0)+dimdelta(tpww,0)*pointNumber
	xwaveoutw[dimsize(xwaveoutw,0)-1]= dimoffset(tpww,xn)+dimdelta(tpww,xn)*pointNumber

	InsertPoints dimsize(ywaveoutw,0),1, ywaveoutw
//	ywaveoutw[dimsize(ywaveoutw,0)-1]= dimoffset(tpww,1)+dimdelta(tpww,1)*ypointNumber
	ywaveoutw[dimsize(ywaveoutw,0)-1]= dimoffset(tpww,yn)+dimdelta(tpww,yn)*ypointNumber

	if(dimsize(xwaveoutw,0) == 1)
	else
		InsertPoints/M=1 dimsize(zwavew,1),1, zwavew
	endif

	//make/N=(dimsize($mat3dn_cons,zn))/O test

	if(zn_cons == 0)
		zwavew[][dimsize(zwavew,1)-1]= tpww[p][pointNumber][ypointNumber]
	endif
	if(zn_cons == 1)
		zwavew[][dimsize(zwavew,1)-1]= tpww[pointNumber][p][ypointNumber]
	endif
	if(zn_cons == 2)
		zwavew[][dimsize(zwavew,1)-1]= tpww[pointNumber][ypointNumber][p]

		//test = tpww[pointNumber][ypointNumber][p]
		//zwavew[][dimsize(zwavew,0)-1]=test[p]
	endif
	//zwavew[dimsize(zwavew,0)-1]= tpww[pointNumber][ypointNumber]


	//**Checking auxiliary indicative wave defined in the "Go function" below
	string xwaveout2 = "Xout2_"+mat3dn_cons
	string ywaveout2 = "Yout2_"+mat3dn_cons
	checkDisplayed $ywaveout2
	if(V_flag == 0)
	else
		RemoveFromGraph $ywaveout2
	endif
		//## {Note} X&Ywave2 are introduced for defining the start curor hood of a new free hand draw
		//## {Note} See details in the Go function.

	//**Append Indicative X&Y wave if it is not on the graph
	string slicename = "Zslice_"+mat3dn_cons
	checkDisplayed ywaveoutw
	if(V_flag == 0)
		appendtograph/W=$grabwinnonew(slicename) ywaveoutw vs Xwaveoutw
		ModifyGraph/W=$grabwinnonew(slicename) lsize($ywaveout)=1,rgb($ywaveout)=(3690,43690,43690),mode($ywaveout)=4	,lstyle($ywaveout)=7, mrkThick($ywaveout)=2,useMrkStrokeRGB($ywaveout)=1,mrkStrokeRGB($ywaveout)=(1,52428,26586),msize($ywaveout)=1
	else
	endif



	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
End

//#3_05 GO Function
//		{Note: this function Define the end of the free hand draw and set the next cursor hook call belong to new lineprofile}
Function makefreehandwave_3dplot()
	string/G mat3dn_cons //= mat3dn
	variable/G zn_cons//the Energy in which dimension?

	//** Auto ordering layer index
		variable zn = zn_cons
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

	wave tpww = $mat3dn_cons

	//** Create scattered Z wave from temporary Z wave]
	string zwave = "Zwave_"+mat3dn_cons
	wave zwavew = $zwave
	string zwaveout = "Zout_"+mat3dn_cons
	string xwaveout = "Xout_"+mat3dn_cons
	string ywaveout = "Yout_"+mat3dn_cons
	wave xwaveoutw = $xwaveout
	wave ywaveoutw = $ywaveout
	duplicate/O zwavew $zwaveout
	wave zwaveoutw = $zwaveout
	killwaves zwavew

	//** Calculate the trajectory distance of the free-hand-draw trace
	string trajdis = "trajdis_"+mat3dn_cons
	make/N=(dimsize($zwaveout,1))/o $trajdis
	wave trajdisw = $trajdis
	trajdisw[0] = 0

	//**calculate trajectory distance
		variable i,delta
		i = 1
		do
			delta = sqrt((xwaveoutw[i]-xwaveoutw[i-1])^2+(ywaveoutw[i]-ywaveoutw[i-1])^2)
			trajdisw[i] = delta+trajdisw[i-1]
			i+=1
		while (i< dimsize($zwaveout,1))


	//**From scattered Z wave and trajectory wave to make waveform Z wave
		//Interpolate2/T=1/N=(2*dimsize(Xwaveoutw,0))/E=2/Y=$ZoutI trajdisw, zwaveoutw
		//string ZoutI = "ZoutI_"+mat3dn_cons
			string ZoutI = "LH_"+mat3dn_cons
		func_NaN0(zwaveoutw)
		rescalemapasa1dcurveF(zwaveout,trajdis,5*dimsize(zwaveoutw,1))
		linkEDCs_nodis(zwaveout,trajdis,5*dimsize(zwaveoutw,1))
		killEDCs(zwaveout)
		string mapcorrect = "mapcorrect"
		wave mapcorrectw = $mapcorrect
		func_zeroNaN(mapcorrectw)
		duplicate/o mapcorrectw $ZoutI
		wave ZoutIw = $ZoutI
		killwaves mapcorrectw, zwaveoutw

			//duplicate/o zwaveoutw $ZoutI
			//killwaves zwaveoutw

	//**Create auxiliary indicative X&Ywave2
	string xwaveout2 = "Xout2_"+mat3dn_cons
	string ywaveout2 = "Yout2_"+mat3dn_cons
	duplicate/o xwaveoutw $xwaveout2
	duplicate/o ywaveoutw $ywaveout2
	wave xwaveout2w = $xwaveout2
	wave ywaveout2w = $ywaveout2
		//** {Note} In order to define new start of the indicative X&Ywave for a free hand drawing, it is important to
		//** {Note} set X&Y wave dimsize to be zero at this Go function, so that it cause a problem that after click the
		//** {Note} "Go" button, the current free hand draw is generated but the indicative lines disappear. In order to
		//** {Note} solve this problem, we introduced this auxiliary X&Ywave2 that before set the dimsize of XYwave to zero
		//** {Note} we transfer the information to the auxiliarys, remove the X&Ywave and append the X&Ywave2 with same format
		//** {Note} These auxiliarys will be remove and X&Ywave will be appended again when Cursor Hook runs in the next free hand draw.

	//**Remove indicative X&Ywave preparing for redefine the new start.
	string slicename = "Zslice_"+mat3dn_cons

	RemoveFromGraph/W=$grabwinnonew(slicename) $ywaveout

	//**Append auxiliary indicative X&Ywave2
	checkDisplayed ywaveout2w
	if(V_flag == 0)
		appendtograph/W=$grabwinnonew(slicename) ywaveout2w vs Xwaveout2w
		ModifyGraph/W=$grabwinnonew(slicename) lsize($ywaveout2)=1,rgb($ywaveout2)=(3690,43690,43690),mode($ywaveout2)=4,lstyle($ywaveout2)=7, mrkThick($ywaveout2)=2,useMrkStrokeRGB($ywaveout2)=1,mrkStrokeRGB($ywaveout2)=(1,52428,26586),msize($ywaveout2)=1
	else
	endif

	//**Reinitial the X&Ywave for the next free hand drawing
	deletePoints 0,dimsize($xwaveout,0), xwaveoutw
	deletePoints 0,dimsize($ywaveout,0), ywaveoutw
//	TextBox/W=$grabwinchild(ZoutI)/C/N=text0/F=0/A=LT/X=0.00/Y=0.00 "Free Hand Mode"
    RQV3CutCaption("FreeHand",mat3dn_cons,zn_cons)

	//** Normalization
		variable/G normornot_3dplot
		//string/G mat3dn_cons
		//string ZoutI = "LH_"+mat3dn_cons
		if (normornot_3dplot == 1)
			Normalinecut($ZoutI)
		endif

	variable/G FTy_3dplot
	variable/G Ftysigma_3dplot
	variable/G Ftysigma2_3dplot

	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"

	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
		color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif
end

//#3_05_02 GO Function Called Interpolation fucntion
Function linkEDCs_nodis(namemap,namecurve,factor)
	string namemap
	String namecurve
	variable factor

	wave namemapw = $namemap
	wave namecurvew = $namecurve
	wavestats/Q namecurvew

	variable i,j

	//make/o/n=(dimsize(namemapw,0),factor*dimsize(namemapw,1)) mapcorrect
	make/o/n=(dimsize(namemapw,0),factor) mapcorrect
	setscale/p x, dimoffset(namemapw,0),dimdelta(namemapw,0),"",mapcorrect
	setscale/I y, V_min,V_max,"",mapcorrect

	String name

	i=0
	do
		name="EDCmapsts"+num2str(i)+"_L"
		wave namew = $name

		j=0
		do
			mapcorrect[i][j]=namew[j]
			j+=1
		while(j < dimsize(namew,0))
		i+=1

	while(i<dimsize(namemapw,0))
	//display;appendimage mapcorrect
	//ModifyImage mapcorrect ctab= {*,*,VioletOrangeYellow,0}
end

////////////////////////////////////////////////////////////////////
//#3** (3): Circular Mode

//#3_06 Cursor Hook
Function myCursorMovedHook3Dcc(s)
	STRUCT WMWinHookStruct &s
	Variable statusCode= 0
	strswitch( s.eventName )
		case "cursormoved":
			Lineprofilefromcircle3d()
			UpdateControls_3dp(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)
			break
	endswitch
	return statusCode
End

//#3_07 Extract line profile by Circular Mode
//		{Note: this function will be called every time cursor moves}
Function Lineprofilefromcircle3d()

	string/G mat3dn_cons //= mat3dn
	variable/G zn_cons//the Energy in which dimension?

	//** Auto ordering layer index
		variable zn = zn_cons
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

	//**Define the Origin
	variable Ox = pcsr(B)
	variable Oy = qcsr(B)

	//**Define the radium
	variable ax = pcsr(A)
	variable ay = qcsr(A)
	variable rr = round(sqrt((ox-ax)^2+(oy-ay)^2))

	//**Define the circular trace
	variable xx, yy
		//(xx-ox)^2+(yy-oy)^2 = rr^2
		//yy = +-sqrt(rr^2 - (xx-ox)^2)+oy

	//**Define the  leftP (polar pi) and rightP (Polar 0)
	variable leftP,rightP
	leftP = round(ox - rr)
	rightP = round(ox +rr)

	//**Create Z wave
	//string ZoutI = "ZoutI_"+mat3dn_cons
		string ZoutI = "LH_"+mat3dn_cons

	variable num = abs(rightP-leftP)+1+(abs(rightP-leftP)+1-1)
	make/N=(dimsize($mat3dn_cons,zn),num)/o $ZoutI
	wave ZoutIw =$ZoutI
	setscale/I y 0,2*pi,"",ZoutIw
	setscale/p x,dimoffset($mat3dn_cons,zn),dimdelta($mat3dn_cons,zn),"",ZoutIw
	ZoutIw=nan

	//**Create Indicative X&Y wave
	string xwaveout = "Xout_"+mat3dn_cons
	string ywaveout = "Yout_"+mat3dn_cons
	make/N=(num)/O $ywaveout
	make/N=(num)/O $Xwaveout
	wave xwaveoutw = $xwaveout
	wave ywaveoutw = $ywaveout

	//**Build Z wave and X&Ywave [Upper half circle (counter-clockwise)]
	string slicename = "Zslice_"+mat3dn_cons

	wave tpww = $mat3dn_cons
	variable i, qq,j
	i=rightp
	j=0
	do
		xx = i
		yy = sqrt(rr^2 - (xx-ox)^2)+oy
		qq = round(yy)
		if (qq >=0 && qq <dimsize($slicename,1))
			if(i>=0 && i <dimsize($slicename,0))
				//ZoutIw[j] = tpww[i][qq]
				if(zn_cons == 0)
					ZoutIw[][j] = tpww[p][i][qq]
				endif
				if(zn_cons == 1)
					ZoutIw[][j] = tpww[i][p][qq]
				endif
				if(zn_cons == 2)
					ZoutIw[][j] = tpww[i][qq][p]
				endif

			else
			endif
		else

			//if(j == rightp)
			//elseif (j == leftp)
			//else
			//	ZoutIw[][j] = nan
			//endif

		endif
		xwaveoutw[j] = dimoffset($slicename,0)+xx*dimdelta($slicename,0)
		ywaveoutw[j] = dimoffset($slicename,1)+qq*dimdelta($slicename,1)
		j+=1
		i-=1
	while (i > leftp-1)

	//**[Continuing] Build Z wave and X&Ywave [Lower half circle (counter-clockwise)]

	j=0
	i=leftp+1
	do
		xx = i
		yy = -sqrt(rr^2 - (xx-ox)^2)+oy
		qq = round(yy)
		if (qq >=0 && qq <dimsize($slicename,1))
			if(i>=0 && i <dimsize($slicename,0))
				//ZoutIw[abs(rightP-leftP)+1+j] = tpww[i][qq]
				if(zn_cons == 0)
					ZoutIw[][abs(rightP-leftP)+1+j] = tpww[p][i][qq]
				endif
				if(zn_cons == 1)
					ZoutIw[][abs(rightP-leftP)+1+j] = tpww[i][p][qq]
				endif
				if(zn_cons == 2)
					ZoutIw[][abs(rightP-leftP)+1+j] = tpww[i][qq][p]
				endif

				else
			endif
		else

			//if(j == rightp)
			//elseif (j == leftp)
			//else
			//	ZoutIw[][abs(rightP-leftP)+1+j] = nan
			//endif

		endif
		xwaveoutw[abs(rightP-leftP)+1+j] = dimoffset($slicename,0)+xx*dimdelta($slicename,0)
		ywaveoutw[abs(rightP-leftP)+1+j] = dimoffset($slicename,1)+qq*dimdelta($slicename,1)
		j+=1
		i+=1
	while (i < rightp+1)
//	ZoutIw[][dimsize(ZoutIw,0)-1] = ZoutIw[p][0]
    // Close the path at its last spatial sample, independent of the bias count.
    ZoutIw[][DimSize(ZoutIw,1)-1] = ZoutIw[p][0]

	//**Append Indicative X&Ywaves
	checkDisplayed ywaveoutw
	if(V_flag == 0)
		appendtograph/W=$grabwin(slicename) ywaveoutw vs Xwaveoutw
		ModifyGraph/W=$grabwin(slicename) lsize($ywaveout)=1,rgb($ywaveout)=(3690,43690,43690),mode($ywaveout)=4	,lstyle($ywaveout)=7, mrkThick($ywaveout)=2,useMrkStrokeRGB($ywaveout)=1,mrkStrokeRGB($ywaveout)=(1,52428,26586),msize($ywaveout)=1
	else
	endif
//	TextBox/W=$grabwinchild(ZoutI)/C/N=text0/F=0/A=LT/X=0.00/Y=0.00 "Circular Mode"
    RQV3CutCaption("Circular",mat3dn_cons,zn_cons)


	//** Normalization
		variable/G normornot_3dplot
		//string/G mat3dn_cons
		//string ZoutI = "LH_"+mat3dn_cons
		if (normornot_3dplot == 1)
			Normalinecut($ZoutI)
		endif

	variable/G FTy_3dplot
	variable/G Ftysigma_3dplot
	variable/G Ftysigma2_3dplot

	string linecutH = "LH_"+mat3dn_cons
	string linecutV = "LV_"+mat3dn_cons
	string FTy_linecutH = linecutH+ "_FTyM"
	string FTy_linecutV = linecutV+ "_FTyM"

	if (FTy_3dplot == 1)
		FFTL2_3dplot($linecutH)
		color3s_subfor3dFFT($FTy_linecutH,Ftysigma_3dplot)
		FFTL2_3dplot($linecutV)
		color3s_subfor3dFFT($FTy_linecutV,Ftysigma2_3dplot)
	endif

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
end

////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Multimap Function }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//#1 Control Function
Function ButtonProc_Cons3dplotmulti(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Cons3dplotmulti","ctrlName="+RQL_S(ctrlName),1) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G z_cons

	RQL_Event("state","ButtonProc_Cons3dplotmulti","mat3dn_cons="+RQL_S(mat3dn_cons) + ", " + "zn_cons="+RQL_N(zn_cons) + ", " + "z_cons="+RQL_N(z_cons),1) // RQL29
	variable Z_constp=(z_cons-dimoffset($mat3dn_cons,zn_cons))/dimdelta($mat3dn_cons,zn_cons)

	//variable/G multimap_3dplot
	//** Auto ordering layer index
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn_cons)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum

	string barename = KP_GridStemFromG(mat3dn_cons)
	String bare3d

	//** g(r,V)
		bare3d = mat3dn_cons
		string sliceg = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceg
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceg
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceg
		wave slicegw = $sliceg
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			slicegw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			slicegw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			slicegw[][]=bare3dw[p][q][Z_constp]
		endif
		f_for3dmulti($sliceg)
		String FFTg = sliceg+"_FFT"+"_Modula"

	//** T(r,V)
		string sliceT = barename+"_T"
		levelimage2($sliceT,10)
		f_for3dmulti($sliceT)
		String FFTT = sliceT+"_FFT"+"_Modula"

	//** I(r,V)
		bare3d = barename+"_I"
		string sliceI = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceI
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceI
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceI
		wave sliceIw = $sliceI
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceIw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceIw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceIw[][]=bare3dw[p][q][Z_constp]
		endif
		f_for3dmulti($sliceI)
		String FFTI = sliceI+"_FFT"+"_Modula"

	//** Z(r,V)
		bare3d = mat3dn_cons+"_Z_map"
		string sliceZ = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceZ
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceZ
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceZ
		wave sliceZw = $sliceZ
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceZw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceZw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceZw[][]=bare3dw[p][q][Z_constp]
		endif
		f_for3dmulti($sliceZ)
		String FFTZ = sliceZ+"_FFT"+"_Modula"

	//** R(r,V)
		bare3d = mat3dn_cons+"_R_map"
		string sliceR = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceR
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceR
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceR
		wave sliceRw = $sliceR
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceRw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceRw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceRw[][]=bare3dw[p][q][Z_constp]
		endif
		f_for3dmulti($sliceR)
		String FFTR = sliceR+"_FFT"+"_Modula"


	//** Rho(r,V)
		bare3d = mat3dn_cons+"_Rho_map"
		string sliceRho = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceRho
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceRho
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceRho
		wave sliceRhow = $sliceRho
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceRhow[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceRhow[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceRhow[][]=bare3dw[p][q][Z_constp]
		endif
		f_for3dmulti($sliceRho)
		String FFTRho = sliceRho+"_FFT"+"_Modula"
		//PauseUpdate
	//if (checkmultiopen(12) == 1)
	//else
//		Display;modifygraph width=660,height=(4*660/3)

//		Display/HOST=#/W=(0,0.05,0.3,0.3);appendimage $sliceg;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($sliceg,3)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.05,0.6,0.3);appendimage $sliceT;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($sliceT,3)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.05,0.9,0.3);appendimage $sliceI;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($sliceI,3)
//		setActiveSubwindow ##;Display/HOST=#/W=(0,0.25,0.3,0.5);appendimage $FFTg;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($FFTg,30)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.25,0.6,0.5);appendimage $FFTT;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($FFTT,30)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.25,0.9,0.5);appendimage $FFTI;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($FFTI,30)

//		setActiveSubwindow ##;Display/HOST=#/W=(0,0.5,0.3,0.75);appendimage $sliceZ;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($sliceZ,3)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.5,0.6,0.75);appendimage $sliceR;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($sliceR,3)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.5,0.9,0.75);appendimage $sliceRho;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($sliceRho,3)
//		setActiveSubwindow ##;Display/HOST=#/W=(0,0.7,0.3,0.95);appendimage $FFTZ;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($FFTZ,30)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.7,0.6,0.95);appendimage $FFTR;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($FFTR,30)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.7,0.9,0.95);appendimage $FFTRho;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dm($FFTRho,30)
//		setActiveSubwindow ##
		//ResumeUpdate
//		ckfig_child(winname(0,1))
//		TextBox/C/N=text0/F=0/A=MC/X=-29.00/Y=45.00 "\\Z16 g(r,V)"
//		TextBox/C/N=text1/F=0/A=MC/X=1.00/Y=45.00 "\\Z16 T(r,V)"
//		TextBox/C/N=text2/F=0/A=MC/X=31.00/Y=45.00 "\\Z16 I(r,V)"

//		TextBox/C/N=text3/F=0/A=MC/X=-29.00/Y=0 "\\Z16 Z(r,V) = g(r,V)/g(r,-V)"
//		TextBox/C/N=text4/F=0/A=MC/X=1.00/Y=0 "\\Z16 R(r,V) = I(r,V)/I(r,-V)"
//		TextBox/C/N=text5/F=0/A=MC/X=31.00/Y=0 "\\Z16 ρ(r,V) = I(r,V)-I(r,-V) "

		//multimap_3dplot=checkmultiopen()

//		tilewindows/WINS=winname(0,1)/R/w=(30,0,60,100)/A=(1,1)
    String sliceLM="Zslice_"+mat3dn_cons+"_L_map"
    String fftLM=sliceLM+"_FFT_Modula"
    RQMultiL($mat3dn_cons,zn_cons,Z_constp,slicegw,sliceIw)
    Display/W=(90,68,1234,950) as "Multi-map   /   "+mat3dn_cons
    ModifyGraph width=1144,height=882,margin(left)=-1,margin(right)=-1,margin(top)=-1,margin(bottom)=-1
    String mmHost=WinName(0,1)
    SetScale d,0,0,WaveUnits($mat3dn_cons,-1),$sliceg
    SetScale d,0,0,WaveUnits($(barename+"_I"),-1),$sliceI
    SetScale d,0,0,WaveUnits($(mat3dn_cons+"_Rho_map"),-1),$sliceRho
    SetWindow $mmHost userdata(rqMultiSource)=GetWavesDataFolder($mat3dn_cons,2)
    SetVariable mmBias,noedit=1,limits={-inf,inf,0},win=$mmHost,pos={12,9},size={118,18},fsize=12,title="Bias",value=z_cons
    TitleBox mmBiasUnit,win=$mmHost,pos={136,9},title=WaveUnits($mat3dn_cons,zn_cons),frame=0,fsize=12
    String mmSpan=num2str(abs(DimDelta($mat3dn_cons,xn))*DimSize($mat3dn_cons,xn))+" x "+num2str(abs(DimDelta($mat3dn_cons,yn))*DimSize($mat3dn_cons,yn))
    TitleBox mmField,win=$mmHost,pos={342,9},title="Field of view    "+mmSpan+" "+WaveUnits($mat3dn_cons,xn),frame=0,fsize=12
    RQMapTile(mmHost,0,$sliceg,"Conductance    g(r, V)",0,0,4,286,211,38,58)
    color3s_for3dm($sliceg,3)
    SetActiveSubwindow ##
    RQMapTile(mmHost,1,$sliceT,"Topography    T(r)",0,2,4,286,211,38,58)
    color3s_for3dm($sliceT,3)
    SetActiveSubwindow ##
    RQMapTile(mmHost,2,$sliceI,"Current    I(r, V)",0,1,4,286,211,38,58)
    color3s_for3dm($sliceI,3)
    SetActiveSubwindow ##
    RQMapTile(mmHost,3,$FFTg,"FFT    g",1,0,4,286,211,38,58)
    color3s_for3dm($FFTg,30)
    SetActiveSubwindow ##
    RQMapTile(mmHost,4,$FFTT,"FFT    T",1,2,4,286,211,38,58)
    color3s_for3dm($FFTT,30)
    SetActiveSubwindow ##
    RQMapTile(mmHost,5,$FFTI,"FFT    I",1,1,4,286,211,38,58)
    color3s_for3dm($FFTI,30)
    SetActiveSubwindow ##
    RQMapTile(mmHost,6,$sliceZ,"Z   =   g(V) / g(-V)",2,0,4,286,211,38,58)
    color3s_for3dm($sliceZ,3)
    SetActiveSubwindow ##
    RQMapTile(mmHost,7,$sliceR,"R   =   I(V) / I(-V)",2,1,4,286,211,38,58)
    color3s_for3dm($sliceR,3)
    SetActiveSubwindow ##
    RQMapTile(mmHost,8,$sliceRho,"ρ   =   I(V) - I(-V)",2,2,4,286,211,38,58)
    color3s_for3dm($sliceRho,3)
    SetActiveSubwindow ##
    RQMapTile(mmHost,9,$FFTZ,"FFT    Z",3,0,4,286,211,38,58)
    color3s_for3dm($FFTZ,30)
    SetActiveSubwindow ##
    RQMapTile(mmHost,10,$FFTR,"FFT    R",3,1,4,286,211,38,58)
    color3s_for3dm($FFTR,30)
    SetActiveSubwindow ##
    RQMapTile(mmHost,11,$FFTRho,"FFT    ρ",3,2,4,286,211,38,58)
    color3s_for3dm($FFTRho,30)
    SetActiveSubwindow ##
    RQMapTile(mmHost,12,$sliceLM,"L   =   V g(V) / I(V)",2,3,4,286,211,38,58)
    color3s_for3dm($sliceLM,3)
    SetActiveSubwindow ##
    RQMapTile(mmHost,13,$fftLM,"FFT    L",3,3,4,286,211,38,58)
    color3s_for3dm($fftLM,30)
    SetActiveSubwindow ##
    ckfig_child(mmHost)
	//endif
end

//#2 FFT by name
Function f_for3dmulti(name)
	Wave name
	String FFTout = NameOfWave(name)+"_FFT"
	// Use the original Hanning transform and frequency scales. Never fill the displayed wave.
	WaveStats/Q/M=1 name
	Variable haveData = V_npnts > 0
	if (V_numNaNs || V_numINFs)
		Duplicate/FREE name,fftInput
		fftInput = numtype(name[p][q]) == 0 ? name[p][q] : 0
		FFT/OUT=1/WINF=Hanning/DEST=$FFTout cvtcmplx(fftInput)
		if (!haveData)
			Wave/C missingFFT = $FFTout
			missingFFT = cmplx(NaN,NaN)
		endif
	else
		FFT/OUT=1/WINF=Hanning/DEST=$FFTout cvtcmplx(name)
	endif
	Complextorealf_for3d($FFTout,1)
	return haveData
End

//#3 Grab chidwindowname of a 2D wave
Function/s grabwinchild(name)
	string name
 	string fulllist = WinList("*", ";","WIN:1")
	string nn,waveong,cmdn,out,childchild
	out = ""
	variable i,j
	for(i=0; i<itemsinlist(fulllist); i +=1)
        nn= stringfromlist(i, fulllist)
        if(itemsInList(childWindowList(nn)) == 0)
        else
        	j=0
        	do
        		childchild = stringfromlist(j,childWindowList(nn))
        		cmdn="WIN:"+nn+"#"+childchild
        		//print cmdn
        		waveong = stringfromlist(0,WaveList("*", ";",cmdn))  //Only detect the first element.
        		if (CmpStr(name,waveong) == 0)
        			out = nn+"#"+childchild
        		else
        		endif

        	j+=1
        	while(j < itemsInList(childWindowList(nn)))

        endif
    endfor
    Return out
end

//#4 Special Color Range for childwindows
Function color3s_for3dm(name,tt)
	wave name
	variable tt
	Variable lc,lh
	RQS_ImageColorRange(name,tt,lc,lh)
//	ModifyImage/W=$grabwinchild(nameofwave(name)) $nameofwave(name) ctab={lc,lh,VioletOrangeYellow,0}
    SVAR/Z mapSrcM=mat3dn_cons
    if (SVAR_Exists(mapSrcM))
        if (!cmpstr(NameOfWave(name),"Zslice_"+mapSrcM+"_FFT_Modula"))
            String hostsM=WinList("*",";","WIN:1"),hostM,subM
            Variable jM
            for (jM=0;jM<ItemsInList(hostsM);jM+=1)
                hostM=StringFromList(jM,hostsM)
                if (!cmpstr(GetUserData(hostM,"","rqMultiSource"),GetWavesDataFolder($mapSrcM,2)))
                    subM=hostM+"#G3"
                    ModifyImage/W=$subM $NameOfWave(name) ctab={lc,lh,VioletOrangeYellow,0}
                endif
            endfor
            return 0
        endif
    endif
    ModifyImage/W=$grabwinchild(NameOfWave(name)) $NameOfWave(name) ctab={lc,lh,VioletOrangeYellow,0}
end



//#5 check if there is a window with 12 subwindow
Function checkmultiopen(num)
 	variable num
 	string fulllist = WinList("*", ";","WIN:1")
	string nn
	variable i,j
	variable out
	out = 0
	for(i=0; i<itemsinlist(fulllist); i +=1)
        nn= stringfromlist(i, fulllist)
        //print itemsInList(childWindowList(nn))
//        if(itemsInList(childWindowList(nn)) == num)
        if (itemsInList(ChildWindowList(nn)) == num && strlen(GetUserData(nn,"","rqMultiSource"))>0)
            SVAR/Z mmGrid=mat3dn_cons
            if (!SVAR_Exists(mmGrid))
                continue
            endif
            Wave/Z mmCube=$mmGrid
            if (!WaveExists(mmCube))
                continue
            endif
            if (CmpStr(GetUserData(nn,"","rqMultiSource"),GetWavesDataFolder(mmCube,2))!=0)
                continue
            endif
        out +=1
        endif
    endfor
    Return out
end


////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Incoporated Gap Map }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** will only show up button when the 3D matrix put into 3D smart displayer is the g(r,V)
//** the indentification is the name with the ending character "_G", which was defined in
//** the loading procedure.
////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////
//#1 Gap Map Fitting, Control Button
Function ButtonProc_Cons3dplotgapmap(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Cons3dplotgapmap","ctrlName="+RQL_S(ctrlName),1) // RQL29
	execute "gapdisGua2_3dplotsel()"
	//string/G mat3dn_cons
	//variable/G zn_cons
	//variable/G Z_constp
	//string avec = "sgsg_"+mat3dn_cons
	//variable/G multimap_3dplot
	//** Auto ordering layer index
	//	make/o/N=3 ordernum ={0,1,2}
	//	ordernum=abs(ordernum-zn_cons)
	//	wavestats/Q ordernum
	//	ordernum={0,1,2}
	//	DeletePoints V_minloc,1, ordernum
	//	wavestats/Q ordernum
	//	variable xn = ordernum[V_minloc]
	//	variable yn = ordernum[V_maxloc]
	//	killwaves ordernum
	//Cursor/W=$grabwinchild(avec)/P/I/C=(1,65535,33232)/T=6 E $avec 0,0
	//Cursor/W=$grabwinchild(avec)/P/I/C=(1,65535,33232)/T=6 F $avec 0,0
	//Cursor/W=$grabwinchild(avec)/P/I/C=(1,65535,33232)/T=6 G $avec 0,0
	//Cursor/W=$grabwinchild(avec)/P/I/C=(1,65535,33232)/T=6 H $avec 0,0
end

//#2 Gap Map Fitting, select mode and set the indicative lines
Proc gapdisGua2_3dplotsel(sel,name,froml,tol,fromr,tor)
	variable sel = mod_gapfit_3dplot
	string name = mat3dn_cons// Input the name of 3d matrix g(r,V)
	variable froml=l1_gapfit_3dplot
	variable tol=l2_gapfit_3dplot
	variable fromr=r1_gapfit_3dplot
	variable tor=r2_gapfit_3dplot
	prompt sel,"Mode",popup "GCB(±);G(+);;G(-);L(+);L(-)"
	prompt Name,"name of the 3D matrix g(r,V)"
	prompt froml,"Start -Energy value for search"
	prompt tol,"End -Energy value for search"
	prompt fromr,"Start +Energy value for search"
	prompt tor,"End +Energy value for search"
	RQL_Event("args","gapdisGua2_3dplotsel","sel="+RQL_N(sel) + ", " + "name="+RQL_S(name) + ", " + "froml="+RQL_N(froml) + ", " + "tol="+RQL_N(tol) + ", " + "fromr="+RQL_N(fromr) + ", " + "tor="+RQL_N(tor),1) // RQL29

	mod_gapfit_3dplot = sel
	l1_gapfit_3dplot = froml
	l2_gapfit_3dplot = tol
	r1_gapfit_3dplot = fromr
	r2_gapfit_3dplot = tor

	string FITl1 FITl2 FITr1 FITr2
	FITl1="l1_"+mat3dn_cons
	FITl2="l2_"+mat3dn_cons
	FITr2="r2_"+mat3dn_cons
	FITr1="r1_"+mat3dn_cons
	make/N=(2)/o $FITl1,$FITl2,$FITr1,$FITr2
	string avec = "sgsg_"+mat3dn_cons
	wavestats/Q $avec
	setscale/I x,V_min,V_max,"",$FITl1,$FITl2,$FITr1,$FITr2
	$FITl1 = froml
	$FITl2 = tol
	$FITr1 = fromr
	$FITr2 = tor
	//setActiveSubwindow $grabwinchild(avec)
	//setActiveSubwindow ##

	checkDisplayed $FITl1
	if (V_flag == 1)
		RemoveFromGraph/W=$grabwinchild(avec) $FITl1
	endif
	checkDisplayed $FITl2
	if (V_flag == 1)
		RemoveFromGraph/W=$grabwinchild(avec) $FITl2
	endif
	checkDisplayed $FITr1
	if (V_flag == 1)
		RemoveFromGraph/W=$grabwinchild(avec) $FITr1
	endif
	checkDisplayed $FITr2
	if (V_flag == 1)
		RemoveFromGraph/W=$grabwinchild(avec) $FITr2
	endif

	if (sel == 1) //GCB(±)
		appendtograph/W=$grabwinchild(avec)/VERT $FITl1
		appendtograph/W=$grabwinchild(avec)/VERT $FITl2
		appendtograph/W=$grabwinchild(avec)/VERT $FITr1
		appendtograph/W=$grabwinchild(avec)/VERT $FITr2
		ModifyGraph/W=$grabwinchild(avec) lstyle($FITl1)=8,rgb($FITl1)=(52428,52428,52428),lstyle($FITl2)=8,rgb($FITl2)=(52428,52428,52428),lstyle($FITr1)=8,rgb($FITr1)=(52428,52428,52428),lstyle($FITr2)=8,rgb($FITr2)=(52428,52428,52428)
		gapdisGua2_3dplot(name,froml,tol,fromr,tor)
	endif

	if (sel == 2) //G(+)
		appendtograph/W=$grabwinchild(avec)/VERT $FITr1
		appendtograph/W=$grabwinchild(avec)/VERT $FITr2
		ModifyGraph/W=$grabwinchild(avec) lstyle($FITr1)=8,rgb($FITr1)=(52428,52428,52428),lstyle($FITr2)=8,rgb($FITr2)=(52428,52428,52428)
		gapdisGua1_3dplot(name,fromr,tor)
	endif

	if (sel == 3) //G(-)
		appendtograph/W=$grabwinchild(avec)/VERT $FITl1
		appendtograph/W=$grabwinchild(avec)/VERT $FITl2
		ModifyGraph/W=$grabwinchild(avec) lstyle($FITl1)=8,rgb($FITl1)=(52428,52428,52428),lstyle($FITl2)=8,rgb($FITl2)=(52428,52428,52428)
		gapdisGua1_3dplot(name,froml,tol)
	endif

	if (sel == 4)//L(+)
		appendtograph/W=$grabwinchild(avec)/VERT $FITr1
		appendtograph/W=$grabwinchild(avec)/VERT $FITr2
		ModifyGraph/W=$grabwinchild(avec) lstyle($FITr1)=8,rgb($FITr1)=(52428,52428,52428),lstyle($FITr2)=8,rgb($FITr2)=(52428,52428,52428)
		gapdisLinear_3dplot(name,fromr,tor)
	endif

	if (sel == 5)//L(-)
		appendtograph/W=$grabwinchild(avec)/VERT $FITl1
		appendtograph/W=$grabwinchild(avec)/VERT $FITl2
		ModifyGraph/W=$grabwinchild(avec) lstyle($FITl1)=8,rgb($FITl1)=(52428,52428,52428),lstyle($FITl2)=8,rgb($FITl2)=(52428,52428,52428)
		gapdisLinear_3dplot(name,froml,tol)
	endif
end

//#3_01 GCB mode, extract and average the two coherent peaks
//////////////////////////////////////////////////////////////////////////////////////////////////////////////
//##### explanations
//For Fit the superconducting gap
//algorithm:
//
//In the fine Grid, for example 100 x 100 spectra, it is not possible to run Dyne Fit for
//each spectra, which is a integral fitting and time consuming. So we develop two simple
//algorithm to extract the gap size, the first one is the "GapDis(2D)LS", which simply
//substract a linear backgroud around the target peak, and search the location of the peak.
//The second algorithm is the "GapDis(2D)G", the peak position is extracted by simple Guassian Fitting.
//********************************************************************************************************
//However,for some unconventinal superconductor, the gap spectrum may not be very well BCS-like. It leads
//to failure of the simple algorithm mentioned above. In this combined procedure, we Fit all the two peaks
//and make sure the gap size is extracted much more accurate.
//********************************************************************************************************
//1.The left and right peak are equally fitted by Guassian function, and also they are equally extracted by
//	linear background substraction. Before run the procedure, you need to determine the interested energy range
//	in advance by looking at the dI/dV spectrum. We now have Four value for the gap size of a spectrum.
//2.If the Guassian fitted results are in the range of interest, then we choose the gapsize as the average of
//	these two Guassian fititng results. If there is one fitting results scattering outside the range of interest,
//	We will choose the other one as the gap size value. If all of them are not in the range of interest, that means
// the spectrum do not have a sharp coherence peak or the gap size have huge variation that far deviates from your
//	estimation (this is the range of interest you choose at begining), in this case the fiting function can not give a
//	valid result, we then take the value form linear background substration method, and choose the gapsize as the
// average of the left and right.
//.............................................................................................................
//In the future, we can also incorporate second deriviative method for gap extraction.
//
///////////////////////////////////////////////////////

// GapMap sidecars follow the two spatial dimensions of the input.  The QC map
// records which estimate was used. It is independent of solver convergence.
Function RQS_GapCheckNames(base)
	String base
	String item
	Variable idx
	for(idx=0;idx<2;idx+=1)
		item=base+StringFromList(idx,"_Gap_QC;_Gap_fit")
		Wave/Z old=$item
		if (WaveExists(old))
			if (strsearch(note(old),"rqScope.GapMap;",0)!=0)
	RQL_Event("reject","RQS_GapCheckNames","preserve existing wave" + ", " + "item="+RQL_S(item),1) // RQL29
				Abort "GapMap: choose another input name to preserve "+item
			endif
		elseif (Exists(item)!=0)
	RQL_Event("reject","RQS_GapCheckNames","name in use" + ", " + "item="+RQL_S(item),1) // RQL29
			Abort "GapMap: name already in use: "+item
		endif
	endfor
End

Function RQS_GapStart(src,m,xn,yn,mode,lo,hi,lo2,hi2)
	Wave src,m
	Variable xn,yn,lo,hi,lo2,hi2
	String mode
	String base=NameOfWave(src), qn=base+"_Gap_QC", fn=base+"_Gap_fit"
	RQS_GapCheckNames(base)
	Variable nx=DimSize(m,0),ny=DimSize(m,1),zdim=3-xn-yn
	Make/O/N=(nx,ny) $qn=0
	Make/O/D/N=(nx,ny,13) $fn=NaN
	Wave qc=$qn, detail=$fn
	m=NaN
	SetScale/P x,DimOffset(src,xn),DimDelta(src,xn),WaveUnits(src,xn),qc,detail
	SetScale/P y,DimOffset(src,yn),DimDelta(src,yn),WaveUnits(src,yn),qc,detail
	String labels="input;G1Err;G1Quit;G1Center;G1Amp;G2Err;G2Quit;G2Center;G2Amp;L1Err;L1Quit;L2Err;L2Quit"
	Variable idx
	for(idx=0;idx<13;idx+=1)
		SetDimLabel 2,idx,$StringFromList(idx,labels),detail
	endfor
	String context
	sprintf context,"rqScope.GapMap;version=%s;source=%s;mode=%s;axis=%d;units=%s;window1=%.16g,%.16g;window2=%.16g,%.16g;",RQS_PanelBuild(),base,mode,zdim,WaveUnits(src,zdim),lo,hi,lo2,hi2
	Note/K qc,context+"QC=-3:no result,-2:no finite samples,-1:all zero,0:pending,1:both Gaussians,2:negative only,3:positive only,4:both linear,5:single Gaussian,6:single linear"
	Note/K detail,context+"input=-2:no finite samples,-1:all zero,0:finite,1:partial,2:constant nonzero;1=first or only window;2=second window;Err=V_FitError;Quit=V_FitQuitReason;NaN=unavailable"
End

// Inspect the entire trace before smoothing. A lone zero, a gap at zero
// bias, or a missing sample does not make the whole trace empty.
Function RQS_GapInput(n)
	Wave n
	WaveStats/Q n
	if (V_npnts==0)
		return -2
	endif
	if (V_numNaNs || V_numINFs)
		return 1
	endif
	if (V_min==V_max)
		return V_min==0 ? -1 : 2
	endif
	return 0
End

// Snapshot the coefficients immediately. Each CurveFit reuses W_coef.
// Layer indices 1 and 5 start the two four-field Gaussian records.
Function RQS_GapGaussian(n,lo,hi,detail,i,j,layer)
	Wave n,detail
	Variable lo,hi,i,j,layer
	Variable V_FitError=0,V_FitQuitReason=0
	if (min(lo,hi)<0 || max(lo,hi)>=numpnts(n) || abs(hi-lo)<3)
		return NaN
	endif
	WaveStats/Q/R=[lo,hi] n
	if (V_npnts<4)
		return NaN
	endif
	CurveFit/Q/W=2 gauss, n[lo,hi]/D
	detail[i][j][layer]=V_FitError
	detail[i][j][layer+1]=V_FitQuitReason
	Wave/Z coef=$"W_coef"
	if (!WaveExists(coef) || V_FitError!=0)
		return NaN
	endif
	if (numpnts(coef)<4)
		return NaN
	endif
	detail[i][j][layer+2]=coef[2]
	detail[i][j][layer+3]=coef[1]
	return coef[2]
End

// Preserve the original in-place subtraction and the precision of the trace.
// The second GCB background fit sees the residual of the first one.
Function RQS_GapLine(n,lo,hi,from,to,detail,i,j,layer)
	Wave n,detail
	Variable lo,hi,from,to,i,j,layer
	Variable V_FitError=0,V_FitQuitReason=0
	if (min(lo,hi)<0 || max(lo,hi)>=numpnts(n) || hi==lo)
		return NaN
	endif
	WaveStats/Q/R=[lo,hi] n
	if (V_npnts<2)
		return NaN
	endif
	CurveFit/Q/NTHR=0 line n[lo,hi] /D
	detail[i][j][layer]=V_FitError
	detail[i][j][layer+1]=V_FitQuitReason
	Wave/Z coef=$"W_coef"
	if (!WaveExists(coef) || V_FitError!=0)
		return NaN
	endif
	if (numpnts(coef)<2)
		return NaN
	endif
	Duplicate/FREE n,n2,n3
	n2=coef[0]+coef[1]*x
	n=n3-n2
	WaveStats/Q/R=(from,to) n
	return V_npnts>0 ? abs(V_maxloc) : NaN
End

Function RQS_GapFinish(qc)
	Wave qc
	Variable empty=0,failed=0,i,j
	for(i=0;i<DimSize(qc,0);i+=1)
		for(j=0;j<DimSize(qc,1);j+=1)
			empty+=(qc[i][j]==-1 || qc[i][j]==-2)
			failed+=(qc[i][j]==-3)
		endfor
	endfor
	Printf "GapMap: %d empty, %d without estimate. See %s and %s_Gap_fit.\r",empty,failed,NameOfWave(qc),RemoveEnding(NameOfWave(qc),"_Gap_QC")
End

// A degenerate map cannot support a histogram fit.
Function RQS_GapHistOK(m)
	Wave m
	WaveStats/Q m
	return V_npnts>=5 && V_min<V_max && !V_numNaNs && !V_numINFs
End

//#3_01_01 GCB mode <spare Button control>
Function ButtonProc_gapdisGua2_3dplot(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_gapdisGua2_3dplot","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "gapdiisGua2_3dplot()"
end

//#3_01_02 GCB mode <Procedure control layout>
proc gapdisGua2_3dplot(name,froml,tol,fromr,tor)
	string name // Input the name of 3d matrix g(r,V)
	variable froml
	variable tol
	variable fromr
	variable tor

	prompt froml,"Start -Energy value for search"
	prompt tol,"End -Energy value for search"
	prompt fromr,"Start +Energy value for search"
	prompt tor,"End +Energy value for search"
	RQL_Event("args","gapdisGua2_3dplot","name="+RQL_S(name) + ", " + "froml="+RQL_N(froml) + ", " + "tol="+RQL_N(tol) + ", " + "fromr="+RQL_N(fromr) + ", " + "tor="+RQL_N(tor),1) // RQL29
	//PauseUpdate; Silent 1

	variable/G zn_cons
	//** Auto ordering layer index
		variable zn = zn_cons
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

	string gapsize2d = name+"_Gap_map"
	variable sizex=dimsize($name,xn)
	variable sizey=dimsize($name,yn)
	//prompt sizex,"How many points Nx"
	//prompt sizey,"How many points Ny"
	RQS_GapCheckNames(name)
	make/o/N=(sizex,sizey) $gapsize2d
	setscale/p x,dimoffset($name,xn),dimdelta($name,xn),"", $gapsize2d
	setscale/p y,dimoffset($name,yn),dimdelta($name,yn),"", $gapsize2d
	gapdisGua2_3dplotf($name,froml,tol,fromr,tor)
	dilf($gapsize2d)
	modifyphasetopo()
	color3s_for3d($gapsize2d,3)
	if (RQS_GapHistOK($gapsize2d))
		execute "Conshist()"
		string wl = grabwinnonew(gapsize2d)+";"+grabwinnonew("Hist_"+gapsize2d)
		tilewindows/WINS=wl/R/w=(3,53,62.5,80)/A=(1,2)
	endif

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			Print "Error in Demo: " + msg
			Print "Continuing execution"
		endif
end

//#3_01_03 GCB mode <Main Function>
Function gapdisGua2_3dplotf(namemat3d,froml,tol,fromr,tor)
	wave namemat3d // the 3D matrix g(r,v)
	Variable froml
	Variable tol
	Variable fromr
	Variable tor
	RQL_Event("call","gapdisGua2_3dplotf","namemat3d="+RQL_W(namemat3d) + ", " + "froml="+RQL_N(froml) + ", " + "tol="+RQL_N(tol) + ", " + "fromr="+RQL_N(fromr) + ", " + "tor="+RQL_N(tor),1) // RQL29

	string/G mat3dn_cons
	string slicename = "Zslice_"+mat3dn_cons
	string sts = "sts_"+mat3dn_cons
	//print sts
	wave stsw = $sts
	variable/G zn_cons
	//** Auto ordering layer index
		variable zn = zn_cons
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

	variable sizex=dimsize(namemat3d,xn)
	variable sizey=dimsize(namemat3d,yn)

	String name
	String mat
	Variable k,i,j
	//String gapsize2ds
	//gapsize2ds="gapsize2d"
	//mat3ds="mat3d"

	String mat3ds = nameofwave(namemat3d)
	Wave mat3d=$mat3ds
	string gapsize2ds = mat3ds+"_Gap_map"
	Wave m=$gapsize2ds

	String mat3
	Variable p1,p2
	p1=Round((froml-dimoffset(mat3d,zn))/dimdelta(mat3d,zn))
	p2=Round((tol-dimoffset(mat3d,zn))/dimdelta(mat3d,zn))
	Variable q1,q2
	q1=Round((fromr-dimoffset(mat3d,zn))/dimdelta(mat3d,zn))
	q2=Round((tor-dimoffset(mat3d,zn))/dimdelta(mat3d,zn))
	RQL_Input("gapdisGua2_3dplotf",mat3d) // RQL29
	RQL_Event("axis","gapdisGua2_3dplotf","input="+RQL_W(mat3d) + ", " + "biasDim="+RQL_N(zn) + ", " + "offset="+RQL_N(DimOffset(mat3d,zn)) + ", " + "step="+RQL_N(DimDelta(mat3d,zn)) + ", " + "unit="+RQL_S(WaveUnits(mat3d,zn)) + ", " + "p1="+RQL_N(p1) + ", " + "p2="+RQL_N(p2) + ", " + "q1="+RQL_N(q1) + ", " + "q2="+RQL_N(q2) + ", " + "smooth=5",1) // RQL29
	RQS_GapStart(mat3d,m,xn,yn,"GCB",froml,tol,fromr,tor)
	Wave qc=$(mat3ds+"_Gap_QC"), detail=$(mat3ds+"_Gap_fit")
	Variable state
	DFREF homeDF=GetDataFolderDFR(), workDF=NewFreeDataFolder()
	k=1
	i=0
	do
		j=0
		do


			Cursor/W=$grabwin(slicename)/P/I/C=(1,65535,33232)/T=6 A $slicename i,j


			if(zn_cons == 0)
				stsw[] = namemat3d[p][i][j]
			endif
			if(zn_cons == 1)
				stsw[] = namemat3d[i][p][j]
			endif
			if(zn_cons == 2)
				stsw[] = namemat3d[i][j][p]
			endif

			//** Create Z-spectrum [the single STS]
			// Keep transient spectra and fit outputs out of the input folder.
			SetDataFolder workDF
			mat="sts"+num2str(k)
			mat3="fit_"+mat
			make/o/n=(dimsize(mat3d,zn)) $mat
			Wave n=$mat
			setscale/p x, dimoffset(mat3d,zn),dimdelta(mat3d,zn),"",n
				//n[]=mat3d[i][p][j]
			if(zn_cons == 0)
				n[]=mat3d[p][i][j]
			endif
			if(zn_cons == 1)
				n[]=mat3d[i][p][j]
			endif
			if(zn_cons == 2)
				n[]=mat3d[i][j][p]
			endif
			state=RQS_GapInput(n)
			detail[i][j][0]=state
			if (state<0)
				qc[i][j]=state
			else

				Smooth 5,n
				Variable leftc=-RQS_GapGaussian(n,p1,p2,detail,i,j,1)
				Variable rightc=RQS_GapGaussian(n,q1,q2,detail,i,j,5)
				Variable j1=(leftc < -froml && leftc > -tol)
				Variable j2=(rightc > fromr && rightc < tor)
				Variable ll=RQS_GapLine(n,p1,p2,froml,tol,detail,i,j,9)
				Variable rr=RQS_GapLine(n,q1,q2,fromr,tor,detail,i,j,11)
				if (j1 && j2)
					m[i][j]=(rightc+leftc)/2
					qc[i][j]=1
				elseif (j1)
					m[i][j]=leftc
					qc[i][j]=2
				elseif (j2)
					m[i][j]=rightc
					qc[i][j]=3
				else
					m[i][j]=(ll+rr)/2
					qc[i][j]=4
				endif
				if (numtype(m[i][j]))
					m[i][j]=NaN
					qc[i][j]=-3
				endif
				Wave/Z fitn=$mat3,coef=$"W_coef"
				if (WaveExists(fitn))
					KillWaves fitn
				endif
				if (WaveExists(coef))
					KillWaves coef
				endif
			endif
			KillWaves n
			SetDataFolder homeDF
			j+=1
			k+=1
		while(j<sizey)
		i+=1
	while(i<sizex)
	RQS_GapFinish(qc)
	RQL_GapSummary("gapdisGua2_3dplotf",m,qc,detail) // RQL29
end

//#3_02_01 Linear substraction mode <control layout>
proc gapdisLinear_3dplot(name,from,to)
	string name // Input the name of 3d matrix g(r,V)
	variable from
	variable to
	prompt from,"Start -Energy value for search"
	prompt to,"End -Energy value for search"
	RQL_Event("args","gapdisLinear_3dplot","name="+RQL_S(name) + ", " + "from="+RQL_N(from) + ", " + "to="+RQL_N(to),1) // RQL29

	//PauseUpdate; Silent 1

	variable/G zn_cons
	//** Auto ordering layer index
		variable zn = zn_cons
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

	string gapsize2d = name+"_Gap_map"
	variable sizex=dimsize($name,xn)
	variable sizey=dimsize($name,yn)
	//prompt sizex,"How many points Nx"
	//prompt sizey,"How many points Ny"
	RQS_GapCheckNames(name)
	make/o/N=(sizex,sizey) $gapsize2d
	setscale/p x,dimoffset($name,xn),dimdelta($name,xn),"", $gapsize2d
	setscale/p y,dimoffset($name,yn),dimdelta($name,yn),"", $gapsize2d


	gapdisLinear_3dplotf($name,from,to)
	dilf($gapsize2d)
	modifyphasetopo()
	color3s_for3d($gapsize2d,3)
	if (RQS_GapHistOK($gapsize2d))
		execute "Conshist()"
		string wl = grabwinnonew(gapsize2d)+";"+grabwinnonew("Hist_"+gapsize2d)
		tilewindows/WINS=wl/R/w=(3,53,62.5,80)/A=(1,2)
	endif

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			Print "Error in Demo: " + msg
			Print "Continuing execution"
		endif
end

//#3_02_02 Linear substraction mode <Main Function>
Function gapdisLinear_3dplotf(namemat3d,from,to)
	wave namemat3d // the 3D matrix g(r,v)
	Variable from
	Variable to
	RQL_Event("call","gapdisLinear_3dplotf","namemat3d="+RQL_W(namemat3d) + ", " + "from="+RQL_N(from) + ", " + "to="+RQL_N(to),1) // RQL29

	//string/G mat3dn_cons
	variable/G zn_cons
	//** Auto ordering layer index
		variable zn = zn_cons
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

	variable sizex=dimsize(namemat3d,xn)
	variable sizey=dimsize(namemat3d,yn)

	//String name
	String mat
	Variable k,i,j

	String mat3ds = nameofwave(namemat3d)
	Wave mat3d=$mat3ds
	string gapsize2ds = mat3ds+"_Gap_map"
	Wave m=$gapsize2ds

	String mat3
	Variable p1,p2
	p1=Round((from-dimoffset(mat3d,zn))/dimdelta(mat3d,zn))
	p2=Round((to-dimoffset(mat3d,zn))/dimdelta(mat3d,zn))
	RQL_Input("gapdisLinear_3dplotf",mat3d) // RQL29
	RQL_Event("axis","gapdisLinear_3dplotf","input="+RQL_W(mat3d) + ", " + "biasDim="+RQL_N(zn) + ", " + "offset="+RQL_N(DimOffset(mat3d,zn)) + ", " + "step="+RQL_N(DimDelta(mat3d,zn)) + ", " + "unit="+RQL_S(WaveUnits(mat3d,zn)) + ", " + "p1="+RQL_N(p1) + ", " + "p2="+RQL_N(p2),1) // RQL29

	RQS_GapStart(mat3d,m,xn,yn,"L",from,to,NaN,NaN)
	Wave qc=$(mat3ds+"_Gap_QC"), detail=$(mat3ds+"_Gap_fit")
	Variable state
	DFREF homeDF=GetDataFolderDFR(), workDF=NewFreeDataFolder()
	k=1
	i=0
	do
		j=0
		do
			// Keep transient spectra and fit outputs out of the input folder.
			SetDataFolder workDF
			mat="sts"+num2str(k)
			mat3="fit_"+mat
			make/o/n=(dimsize(mat3d,zn)) $mat
			Wave n=$mat
			//Redimension/N=(dimsize(mat3d,1)) n
			setscale/p x, dimoffset(mat3d,zn),dimdelta(mat3d,zn),"",n

			if(zn_cons == 0)
				n[]=mat3d[p][i][j]
			endif
			if(zn_cons == 1)
				n[]=mat3d[i][p][j]
			endif
			if(zn_cons == 2)
				n[]=mat3d[i][j][p]
			endif
			state=RQS_GapInput(n)
			detail[i][j][0]=state
			if (state<0)
				qc[i][j]=state
			else
				m[i][j]=RQS_GapLine(n,p1,p2,from,to,detail,i,j,9)
				qc[i][j]=6
				if (numtype(m[i][j]))
					m[i][j]=NaN
					qc[i][j]=-3
				endif
				Wave/Z fitn=$mat3,coef=$"W_coef"
				if (WaveExists(fitn))
					KillWaves fitn
				endif
				if (WaveExists(coef))
					KillWaves coef
				endif
			endif
			KillWaves n
			SetDataFolder homeDF
			j+=1
			k+=1
		while(j<sizey)
		i+=1
	while(i<sizex)
	RQS_GapFinish(qc)
	RQL_GapSummary("gapdisLinear_3dplotf",m,qc,detail) // RQL29
end

//#3_03_01 Guassian  mode <Main Function>
Function ButtonProc_gapdisGua1_3dplot(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_gapdisGua1_3dplot","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "gapdiisGua1_3dplot()"
end

//#3_03_02 Guassian  mode <Control layout>
proc gapdisGua1_3dplot(name,froml,tol)
	string name // Input the name of 3d matrix g(r,V)
	variable froml
	variable tol
	prompt froml,"Start -Energy value for search"
	prompt tol,"End -Energy value for search"
	RQL_Event("args","gapdisGua1_3dplot","name="+RQL_S(name) + ", " + "froml="+RQL_N(froml) + ", " + "tol="+RQL_N(tol),1) // RQL29
	//PauseUpdate; Silent 1

	variable/G zn_cons
	//** Auto ordering layer index
		variable zn = zn_cons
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

	string gapsize2d = name+"_Gap_map"
	variable sizex=dimsize($name,xn)
	variable sizey=dimsize($name,yn)
	//prompt sizex,"How many points Nx"
	//prompt sizey,"How many points Ny"
	RQS_GapCheckNames(name)
	make/o/N=(sizex,sizey) $gapsize2d
	setscale/p x,dimoffset($name,xn),dimdelta($name,xn),"", $gapsize2d
	setscale/p y,dimoffset($name,yn),dimdelta($name,yn),"", $gapsize2d
	gapdisGua1_3dplotf($name,froml,tol)
	dilf($gapsize2d)
	modifyphasetopo()
	color3s_for3d($gapsize2d,3)
	if (RQS_GapHistOK($gapsize2d))
		execute "Conshist()"
		string wl = grabwinnonew(gapsize2d)+";"+grabwinnonew("Hist_"+gapsize2d)
		tilewindows/WINS=wl/R/w=(3,53,62.5,80)/A=(1,2)
	endif

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			Print "Error in Demo: " + msg
			Print "Continuing execution"
		endif
end

//#3_03_03 Guassian  mode <Main Function>
Function gapdisGua1_3dplotf(namemat3d,from,to)
	wave namemat3d // the 3D matrix g(r,v)
	Variable from
	Variable to
	RQL_Event("call","gapdisGua1_3dplotf","namemat3d="+RQL_W(namemat3d) + ", " + "from="+RQL_N(from) + ", " + "to="+RQL_N(to),1) // RQL29

	//string/G mat3dn_cons
	variable/G zn_cons
	//** Auto ordering layer index
		variable zn = zn_cons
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

	variable sizex=dimsize(namemat3d,xn)
	variable sizey=dimsize(namemat3d,yn)

	String name
	String mat
	Variable k,i,j
	//String gapsize2ds
	//gapsize2ds="gapsize2d"
	//mat3ds="mat3d"
	String mat3ds = nameofwave(namemat3d)
	Wave mat3d=$mat3ds
	string gapsize2ds = mat3ds+"_Gap_map"
	Wave m=$gapsize2ds
	String mat3
	Variable p1,p2
	p1=Round((from-dimoffset(mat3d,zn))/dimdelta(mat3d,zn))
	p2=Round((to-dimoffset(mat3d,zn))/dimdelta(mat3d,zn))
	RQL_Input("gapdisGua1_3dplotf",mat3d) // RQL29
	RQL_Event("axis","gapdisGua1_3dplotf","input="+RQL_W(mat3d) + ", " + "biasDim="+RQL_N(zn) + ", " + "offset="+RQL_N(DimOffset(mat3d,zn)) + ", " + "step="+RQL_N(DimDelta(mat3d,zn)) + ", " + "unit="+RQL_S(WaveUnits(mat3d,zn)) + ", " + "p1="+RQL_N(p1) + ", " + "p2="+RQL_N(p2),1) // RQL29
	RQS_GapStart(mat3d,m,xn,yn,"G",from,to,NaN,NaN)
	Wave qc=$(mat3ds+"_Gap_QC"), detail=$(mat3ds+"_Gap_fit")
	Variable state
	DFREF homeDF=GetDataFolderDFR(), workDF=NewFreeDataFolder()
	k=1
	i=0
	do
		j=0
		do
			// Keep transient spectra and fit outputs out of the input folder.
			SetDataFolder workDF
			mat="sts"+num2str(k)
			mat3="fit_"+mat
			make/o/n=(dimsize(mat3d,zn)) $mat
			Wave n=$mat
			//Redimension/N=(dimsize(mat3d,1)) n
			setscale/p x, dimoffset(mat3d,zn),dimdelta(mat3d,zn),"",n

			if(zn_cons == 0)
				n[]=mat3d[p][i][j]
			endif
			if(zn_cons == 1)
				n[]=mat3d[i][p][j]
			endif
			if(zn_cons == 2)
				n[]=mat3d[i][j][p]
			endif
			state=RQS_GapInput(n)
			detail[i][j][0]=state
			if (state<0)
				qc[i][j]=state
			else
				m[i][j]=RQS_GapGaussian(n,p1,p2,detail,i,j,1)
				qc[i][j]=5
				if (numtype(m[i][j]))
					m[i][j]=NaN
					qc[i][j]=-3
				endif
				Wave/Z fitn=$mat3,coef=$"W_coef"
				if (WaveExists(fitn))
					KillWaves fitn
				endif
				if (WaveExists(coef))
					KillWaves coef
				endif
			endif
			KillWaves n
			SetDataFolder homeDF
			j+=1
			k+=1
		while(j<sizey)
		i+=1
	while(i<sizex)
	RQS_GapFinish(qc)
	RQL_GapSummary("gapdisGua1_3dplotf",m,qc,detail) // RQL29
end

////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Overlay T(r) and Δ(r) }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function PopMenuProc_appendimage(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_appendimage","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29

	string/G mat3dn_cons


	string slicename = "Zslice_"+mat3dn_cons

	string appendvalue

	//Get Bare string
			//**This due to sometime the input 3dwave is not g(r,V)
		string barename
		//#case of R map
		if (stringmatch(mat3dn_cons,"*_R_map") == 1)
			barename = replaceString("_R_map",mat3dn_cons,"")
		//#case of Z map
		elseif (stringmatch(mat3dn_cons,"*_Z_map") == 1)
			barename = replaceString("_Z_map",mat3dn_cons,"")
		//#case of Rho map
		elseif (stringmatch(mat3dn_cons,"*_Rho_map") == 1)
			barename = replaceString("_Rho_map",mat3dn_cons,"")
		//#case of I map
		elseif (stringmatch(mat3dn_cons,"*_I") == 1)
			barename = replaceString("_I",mat3dn_cons,"")+"_G"
		elseif (stringmatch(mat3dn_cons,"*_G") == 1)
			barename = mat3dn_cons
		endif


	string gapmap = barename+"_Gap_map"

	if (waveexists($gapmap) == 1)
		appendvalue = "Remove;T(r);Δ(r)"
	else
		appendvalue = "Remove;T(r)"
	endif

	string winn = grabwinnonew(slicename)
	string exbody ="PopupMenu appendtord value= \""+appendvalue+"\""
	execute exbody
	string Tr = KP_GridStemFromG(barename)+"_T"
	string dr = gapmap//mat3dn_cons+"_Gap_map"
	//print dr
	string listcheck = wavelist("*",";","Win:"+grabwinnonew(slicename))+"1"
	//print listcheck
	string W_coef = "W_coef"
	variable lc,lh
	variable sigma

	if (popNum == 1)
		if (cmpstr(StringByKey(tr,listcheck,";"),"") == 1)
			removeimage $Tr
		endif

		//print StringByKey(dr,listcheck,";")
		//print cmpstr(StringByKey(dr,listcheck,";"),"")

		if (cmpstr(StringByKey(dr,listcheck,";"),"") == 1)
			removeimage $dr
		endif
	endif

	if (popNum == 2)
		if (cmpstr(StringByKey(dr,listcheck,";"),"") == 1)
			removeimage $dr
		endif
		if (cmpstr(StringByKey(tr,listcheck,";"),"") == 1)
			removeimage $Tr
		endif
		Appendimage $Tr
		gethistgram_npcolor(Tr)
		wave W_coefw = $W_coef
		sigma = sqrt(2)*W_coefw[3]

		wavestats/Q $Tr
		if (W_coefw[2]-0.5*3*sigma >V_min)
			lc = W_coefw[2]-0.5*3*sigma
		else
			lc =V_min
		endif
		if (W_coefw[2]+0.5*3*sigma < V_max)
			lh = W_coefw[2]+0.5*3*sigma
		else
			lh =V_max
		endif

		ModifyImage $Tr ctab= {lc,lh,VioletOrangeYellow,0}
	endif

	if (popNum == 3)
		if (cmpstr(StringByKey(dr,listcheck,";"),"") == 1)
			removeimage $dr
		endif
		if (cmpstr(StringByKey(tr,listcheck,";"),"") == 1)
			removeimage $Tr
		endif
		Appendimage $dr
		gethistgram_npcolor(dr)
		wave W_coefw = $W_coef
		sigma = sqrt(2)*W_coefw[3]

		wavestats/Q $dr
		if (W_coefw[2]-0.5*3*sigma >V_min)
			lc = W_coefw[2]-0.5*3*sigma
		else
			lc =V_min
		endif
		if (W_coefw[2]+0.5*3*sigma < V_max)
			lh = W_coefw[2]+0.5*3*sigma
		else
			lh =V_max
		endif

		ModifyImage $dr ctab= {lc,lh,VioletOrangeYellow,0}

		//ModifyImage g2_006_G_Gap_map ctab= {*,*,VioletOrangeYellow,0}
	endif
end

////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Extract Energy dependent Shearing parameters }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////
//#0_1 PreFFT:control
Function ButtonProc_Cons3dplotgetshear(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Cons3dplotgetshear","ctrlName="+RQL_S(ctrlName),1) // RQL29
	string/G mat3dn_cons
	RQL_Event("state","ButtonProc_Cons3dplotgetshear","mat3dn_cons="+RQL_S(mat3dn_cons),1) // RQL29
	string slicename = "Zslice_"+mat3dn_cons
	ff_3dplot($slicename)
end

//#0_2 PreFFT: Main
Function ff_3dplot(name)
	wave name
	func_NaN0(name)
	String FFTout
	FFTout = nameofWave(name) + "_FFT"
	FFT/out=1/WINF=Hanning/DEST=$FFTout cvtcmplx(name)

	Complextorealf1($FFTout,1)
	String FFToutm = FFTout+"_Modula"
	twoDinterpolatexyFFT_3dplot(FFToutm,10*dimsize($FFTout,0),10*dimsize($FFTout,1))


	Button Map79 title="area A",proc=ButtonProc_GPAarea,pos={270,1}
	Button Map80 title="area B",proc=ButtonProc_GPBarea,pos={340,1}
	Button Map81 title="Box",proc=ButtonProc_appendboxonly,pos={180,1}
	Button MapGOSHEAR title="Get Shear",proc=ButtonProc_Gshear,pos={1,1},size={80,20}
	//ModifyGraph width=154,height=154
		String namec
		namec = "c_"+nameofwave(name)
		string FFToutm1 = FFToutm+"1"
		killwaves $FFTout $namec  $FFToutm1 //$FFToutm
end
//#0_2_01 PreFFT: Main_called
Function twoDinterpolatexyFFT_3dplot(name,xpoint,ypoint)
	string name
	variable xpoint
	variable ypoint

	variable i
	variable j
	variable k
	variable sizex, sizey
	string curve1,curve2,curve11,curve22,name1,name2
	wave namew=$name
	sizex=dimsize(namew,0)
	sizey=dimsize(namew,1)
	i=0
	do
		curve1="curve1_"+num2str(i)
		curve11="curve1L_"+num2str(i)

		make/O/N=(sizey) $curve1
		wave curve1w = $curve1

		curve1w[]=namew[i][p]
		interpolate2/n=(ypoint) /t=1/Y=$curve11 $curve1
		killwaves curve1w
		i+=1
	while(i<sizex)
	name1=name+"1"
	make/O/N=(sizex,ypoint) $name1
	wave name1w = $name1
	makematrix2(name1,sizex,ypoint)
	//display;appendimage name1w

	j=0
	do
		curve2="curve2_"+num2str(j)
		curve22="curve2L_"+num2str(j)

		make/O/N=(sizex) $curve2
		wave curve2w = $curve2

		curve2w[]=name1w[p][j]
		interpolate2/n=(xpoint) /t=1/Y=$curve22 $curve2
		killwaves curve2w
		j+=1
	while(j<ypoint)
	name2=name+"_INTER"
	make/O/N=(xpoint,ypoint) $name2
	makematrix3(name2,xpoint,ypoint)
	setscale/I x,dimoffset($name,0),dimoffset($name,0)+dimdelta($name,0)*(dimsize($name,0)-1),""$name2
	setscale/I y,dimoffset($name,1),dimoffset($name,1)+dimdelta($name,1)*(dimsize($name,1)-1),""$name2

	CheckDisplayed $name2
	if (V_flag == 1)
		print "display;appendimage " + name2+";ModifyGraph width={Plan,1,bottom,left}"
	else
	endif
	killwindow $grabwin2(name2)
	dilf($name2)
	wavestats/Q $name2
	color3s($name2,30)
	tilewindows/WINS=winname(0,1)/R/A=(1,1)/w=(29.8,43,63,85)
end

////////////////////////////////////////////////////////////////////////////////
//#01_01 Grab Marquee [Q1]
Function ButtonProc_GpAarea(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_GpAarea","ctrlName="+RQL_S(ctrlName),1) // RQL29
	make/N=4/o rangA_shear3dplot
	GetMarquee left, bottom
	RQL_Event("region","ButtonProc_GpAarea","left="+RQL_N(V_left) + ", " + "right="+RQL_N(V_right) + ", " + "bottom="+RQL_N(V_bottom) + ", " + "top="+RQL_N(V_top),1) // RQL29
	rangA_shear3dplot={V_left,V_right,V_bottom,V_top}
	//print rangA_shear3dplot

	drawAction delete
	string rangB_shear3dplot = "rangB_shear3dplot"
	wave rangB_shear3dplotw = $rangB_shear3dplot
	if (waveexists(rangB_shear3dplotw) == 1)
		SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
		DrawRect rangB_shear3dplotw[0],rangB_shear3dplotw[2],rangB_shear3dplotw[1],rangB_shear3dplotw[3]
	endif

	SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
	DrawRect rangA_shear3dplot[0],rangA_shear3dplot[2],rangA_shear3dplot[1],rangA_shear3dplot[3]

	string/G mat3dn_cons
	RQL_Event("state","ButtonProc_GpAarea","mat3dn_cons="+RQL_S(mat3dn_cons),1) // RQL29
	string hookfftname =grabwinnonew("Zslice_"+mat3dn_cons+"_FFT_Modula")
	//print hookfftname
	drawAction/W=$hookfftname delete
	rangB_shear3dplot = "rangB_shear3dplot"
	wave rangB_shear3dplotw = $rangB_shear3dplot
	if (waveexists(rangB_shear3dplotw) == 1)
		SetDrawEnv/W=$hookfftname xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
		DrawRect/W=$hookfftname rangB_shear3dplotw[0],rangB_shear3dplotw[2],rangB_shear3dplotw[1],rangB_shear3dplotw[3]
	endif

	SetDrawEnv/W=$hookfftname xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
	DrawRect/W=$hookfftname rangA_shear3dplot[0],rangA_shear3dplot[2],rangA_shear3dplot[1],rangA_shear3dplot[3]
end

//#01_02 Grab Marquee [Q2]
Function ButtonProc_GpBarea(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_GpBarea","ctrlName="+RQL_S(ctrlName),1) // RQL29
	make/N=4/o rangB_shear3dplot
	GetMarquee left, bottom
	RQL_Event("region","ButtonProc_GpBarea","left="+RQL_N(V_left) + ", " + "right="+RQL_N(V_right) + ", " + "bottom="+RQL_N(V_bottom) + ", " + "top="+RQL_N(V_top),1) // RQL29
	rangB_shear3dplot={V_left,V_right,V_bottom,V_top}

	drawAction delete
	string rangA_shear3dplot = "rangA_shear3dplot"
	wave rangA_shear3dplotw = $rangA_shear3dplot
	if (waveexists(rangA_shear3dplotw) == 1)
		SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
		DrawRect rangA_shear3dplotw[0],rangA_shear3dplotw[2],rangA_shear3dplotw[1],rangA_shear3dplotw[3]
	endif

	SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
	DrawRect rangB_shear3dplot[0],rangB_shear3dplot[2],rangB_shear3dplot[1],rangB_shear3dplot[3]

	string/G mat3dn_cons
	RQL_Event("state","ButtonProc_GpBarea","mat3dn_cons="+RQL_S(mat3dn_cons),1) // RQL29
	string hookfftname =grabwinnonew("Zslice_"+mat3dn_cons+"_FFT_Modula")
	drawAction/W=$hookfftname  delete
	rangA_shear3dplot = "rangA_shear3dplot"
	wave rangA_shear3dplotw = $rangA_shear3dplot
	if (waveexists(rangA_shear3dplotw) == 1)
		SetDrawEnv/W=$hookfftname  xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
		DrawRect/W=$hookfftname  rangA_shear3dplotw[0],rangA_shear3dplotw[2],rangA_shear3dplotw[1],rangA_shear3dplotw[3]
	endif

	SetDrawEnv/W=$hookfftname  xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
	DrawRect/W=$hookfftname  rangB_shear3dplot[0],rangB_shear3dplot[2],rangB_shear3dplot[1],rangB_shear3dplot[3]
end

Function ButtonProc_appendboxonly(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_appendboxonly","ctrlName="+RQL_S(ctrlName),1) // RQL29
	//make/N=4/o rangA_shear3dplot
	//GetMarquee left, bottom
	//rangA_shear3dplot={V_left,V_right,V_bottom,V_top}
	//print rangA_shear3dplot

	drawAction delete
	string rangB_shear3dplot = "rangB_shear3dplot"
	wave rangB_shear3dplotw = $rangB_shear3dplot
	if (waveexists(rangB_shear3dplotw) == 1)
		SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
		DrawRect rangB_shear3dplotw[0],rangB_shear3dplotw[2],rangB_shear3dplotw[1],rangB_shear3dplotw[3]
	endif

	string rangA_shear3dplot = "rangA_shear3dplot"
	wave rangA_shear3dplotw = $rangA_shear3dplot
	if (waveexists(rangA_shear3dplotw) == 1)
		SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
		DrawRect rangA_shear3dplotw[0],rangA_shear3dplotw[2],rangA_shear3dplotw[1],rangA_shear3dplotw[3]
	endif

	end

////////////////////////////////////////////////////////////////////////////////
//#2_01 Extract Shearing:control
Function ButtonProc_Gshear(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Gshear","ctrlName="+RQL_S(ctrlName),1) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G z_cons
	RQL_Event("state","ButtonProc_Gshear","mat3dn_cons="+RQL_S(mat3dn_cons) + ", " + "zn_cons="+RQL_N(zn_cons) + ", " + "z_cons="+RQL_N(z_cons),1) // RQL29
	variable Z_constp=(z_cons-dimoffset($mat3dn_cons,zn_cons))/dimdelta($mat3dn_cons,zn_cons)

	//** Indicative line
	string Zpp = "Zpp_"+mat3dn_cons
	wave zppw = $zpp

	//Set window function
	string win
	string/G FFTWin_3dplot
	RQL_Event("state","ButtonProc_Gshear","FFTWin_3dplot="+RQL_S(FFTWin_3dplot),1) // RQL29
	if(cmpstr(FFTWin_3dplot,"None") == 0)
		win = ""
	elseif (cmpstr(FFTWin_3dplot,"") == 0)
	else
		win = "imagewindow/o "+FFTWin_3dplot+" FFTslicetemp"
	endif

	//** Auto ordering layer index
		variable zn = zn_cons
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn_cons)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum

	//** make layer wave
		string bare3d = mat3dn_cons
		string sliceg = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceg
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceg
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceg
		wave slicegw = $sliceg
		wave bare3dw = $bare3d

	//** Reference of Marquee range wave from "area A", "area B" button
		string rangA_shear3dplot = "rangA_shear3dplot"
		string rangB_shear3dplot = "rangB_shear3dplot"
		wave rangA_shear3dplotw = $rangA_shear3dplot
		wave rangB_shear3dplotw = $rangB_shear3dplot

	//** Q1 Q2 coordinate fitted through GpAarea() and GpBarea()
		//** Reference of the value generated by other functions before
		string Fitq2x =sliceg+"_getq2x"
		string Fitq2y =sliceg+"_getq2y"
		string Fitq1x =sliceg+"_getq1x"
		string Fitq1y =sliceg+"_getq1y"


		//** make the new wave to contain that data
		string q1xE = mat3dn_cons+"_q1xE"
		string q1yE = mat3dn_cons+"_q1yE"
		string q2xE = mat3dn_cons+"_q2xE"
		string q2yE = mat3dn_cons+"_q2yE"
		make/N=0/o $q1xE
		make/N=0/o $q1yE
		make/N=0/o $q2xE
		make/N=0/o $q2yE
		wave q1xEw = $q1xE
		wave q1yEw = $q1yE
		wave q2xEw = $q2xE
		wave q2yEw = $q2yE
			//edit q1xEw
	//**
		//** Reference of the value generated by other functions before
		string coefiniguer = sliceg+"_Fitresult"

		//** make the new wave to contain that data
		string qnorm = mat3dn_cons+"_qnorm_shear"
		string alpha = mat3dn_cons+"_alpha_shear"
		string shearP = mat3dn_cons+"_P_shear"
		string thetashear = mat3dn_cons+"_theta_shear"
		make/N=0/o $qnorm
		make/N=0/o $alpha
		make/N=0/o $shearP
		make/N=0/o $thetashear
		wave qnormw = $qnorm
		wave alphaw = $alpha
		wave shearPw = $shearP
		wave thetashearw = $thetashear
			//edit qnormw

		//** For topography data
		string q1xT = mat3dn_cons+"_q1xT"
		string q1yT = mat3dn_cons+"_q1yT"
		string q2xT = mat3dn_cons+"_q2xT"
		string q2yT = mat3dn_cons+"_q2yT"
		make/N=2/o $q1xT
		make/N=2/o $q1yT
		make/N=2/o $q2xT
		make/N=2/o $q2yT
		wave q1xTw = $q1xT
		wave q1yTw = $q1yT
		wave q2xTw = $q2xT
		wave q2yTw = $q2yT
		q1xTw =nan
		q1yTw =nan
		q2xTw =nan
		q2yTw =nan


		string qnormT = mat3dn_cons+"_qnorm_shearT"
		string alphaT = mat3dn_cons+"_alpha_shearT"
		string shearPT = mat3dn_cons+"_P_shearT"
		string thetashearT = mat3dn_cons+"_theta_shearT"
		make/N=2/o $qnormT
		make/N=2/o $alphaT
		make/N=2/o $shearPT
		make/N=2/o $thetashearT
		wave qnormTw = $qnormT
		wave alphaTw = $alphaT
		wave shearPTw = $shearPT
		wave thetashearTw = $thetashearT
		qnormTw = nan
		alphaTw = nan
		shearPTw = nan
		thetashearTw = nan

		//** For Gap Map

			string q1xG = mat3dn_cons+"_q1xG"
			string q1yG = mat3dn_cons+"_q1yG"
			string q2xG = mat3dn_cons+"_q2xG"
			string q2yG = mat3dn_cons+"_q2yG"
			make/N=2/o $q1xG
			make/N=2/o $q1yG
			make/N=2/o $q2xG
			make/N=2/o $q2yG
			wave q1xGw = $q1xG
			wave q1yGw = $q1yG
			wave q2xGw = $q2xG
			wave q2yGw = $q2yG
			q1xGw =nan
			q1yGw =nan
			q2xGw =nan
			q2yGw =nan


			string qnormG = mat3dn_cons+"_qnorm_shearG"
			string alphaG = mat3dn_cons+"_alpha_shearG"
			string shearPG = mat3dn_cons+"_P_shearG"
			string thetashearG = mat3dn_cons+"_theta_shearG"
			make/N=2/o $qnormG
			make/N=2/o $alphaG
			make/N=2/o $shearPG
			make/N=2/o $thetashearG
			wave qnormGw = $qnormG
			wave alphaGw = $alphaG
			wave shearPGw = $shearPG
			wave thetashearGw = $thetashearG
			qnormGw = nan
			alphaGw = nan
			shearPGw = nan
			thetashearGw = nan

	//Get Bare string
			//**This due to sometime the input 3dwave is not g(r,V)
		string barename
		variable ind = 0
		//#case of R map
		if (stringmatch(mat3dn_cons,"*_R_map") == 1)
			barename = replaceString("_R_map",mat3dn_cons,"")
			ind = 1
		//#case of Z map
		elseif (stringmatch(mat3dn_cons,"*_Z_map") == 1)
			barename = replaceString("_Z_map",mat3dn_cons,"")
			ind = 1
		//#case of Rho map
		elseif (stringmatch(mat3dn_cons,"*_Rho_map") == 1)
			barename = replaceString("_Rho_map",mat3dn_cons,"")
			ind = 1
		//#case of I map
		elseif (stringmatch(mat3dn_cons,"*_I") == 1)
			barename = replaceString("_I",mat3dn_cons,"")+"_G"
			ind = 1
		elseif (stringmatch(mat3dn_cons,"*_G") == 1)
			barename = mat3dn_cons
			ind = 1
		else
			ind = 0
		endif
		print "Bare Name is ["+barename+"]"
	//Display
	//if (checkmultiopen(12) == 1)
	//	else
			Display;modifygraph width=500,height=(4*500/3)
			Display/HOST=#/W=(0.01,0.01,0.51,0.25);appendTOGRAPH shearPw; Label left "\\Z16P";appendTOGRAPH shearPTw;ModifyGraph lstyle($shearPT)=7,rgb($shearPT)=(48059,48059,48059),lsize($shearP)=2,rgb($shearP)=(0,0,0),mode($shearP)=3,marker($shearP)=8,mrkThick($shearP)=1
			setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.01,1,0.25);appendTOGRAPH thetashearw; Label left "\\Z16θ(º)";TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "Shear Axis angle form +X";appendTOGRAPH thetashearTw;ModifyGraph lstyle($thetashearT)=7,rgb($thetashearT)=(48059,48059,48059);appendTOGRAPH thetashearGw;ModifyGraph mode($thetashearG)=4,rgb($thetashearG)=(32768,40777,65535),mode($thetashear)=3,marker($thetashear)=8
			setActiveSubwindow ##;Display/HOST=#/W=(0.01,0.25,0.51,0.5);appendTOGRAPH alphaw; Label left "\\Z16α(º)";TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "Lattice Axis angle form +X";appendTOGRAPH alphaTw;ModifyGraph lstyle($alphaT)=7,rgb($alphaT)=(48059,48059,48059);appendTOGRAPH alphaGw;ModifyGraph mode($alphaG)=4,rgb($alphaG)=(32768,40777,65535),mode($alpha)=3,marker($alpha)=8
			setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.25,1,0.5);appendTOGRAPH qnormw; Label left "\\Z16|q|";appendTOGRAPH qnormTw;ModifyGraph lstyle($qnormT)=7,rgb($qnormT)=(48059,48059,48059);appendTOGRAPH qnormGw;ModifyGraph mode($qnormG)=4,rgb($qnormG)=(32768,40777,65535)
			setActiveSubwindow ##;Display/HOST=#/W=(0.01,0.5,0.51,0.75);appendTOGRAPH q1xEw; Label left "\\Z16Q\B1\M\Z16(x)";appendTOGRAPH q1xTw;ModifyGraph lstyle($q1xT)=7,rgb($q1xT)=(48059,48059,48059);appendTOGRAPH q1xGw;ModifyGraph mode($q1xG)=4,rgb($q1xG)=(32768,40777,65535)
			setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.5,1,0.75);appendTOGRAPH q1yEw; Label left "\\Z16Q\B1\M\Z16(y)";appendTOGRAPH q1yTw;ModifyGraph lstyle($q1yT)=7,rgb($q1yT)=(48059,48059,48059);appendTOGRAPH q1yGw;ModifyGraph mode($q1yG)=4,rgb($q1yG)=(32768,40777,65535)
			setActiveSubwindow ##;Display/HOST=#/W=(0.01,0.75,0.51,1);appendTOGRAPH q2xEw; Label left "\\Z16Q\B2\M\Z16(x)";appendTOGRAPH q2xTw;ModifyGraph lstyle($q2xT)=7,rgb($q2xT)=(48059,48059,48059);appendTOGRAPH q2xGw;ModifyGraph mode($q2xG)=4,rgb($q2xG)=(32768,40777,65535)
			setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.75,1,1);appendTOGRAPH q2yEw; Label left "\\Z16Q\B2\M\Z16(y)";appendTOGRAPH q2yTw;ModifyGraph lstyle($q2yT)=7,rgb($q2yT)=(48059,48059,48059);appendTOGRAPH q2yGw;ModifyGraph mode($q2yG)=4,rgb($q2yG)=(32768,40777,65535)
			Legend/C/N=text0/J/F=0/A=RB "\\s("+q2yT+") T(r)\r\\s("+q2yG+") ∆(r)"
			setActiveSubwindow ##;
			tilewindows/WINS=winname(0,1)/R/w=(56,0,100,100)/A=(1,1)


			string gc = winname(0,1)+"#"+stringfromlist(0, ChildWindowList(winname(0,1)))
			appendTOGRAPH/W=$gc shearPGw;
			ModifyGraph/W=$gc mode($shearPG)=4,rgb($shearPG)=(32768,40777,65535)

			ckfig_child(winname(0,1))

			if (stringmatch(mat3dn_cons,"*_R_map") == 1)
				TextBox/C/N=text0/F=0/A=MT/X=0.00/Y=0.00 "\\Z16\\F'Arial Black'R(r,V) = I(r,V)/I(r,-V)"
			elseif (stringmatch(mat3dn_cons,"*_Z_map") == 1)
				TextBox/C/N=text0/F=0/A=MT/X=0.00/Y=0.00 "\\Z16\\F'Arial Black'Z(r,V) = g(r,V)/g(r,-V)"
			elseif (stringmatch(mat3dn_cons,"*_Rho_map") == 1)
				TextBox/C/N=text0/F=0/A=MT/X=0.00/Y=0.00 "\\Z16\\F'Arial Black'ρ(r,V) = I(r,V) - I(r,-V)"
			elseif (stringmatch(mat3dn_cons,"*_I") == 1)
				TextBox/C/N=text0/F=0/A=MT/X=0.00/Y=0.00 "\\Z16\\F'Arial Black'I(r,V)"
			elseif (stringmatch(mat3dn_cons,"*_G") == 1)
				TextBox/C/N=text0/F=0/A=MT/X=0.00/Y=0.00 "\\Z16\\F'Arial Black'g(r,V)"
			else
			endif

			//childWindowList(
			//Display;modifygraph width=500,height=(4*500/3)
			//Display/HOST=#/W=(0.01,0.01,0.51,0.25);appendTOGRAPH shearPw shearPTw shearPGw; Label left "\\Z16P";ModifyGraph lstyle($shearPT)=7,rgb($shearPT)=(48059,48059,48059),mode($shearPG)=4,rgb($shearPG)=(32768,40777,65535)
			//setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.01,1,0.25);appendTOGRAPH thetashearw thetashearTw thetashearGw; Label left "\\Z16θ(º)";TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "Shear Axis angle form +X";ModifyGraph lstyle($thetashearT)=7,rgb($thetashearT)=(48059,48059,48059),mode($thetashearG)=4,rgb($thetashearG)=(32768,40777,65535)
			//setActiveSubwindow ##;Display/HOST=#/W=(0.01,0.25,0.51,0.5);appendTOGRAPH alphaw alphaTw alphaGw; Label left "\\Z16α(º)";TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "Lattice Axis angle form +X";ModifyGraph lstyle($alphaT)=7,rgb($alphaT)=(48059,48059,48059), mode($alphaG)=4,rgb($alphaG)=(32768,40777,65535)
			//setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.25,1,0.5);appendTOGRAPH qnormw qnormTw qnormGw; Label left "\\Z16|q|";ModifyGraph lstyle($qnormT)=7,rgb($qnormT)=(48059,48059,48059), mode($qnormG)=4,rgb($qnormG)=(32768,40777,65535)
			//setActiveSubwindow ##;Display/HOST=#/W=(0.01,0.5,0.51,0.75);appendTOGRAPH q1xEw q1xTw q1xGw; Label left "\\Z16Q\B1\M\Z16(x)";ModifyGraph lstyle($q1xT)=7,rgb($q1xT)=(48059,48059,48059),mode($q1xG)=4,rgb($q1xG)=(32768,40777,65535)
			//setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.5,1,0.75);appendTOGRAPH q1yEw q1yTw q1yGw; Label left "\\Z16Q\B1\M\Z16(y)";ModifyGraph lstyle($q1yT)=7,rgb($q1yT)=(48059,48059,48059), mode($q1yG)=4,rgb($q1yG)=(32768,40777,65535)
			//setActiveSubwindow ##;Display/HOST=#/W=(0.01,0.75,0.51,1);appendTOGRAPH q2xEw q2xTw q2xGw; Label left "\\Z16Q\B2\M\Z16(x)";ModifyGraph lstyle($q2xT)=7,rgb($q2xT)=(48059,48059,48059), mode($q2xG)=4,rgb($q2xG)=(32768,40777,65535)
			//setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.75,1,1);appendTOGRAPH q2yEw q2yTw q2yGw; Label left "\\Z16Q\B2\M\Z16(y)";ModifyGraph lstyle($q2yT)=7,rgb($q2yT)=(48059,48059,48059), mode($q2yG)=4,rgb($q2yG)=(32768,40777,65535)
			//setActiveSubwindow ##;
			//tilewindows/WINS=winname(0,1)/R/w=(56,0,100,100)/A=(1,1)
	//endif
	string gggg = "Zslice_"+mat3dn_cons+"_FFT_Modula_INTER"
	Dowindow/F $grabwinnonew(gggg)

	//** Launch the loop
		variable i
		i=0
		do
			//Create the raw data slice
			if(zn_cons == 0)
				slicegw[][]=bare3dw[i][p][q]
			endif
			if(zn_cons == 1)
				slicegw[][]=bare3dw[p][i][q]
			endif
			if(zn_cons == 2)
				slicegw[][]=bare3dw[p][q][i]
			endif
			color3s_for3d(slicegw,3)
			Zppw=(dimoffset($bare3d,zn)+i*dimdelta($bare3d,zn))

			//Do FFT
			execute win
			ff_3dplotn($sliceg)

			//Grab the Q1 and Q2
			GpAarea(sliceg,rangA_shear3dplotw)
			GpBarea(sliceg,rangB_shear3dplotw)
			wave Fitq1xw = $Fitq1x
			wave Fitq1yw = $Fitq1y
			wave Fitq2xw = $Fitq2x
			wave Fitq2yw = $Fitq2y
			//Record the Q1 Q2 with a function of Energy
				//Q1x
				insertPoints dimsize(q1xEw,0),1,q1xEw
				//print  Fitq1xw[0]
				q1xEw[dimsize(q1xEw,0)-1] = Fitq1xw[0]
				if (abs(Fitq1xw[0])> abs(0.5*q1xEw[0]) && abs(Fitq1xw[0]) < abs(1.5*q1xEw[0]))
				else
					//Fitq1xw[0] = mean(q1xEw)
					//q1xEw[dimsize(q1xEw,0)-1] = Fitq1xw[0]
					Fitq1xw[0] = q1xEw[0]
					q1xEw[dimsize(q1xEw,0)-1] = q1xEw[0]
				endif

				//Q1y
				insertPoints dimsize(q1yEw,0),1,q1yEw
				q1yEw[dimsize(q1yEw,0)-1] = Fitq1yw[0]
				if (abs(Fitq1yw[0])> abs(0.5*q1yEw[0]) && abs(Fitq1yw[0]) < abs(1.5*q1yEw[0]))
				else
					//Fitq1yw[0] = mean(q1yEw)
					//q1yEw[dimsize(q1yEw,0)-1] = Fitq1yw[0]
					Fitq1yw[0] = q1yEw[0]
					q1yEw[dimsize(q1yEw,0)-1] = q1yEw[0]
				endif

				//Q2x
				insertPoints dimsize(q2xEw,0),1,q2xEw
				q2xEw[dimsize(q2xEw,0)-1] = Fitq2xw[0]
				if (abs(Fitq2xw[0])> abs(0.5*q2xEw[0]) && abs(Fitq2xw[0]) < abs(1.5*q2xEw[0]))
				else
					//Fitq2xw[0] = mean(q2xEw)
					//q2xEw[dimsize(q2xEw,0)-1] = Fitq2xw[0]
					Fitq2xw[0] = q2xEw[0]
					q2xEw[dimsize(q2xEw,0)-1] = q2xEw[0]
				endif

				//Q2y
				insertPoints dimsize(q2yEw,0),1,q2yEw
				q2yEw[dimsize(q2yEw,0)-1] = Fitq2yw[0]
				if (abs(Fitq2yw[0]) > abs(0.5*q2yEw[0]) && abs(Fitq2yw[0]) < abs(1.5*q2yEw[0]))
				else
					//Fitq2yw[0] = mean(q2yEw)
					//q2yEw[dimsize(q2yEw,0)-1] = Fitq2yw[0]
					Fitq2yw[0] = q2yEw[0]
					q2yEw[dimsize(q2yEw,0)-1] = q2yEw[0]
				endif

			//Run Shear Fitting
				C4sheargetpara_3dplot(sliceg)
				wave coefiniguerw = $coefiniguer

			//Record the shear coefficients with a function of Energy
				//qnormw
				insertPoints dimsize(qnormw,0),1,qnormw
				qnormw[dimsize(qnormw,0)-1] = coefiniguerw[0]
				//if (abs(coefiniguerw[0])> abs(0.5*qnormw[0]) && abs(coefiniguerw[0]) < abs(1.5*qnormw[0]))
				//else
					//coefiniguerw[0] = mean(qnormw)
					//qnormw[dimsize(qnormw,0)-1] = coefiniguerw[0]
					//**coefiniguerw[0] = qnormw[0]
					//**qnormw[dimsize(qnormw,0)-1] = qnormw[0]
					//qnormw[dimsize(qnormw,0)-1] = nan
				//endif

				//alphaw
				insertPoints dimsize(alphaw,0),1,alphaw
				alphaw[dimsize(alphaw,0)-1] = coefiniguerw[1]
				//if (coefiniguerw[1]> 0.5*alphaw[0] && coefiniguerw[1] < 1.5*alphaw[0])
				//else
					//coefiniguerw[1] = mean(alphaw)
					//alphaw[dimsize(alphaw,0)-1] = coefiniguerw[1]
					//**coefiniguerw[1] = alphaw[0]
					//**alphaw[dimsize(alphaw,0)-1] = alphaw[0]
				//	alphaw[dimsize(alphaw,0)-1] = nan
				//endif

				//shearPw
				insertPoints dimsize(shearPw,0),1,shearPw
				shearPw[dimsize(shearPw,0)-1] = abs(coefiniguerw[2])
				//if (shearPw[dimsize(shearPw,0)-1] > 0.4)
					//coefiniguerw[2] = mean(shearPw)
					//shearPw[dimsize(shearPw,0)-1] = coefiniguerw[2]
					//**coefiniguerw[2] = shearPw[0]
					//**shearPw[dimsize(shearPw,0)-1] = shearPw[0]
					//shearPw[dimsize(shearPw,0)-1] = nan
				//endif

				//thetashearw
				insertPoints dimsize(thetashearw,0),1,thetashearw
				thetashearw[dimsize(thetashearw,0)-1] = coefiniguerw[3]
				//if (coefiniguerw[3]> 0.5*thetashearw[0] && coefiniguerw[3] < 1.5*thetashearw[0])
				//else
					//coefiniguerw[3] = mean(thetashearw)
					//thetashearw[dimsize(thetashearw,0)-1] = coefiniguerw[3]
					//**coefiniguerw[3] = thetashearw[0]
					//**thetashearw[dimsize(thetashearw,0)-1] = thetashearw[0]
				//	thetashearw[dimsize(thetashearw,0)-1] = nan
				//endif
			i+=1
		while(i<dimsize($bare3d,zn))
		setscale/p x,dimoffset($mat3dn_cons,zn),dimdelta($mat3dn_cons,zn),"",qnormw,alphaw,shearPw,thetashearw,q1xEw,q1yEw,q2xEw,q2yEw


	//Calculte the Non-E-dependet lines
	if (ind == 1)
		//Calculate topo
			string toponame = KP_GridStemFromG(barename)+"_T"
			//print toponame
			wave toponamew = $toponame
			slicegw = toponamew
			color3s_for3d(slicegw,3)

			//Do FFT
			execute win
			ff_3dplotn($sliceg)

			//Grab the Q1 and Q2
			GpAarea(sliceg,rangA_shear3dplotw)
			GpBarea(sliceg,rangB_shear3dplotw)
			wave Fitq1xw = $Fitq1x
			wave Fitq1yw = $Fitq1y
			wave Fitq2xw = $Fitq2x
			wave Fitq2yw = $Fitq2y

			q1xTw = Fitq1xw[0]
			q1yTw = Fitq1yw[0]
			q2xTw = Fitq2xw[0]
			q2yTw = Fitq2yw[0]

			C4sheargetpara_3dplot(sliceg)
			wave coefiniguerw = $coefiniguer

			qnormTw = coefiniguerw[0]
			alphaTw = coefiniguerw[1]
			shearPTw = abs(coefiniguerw[2])
			thetashearTw = coefiniguerw[3]


			setscale/I x,dimoffset($mat3dn_cons,zn),dimoffset($mat3dn_cons,zn)+(dimsize($mat3dn_cons,zn)-1)*dimdelta($mat3dn_cons,zn),"",q1xTw,q1yTw,q2xTw,q2yTw,qnormTw,alphaTw,shearPTw,thetashearTw

		//Calculate Gap map
		string gapmap = barename+"_Gap_map"
		if (waveexists($gapmap) == 1)
			wave gapmapw = $gapmap
			slicegw = gapmapw

			color3s_for3d(slicegw,3)

			//Do FFT
			execute win
			ff_3dplotn($sliceg)

			//Grab the Q1 and Q2
			GpAarea(sliceg,rangA_shear3dplotw)
			GpBarea(sliceg,rangB_shear3dplotw)
			wave Fitq1xw = $Fitq1x
			wave Fitq1yw = $Fitq1y
			wave Fitq2xw = $Fitq2x
			wave Fitq2yw = $Fitq2y

			q1xGw = Fitq1xw[0]
			q1yGw = Fitq1yw[0]
			q2xGw = Fitq2xw[0]
			q2yGw = Fitq2yw[0]

			C4sheargetpara_3dplot(sliceg)
			wave coefiniguerw = $coefiniguer
			qnormGw = coefiniguerw[0]
			alphaGw = coefiniguerw[1]
			shearPGw = abs(coefiniguerw[2])
			thetashearGw = coefiniguerw[3]
			setscale/I x,dimoffset($mat3dn_cons,zn),dimoffset($mat3dn_cons,zn)+(dimsize($mat3dn_cons,zn)-1)*dimdelta($mat3dn_cons,zn),"",qnormGw,alphaGw,shearPGw,thetashearGw,q1xGw,q2xGw,q1yGw,q2yGw
		endif
	endif
end

//#2_02 Extract Shearing:Main
Function C4sheargetpara_3dplot(name)
	String name
	//Given Initial value for global fitting
		variable alphaini = 45//c1: alpha [The vector q1 angle]  [0,pi/2]
		variable ppini = 0.1 //c2: pp [The X shear parameter]
		variable thetaini = 1 //c3: theta [the angle of X shear axis] [0,pi/2]
		variable qq = 0 //C0: the |q| can be fit by the procedure freely
		variable hold = 2 //Not holf |q|

	//Load the value of distorted Q1 (1st quandrant) and Q2 (2nd quandrant)
		variable qx1
		variable qy1
		variable qx2
		variable qy2
		variable tpi = 2*pi

		string cpicka = name+"_QA"
		string cpickb = name+"_QB"
		wave cpickaw = $cpicka
		wave cpickbw = $cpickb

		String qx1_Sdataset = name+"_sdqx1"
		String qy1_Sdataset = name+"_sdqy1"
		String qx2_Sdataset = name+"_sdqx2"
		String qy2_Sdataset = name+"_sdqy2"
		make/N=1/o $qx1_Sdataset,$qy1_Sdataset,$qx2_Sdataset,$qy2_Sdataset
		wave qx1_Sdatasetw = $qx1_Sdataset
		wave qy1_Sdatasetw = $qy1_Sdataset
		wave qx2_Sdatasetw = $qx2_Sdataset
		wave qy2_Sdatasetw = $qy2_Sdataset

		qx1_Sdatasetw[0] = cpickaw[0]*2*pi
		qy1_Sdatasetw[0] = cpickaw[1]*2*pi
		qx2_Sdatasetw[0] = cpickbw[0]*2*pi
		qy2_Sdatasetw[0] = cpickbw[1]*2*pi

	//The wave of dataset name, the single point wave have the value of q1x, q1y, q2x, q2y
		string DataSetsname = name+"_dsname"
		make/T/o/N=(4,2) $DataSetsname
		wave/T DataSetsnamew = $DataSetsname
		DataSetsnamew ={{qx1_Sdataset,qy1_Sdataset,qx2_Sdataset,qy2_Sdataset},{"_calculated_","_calculated_","_calculated_","_calculated_"}}

	//The wave of Fit function name
		string FitFname = name+"_FitFname"
		make/T/o/N=(4,1) $FitFname
		wave/T FitFnamew = $FitFname
		FitFnamew = {"Shear_q1x","Shear_q1y","Shear_q2x","Shear_q2y"} //Fit functions are listed below
			//edit DataSetsnamew
			//edit FitFnamew

	//The coef linkage wave, the row lable {q1x, q1y,q2x,q2y}, coloum lable {FitFunction posiotn, first, last, Numberofcoef, K0, K1, K2, K3}
		string cdslink = name+"_cdslink"
		make/o/N=(4,8) $cdslink
		wave cdslinkw = $cdslink
		cdslinkw = {{0,1,2,3},{0,1,2,3},{0,1,2,3},{4,4,4,4},{0,0,0,0},{1,1,1,1},{2,2,2,2},{3,3,3,3}}
			//4 Fit Function fit to 4 data waves, the coefs are linked for all the 4 data waves.
			//edit cdslinkw

	//The coef wave, input the initial and store the final fitted value.
		string coefinigue = name+"_coefinigue"
		make/o/N=(4,2) $coefinigue
		wave coefiniguew = $coefinigue
		SetDimLabel 1, 1, Hold, coefiniguew
		variable qqini
		if (hold == 1) //choice hold or not the |q|, hold
			if (qq == 0)
				qqini = sqrt(qx1_Sdatasetw[0]^2+qy1_Sdatasetw[0]^2)/2+ sqrt(qx2_Sdatasetw[0]^2+qy2_Sdatasetw[0]^2)/2
			else
				qqini = qq
			endif
		endif

		if (hold == 2) //not hold
			qqini= sqrt(qx1_Sdatasetw[0]^2+qy1_Sdatasetw[0]^2)/2+ sqrt(qx2_Sdatasetw[0]^2+qy2_Sdatasetw[0]^2)/2
		endif
		//c0: qq [the vector length]
		//c1: alpha [The vector q1 angle]  [0,pi/2]
		//variable alphaini = 45*pi/180
		//c2: pp [The X shear parameter]
		//variable ppini = 0.3
		//c3: theta [the angle of X shear axis] [0,pi/2]
		//variable thetaini = 30*pi/180
		STRING testi=Name+"_saveinitials"
		make/n=4/o $testi //Testiw store the initial guess value
		wave testiw =$testi
		testiw={qqini,alphaini*180/pi,ppini,thetaini*180/pi}
		if (hold == 1) //choice hold or not the |q|, hold
			coefiniguew = {{qqini,alphaini,ppini,thetaini},{1,0,0,0}}
		endif
		if (hold == 2) //not hold
			coefiniguew = {{qqini,alphaini,ppini,thetaini},{0,0,0,0}}
		endif
		//The value of coefiniguew will be rewrite after golbal fitting

	//The coef name wave
		string coefn = name+"_coefn"
		make/T/o/N=4 $coefn
		wave/T coefnw = $coefn
		coefnw = {"q_norm","alpha_vector","P_shear","theta_shear"}

	//The constrain wave
		string constrain = name+"_constrain"
		make/T/o/N=4 $constrain
		wave/T constrainw = $constrain
		string k0l,k0h
		k0l="K0 > "+num2str(0.95*qqini)
		k0h="K0 < "+num2str(1.05*qqini)

		if (hold == 2) //Not hold |q|
			constrainw = {k0l,k0h,"K1 >= 0","K1 <= 1.571","K2 > -0.5","K2 < 0.5","K3 >= -1.571","K3 <= 1.571"}
		endif
		if (hold == 1) //hold |q|
			constrainw = {"K1 >= 0","K1 <= 1.571","K2 > -0.5","K2 < 0.5","K3 >= -1.571","K3 <= 1.571"}
		endif

	//Do Global Fit
		DoNewGlobalFit(FitFnamew, DataSetsnamew, cdslinkw, coefiniguew, coefnw, constrainw,NewGFOptionQUIET, 1, 0)

	//Display the results
		//string/G mat3dn_cons
		//string hookfftname =grabwinnonew("Zslice_"+mat3dn_cons+"_FFT_Modula")
		//**/W=$hookfftname


		string coefiniguer = name+"_Fitresult"
		duplicate/o testiw $coefiniguer
		wave coefiniguerw=$coefiniguer

		//edit coefiniguew coefiniguerw testiw coefnw constrainw
		//cktable(winname(0,2))
		string FFTname=name+"_FFT_Modula_INTER"
		string Fitq1x =name+"_Fitq1x"
		string Fitq1y =name+"_Fitq1y"
		string Fitq2x =name+"_Fitq2x"
		string Fitq2y =name+"_Fitq2y"
		make/N=1/o $Fitq1x
		make/N=1/o $Fitq1y
		make/N=1/o $Fitq2x
		make/N=1/o $Fitq2y
		wave Fitq1xw = $Fitq1x
		wave Fitq1yw = $Fitq1y
		wave Fitq2xw = $Fitq2x
		wave Fitq2yw = $Fitq2y
		string FITY="FITY"
		string fitresult=name+"_Fitresult"
		duplicate/o root:packages:NewGlobalfit:$FITY root:$fitresult
		wave fitresultw = $fitresult
		Fitq1xw[0] = fitresultw[0]/(2*pi)
		Fitq1yw[0] = fitresultw[1]/(2*pi)
		Fitq2xw[0] = fitresultw[2]/(2*pi)
		Fitq2yw[0] = fitresultw[3]/(2*pi)
			//edit Fitq1xw Fitq1yw Fitq2xw Fitq2yw
			//print num2str(ckwaveonfig(grabwin(FFTname),Fitq1y))
			//print winname(0,1)
			//print Fitq1y
		if(ckwaveonfig(winname(0,1),Fitq1y)==0)
			appendtograph Fitq1yw vs Fitq1xw
			ModifyGraph mode($Fitq1y)=3,marker($Fitq1y)=8,rgb($Fitq1y)=(0,65535,65535), mrkThick($Fitq1y)=2
		endif
			//if(ckwaveonfig(grabwin(FFTname),Fitq2y)==0)
		if(ckwaveonfig(winname(0,1),Fitq2y)==0)
			appendtograph Fitq2yw vs Fitq2xw
			ModifyGraph mode($Fitq2y)=3,marker($Fitq2y)=8,rgb($Fitq2y)=(0,65535,65535), mrkThick($Fitq2y)=2
		endif

		string Gq1x =name+"_getq1x"
		string Gq1y =name+"_getq1y"
		make/N=1/o $Gq1x
		make/N=1/o $Gq1y
		wave Gq1xw = $Gq1x
		wave Gq1yw = $Gq1y
		if(ckwaveonfig(winname(0,1),Gq1y)==0)
			appendtograph Gq1yw vs Gq1xw
			ModifyGraph mode($Gq1y)=3,marker($Gq1y)=1,rgb($Gq1y)=(0,0,0), mrkThick($Gq1y)=1
		endif

		string Gq2x =name+"_getq2x"
		string Gq2y =name+"_getq2y"
		make/N=1/o $Gq2x
		make/N=1/o $Gq2y
		wave Gq2xw = $Gq2x
		wave Gq2yw = $Gq2y
		if(ckwaveonfig(winname(0,1),Gq2y)==0)
			appendtograph Gq2yw vs Gq2xw
			ModifyGraph mode($Gq2y)=3,marker($Gq2y)=1,rgb($Gq2y)=(0,0,0), mrkThick($Gq2y)=1
		endif
		//edit Gq1xw Gq1yw Gq2xw Gq2yw

		coefiniguerw[0]=coefiniguew[0][0]
		coefiniguerw[1]=coefiniguew[1][0]*180/pi
		coefiniguerw[2]=coefiniguew[2][0]
		coefiniguerw[3]=coefiniguew[3][0]*180/pi
end

//#2_03_01 Extract Shearing: Main called get Q1
Function/Wave GpAarea(nameraw,rangA)
	string nameraw //Name of the layer image
	wave rangA

	string name111 = nameraw+"_FFT_Modula_INTER"
	wave name111w = $name111
	String name1111 = name111+"_f"
	duplicate/o name111w $name1111
	wave name1111w=$name1111
	name1111w=nan;
	CurveFit/Q gauss2D name111w(rangA[0],rangA[1])(rangA[2],rangA[3]) /D=name1111w(rangA[0],rangA[1])(rangA[2],rangA[3]);

	variable xa_G, ya_G, wx,wy
	string W_coef = "W_coef"
	wave W_coefw = $W_coef
	xa_G = W_coefw[2]
	ya_G = W_coefw[4]
	wx = W_coefw[3]
	wy = W_coefw[5]
	String cpickas = nameraw+"_QA"
	make/N=4/o $cpickas
	wave cpicka = $cpickas
	cpicka[0] = xa_G
	cpicka[1] = ya_G
	cpicka[2] = wx
	cpicka[3] = wy
	string Fitq1x =nameraw+"_getq1x"
	string Fitq1y =nameraw+"_getq1y"
	make/N=1/o $Fitq1x
	make/N=1/o $Fitq1y
	wave Fitq1xw = $Fitq1x
	wave Fitq1yw = $Fitq1y
	Fitq1xw[0] = xa_G
	Fitq1yw[0] = ya_G
	if(ckwaveonfig(winname(0,1),Fitq1y)==0)
		appendtograph Fitq1yw vs Fitq1xw
		ModifyGraph mode=3,marker=1,rgb=(65535,65534,49151), mrkThick=1
	endif

	string/G mat3dn_cons
	string hookfftname =grabwinnonew("Zslice_"+mat3dn_cons+"_FFT_Modula")
	if(ckwaveonfig(winname(0,1),Fitq1y)==0)
		appendtograph/W=$hookfftname Fitq1yw vs Fitq1xw
		ModifyGraph/W=$hookfftname mode=3,marker=1,rgb=(65535,65534,49151), mrkThick=1
	endif
	Return cpicka
end

//#2_03_02 Extract Shearing: Main called get Q2
Function/Wave GpBarea(nameraw,rangB)
	string nameraw //Name of the layer image
	wave rangB

	string name111 = nameraw+"_FFT_Modula_INTER"
	wave name111w = $name111
	String name1111 = name111+"_f"
	duplicate/o name111w $name1111
	wave name1111w=$name1111
	name1111w=nan;
	CurveFit/Q gauss2D name111w(rangB[0],rangB[1])(rangB[2],rangB[3]) /D=name1111w(rangB[0],rangB[1])(rangB[2],rangB[3]);

	variable xa_G, ya_G, wx,wy
	string W_coef = "W_coef"
	wave W_coefw = $W_coef
	xa_G = W_coefw[2]
	ya_G = W_coefw[4]
	wx = W_coefw[3]
	wy = W_coefw[5]
	String cpickbs = nameraw+"_QB"
	make/N=4/o $cpickbs
	wave cpickb = $cpickbs
	cpickb[0] = xa_G
	cpickb[1] = ya_G
	cpickb[2] = wx
	cpickb[3] = wy
	//Print "Qb got. Qb = ("+num2str(xa_G)+","+num2str(ya_G)+")"
	//TextBox/C/N=text1/F=0/A=LB/X=0.00/Y=10.00 "Qb got. Qb = ("+num2str(xa_G)+","+num2str(ya_G)+")"
	string Fitq1x =nameraw+"_getq2x"
	string Fitq1y =nameraw+"_getq2y"
	make/N=1/o $Fitq1x
	make/N=1/o $Fitq1y
	wave Fitq1xw = $Fitq1x
	wave Fitq1yw = $Fitq1y
	Fitq1xw[0] = xa_G
	Fitq1yw[0] = ya_G
	if(ckwaveonfig(winname(0,1),Fitq1y)==0)
		appendtograph Fitq1yw vs Fitq1xw
		ModifyGraph mode=3,marker=1,rgb=(65535,65534,49151), mrkThick=1
	endif

	string/G mat3dn_cons
	string hookfftname =grabwinnonew("Zslice_"+mat3dn_cons+"_FFT_Modula")
	if(ckwaveonfig(winname(0,1),Fitq1y)==0)
		appendtograph/W=$hookfftname Fitq1yw vs Fitq1xw
		ModifyGraph/W=$hookfftname mode=3,marker=1,rgb=(65535,65534,49151), mrkThick=1
	endif

	Return cpickb
end

//#2_04_01 Extract Shearing: Main called Interoplate FFT without display
Function ff_3dplotn(name)
	wave name
	func_NaN0(name)
	String FFTout
	FFTout = nameofWave(name) + "_FFT"
	FFT/out=1/WINF=Hanning/DEST=$FFTout cvtcmplx(name)

	Complextorealf1($FFTout,1)
	String FFToutm = FFTout+"_Modula"
	twoDinterpolatexyFFT_3dplotn(FFToutm,10*dimsize($FFTout,0),10*dimsize($FFTout,1))
		String namec
		namec = "c_"+nameofwave(name)
		string FFToutm1 = FFToutm+"1"
		killwaves $FFTout $namec  $FFToutm1 //$FFToutm
end
//#2_04_02 Extract Shearing: Main called Interoplate FFT without display
Function twoDinterpolatexyFFT_3dplotn(name,xpoint,ypoint)
	string name
	variable xpoint
	variable ypoint

	variable i
	variable j
	variable k
	variable sizex, sizey
	string curve1,curve2,curve11,curve22,name1,name2
	wave namew=$name
	sizex=dimsize(namew,0)
	sizey=dimsize(namew,1)
	i=0
	do
		curve1="curve1_"+num2str(i)
		curve11="curve1L_"+num2str(i)

		make/O/N=(sizey) $curve1
		wave curve1w = $curve1

		curve1w[]=namew[i][p]
		interpolate2/n=(ypoint) /t=1/Y=$curve11 $curve1
		killwaves curve1w
		i+=1
	while(i<sizex)
	name1=name+"1"
	make/O/N=(sizex,ypoint) $name1
	wave name1w = $name1
	makematrix2(name1,sizex,ypoint)
	//display;appendimage name1w

	j=0
	do
		curve2="curve2_"+num2str(j)
		curve22="curve2L_"+num2str(j)

		make/O/N=(sizex) $curve2
		wave curve2w = $curve2

		curve2w[]=name1w[p][j]
		interpolate2/n=(xpoint) /t=1/Y=$curve22 $curve2
		killwaves curve2w
		j+=1
	while(j<ypoint)
	name2=name+"_INTER"
	make/O/N=(xpoint,ypoint) $name2
	makematrix3(name2,xpoint,ypoint)
	setscale/I x,dimoffset($name,0),dimoffset($name,0)+dimdelta($name,0)*(dimsize($name,0)-1),""$name2
	setscale/I y,dimoffset($name,1),dimoffset($name,1)+dimdelta($name,1)*(dimsize($name,1)-1),""$name2

	//CheckDisplayed $name2
	//if (V_flag == 1)
	//	print "display;appendimage " + name2+";ModifyGraph width={Plan,1,bottom,left}"
	//else
	//endif
	//killwindow $grabwin2(name2)
	//dilf($name2)
	wavestats/Q $name2
	color3s($name2,30)
	//tilewindows/WINS=winname(0,1)/R/A=(1,1)/w=(29.8,43,63,85)
end


////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Here is the start of 3D FFT player }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function PopMenuProc_FFTmode_3dplot(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_FFTmode_3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29
	String/G FFTWin_3dplot
	variable/G FFTmode_3dplot
	string/G mat3dn_cons
	variable/G zn_cons
	if (popNum == 1) //Magnitude
		FFTmode_3dplot = 3
	endif

	if (popNum == 2) //Phase
		FFTmode_3dplot = 5
	endif

	if (popNum == 3) //Real
		FFTmode_3dplot = 2
	endif

	if (popNum == 4) //Imaginary
		FFTmode_3dplot = nan
	endif

	if (popNum == 5) //Complex
		FFTmode_3dplot = 1
	endif

	variable/G FFTmarque_3dplot
	if (FFTmarque_3dplot == 1)
		DoFFT_3dplot()
	endif
	if (FFTmarque_3dplot == 2)
		DoFFT_3dplot_marquee()
		//string singlespectra = "sgsg_"+mat3dn_cons
		//sumoned(singlespectra,mat3dn_cons,zn_cons)
	endif
End


Function PopMenuProc_FFTwin_3dplot(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_FFTwin_3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29

	string/G mat3dn_cons
	String/G FFTWin_3dplot
	variable/G FFTmode_3dplot
	variable/G zn_cons

	FFTWin_3dplot = popStr

	variable/G FFTmarque_3dplot
	if (FFTmarque_3dplot == 1)
		DoFFT_3dplot()
	endif
	if (FFTmarque_3dplot == 2)
		DoFFT_3dplot_marquee()
		//string singlespectra = "sgsg_"+mat3dn_cons
		//sumoned(singlespectra,mat3dn_cons,zn_cons)
	endif
end
Function ButtonProc_FFTapply_3dplot(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_FFTapply_3dplot","ctrlName="+RQL_S(ctrlName),1) // RQL29

	variable/G FFTmarque_3dplot
	string/G mat3dn_cons
	variable/G zn_cons

	RQL_Event("state","ButtonProc_FFTapply_3dplot","FFTmarque_3dplot="+RQL_N(FFTmarque_3dplot) + ", " + "mat3dn_cons="+RQL_S(mat3dn_cons) + ", " + "zn_cons="+RQL_N(zn_cons),1) // RQL29
	if (FFTmarque_3dplot == 1)
		DoFFT_3dplot()
	endif
	if (FFTmarque_3dplot == 2)
		DoFFT_3dplot_marquee()
		//string singlespectra = "sgsg_"+mat3dn_cons
		//sumoned(singlespectra,mat3dn_cons,zn_cons)
	endif
End



Function DoFFT_3dplot()
	String/G FFTWin_3dplot
	variable/G FFTmode_3dplot

	string/G mat3dn_cons
	wave mat3dw = $mat3dn_cons
	variable/G zn_cons

	variable/G symmode_3dplot
	variable/G GBK2dornot_3dplot
	variable/G GBK2dsigma_3dplot

	//** Auto ordering layer index
		variable zn = zn_cons
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
		Variable xn = (zn == 0), yn = 1 + (zn != 2)
		//print num2str(xn)+" "+num2str(yn)

	string Mode
	RQL_Input("DoFFT_3dplot",mat3dw) // RQL29
	RQL_Event("state","DoFFT_3dplot","cube="+RQL_W(mat3dw) + ", " + "axis="+RQL_N(zn) + ", " + "window="+RQL_S(FFTWin_3dplot) + ", " + "mode="+RQL_N(FFTmode_3dplot) + ", " + "symmode="+RQL_N(symmode_3dplot) + ", " + "GBK2dornot="+RQL_N(GBK2dornot_3dplot) + ", " + "GBK2dsigma="+RQL_N(GBK2dsigma_3dplot),1) // RQL29
	string win

	//Set mode
	if(mod(FFTmode_3dplot,1) == 0)
		Mode = "/OUT="+num2str(FFTmode_3dplot)
	else
		Mode = "/OUT=1"
		//this is for imag mode rewrite
	endif

	//Set window
	if(cmpstr(FFTWin_3dplot,"None") == 0)
		win = ""
	elseif (cmpstr(FFTWin_3dplot,"") == 0)
	else
		win = "imagewindow/o "+FFTWin_3dplot+" FFTslicetemp"
	endif

	make/O/N=(dimsize($mat3dn_cons,xn),dimsize($mat3dn_cons,yn)) FFTslicetemp
	setscale/p x,dimoffset($mat3dn_cons,xn),dimdelta($mat3dn_cons,xn),"",FFTslicetemp
	setscale/p y,dimoffset($mat3dn_cons,yn),dimdelta($mat3dn_cons,yn),"",FFTslicetemp


	string FFT3dmatrix = mat3dn_cons+"_FFT3d"
	variable i,haveData


	string FFTout = "FFTdesttemp"
	string body
	body = "FFT"+Mode+"/DEST=FFTdesttemp cvtcmplx(FFTslicetemp)"

	//print body

	if(zn_cons == 0)
			make/O/N=(dimsize($mat3dn_cons,zn),dimsize($mat3dn_cons,xn),dimsize($mat3dn_cons,yn)) $FFT3dmatrix

			wave FFT3dmatrixw = $FFT3dmatrix

			i=0
			do
				FFTslicetemp[][] = mat3dw[i][p][q]
				WaveStats/Q/M=1 FFTslicetemp
				haveData = V_npnts > 0
				func_naN0(FFTslicetemp)
				execute win
				execute body
				wave FFToutw = $FFTout


				if (GBK2dornot_3dplot == 1)
					FTguassianremover(FFToutw,GBK2dsigma_3dplot)
				endif


				if(mod(FFTmode_3dplot,1) == 0)

					if (dimsize(FFToutw,0) == dimsize(FFToutw,1))
						if (dimdelta(FFToutw,0) == dimdelta(FFToutw,1))

							if (symmode_3dplot == 2)
								D4_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 3)
								Mdiag_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 4)
								Mx_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 5)
								C4_sym_3dplot(FFToutw)
							endif
						endif
					endif

					FFT3dmatrixw[i][][] = haveData ? FFToutw[q][r] : NaN
				else

					Complextoimag(FFToutw)
					if (dimsize(FFToutw,0) == dimsize(FFToutw,1))
						if (dimdelta(FFToutw,0) == dimdelta(FFToutw,1))

							if (symmode_3dplot == 2)
								D4_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 3)
								Mdiag_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 4)
								Mx_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 5)
								C4_sym_3dplot(FFToutw)
							endif
						endif
					endif

					FFT3dmatrixw[i][][] = haveData ? FFToutw[q][r] : NaN
				endif
				i+=1
			while(i<dimsize($mat3dn_cons,zn))
			RQS_SetFFTScale(mat3dw,FFT3dmatrixw,FFToutw,zn,FFTmode_3dplot)
	RQL_Output("DoFFT_3dplot",FFT3dmatrixw) // RQL29
			killwaves FFToutw FFTslicetemp
	endif

	if(zn_cons == 1)
			make/O/N=(dimsize($mat3dn_cons,xn),dimsize($mat3dn_cons,zn),dimsize($mat3dn_cons,yn)) $FFT3dmatrix

			wave FFT3dmatrixw = $FFT3dmatrix

			i=0
			do
				FFTslicetemp[][] = mat3dw[p][i][q]
				WaveStats/Q/M=1 FFTslicetemp
				haveData = V_npnts > 0
				func_naN0(FFTslicetemp)
				execute win
				execute body
				wave FFToutw = $FFTout

				if (GBK2dornot_3dplot == 1)
					FTguassianremover(FFToutw,GBK2dsigma_3dplot)
				endif



				if(mod(FFTmode_3dplot,1) == 0)

					if (dimsize(FFToutw,0) == dimsize(FFToutw,1))
						if (dimdelta(FFToutw,0) == dimdelta(FFToutw,1))

							if (symmode_3dplot == 2)
								D4_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 3)
								Mdiag_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 4)
								Mx_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 5)
								C4_sym_3dplot(FFToutw)
							endif
						endif
					endif

					FFT3dmatrixw[][i][] = haveData ? FFToutw[p][r] : NaN
				else

					Complextoimag(FFToutw)
					if (dimsize(FFToutw,0) == dimsize(FFToutw,1))
						if (dimdelta(FFToutw,0) == dimdelta(FFToutw,1))

							if (symmode_3dplot == 2)
								D4_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 3)
								Mdiag_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 4)
								Mx_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 5)
								C4_sym_3dplot(FFToutw)
							endif
						endif
					endif


					FFT3dmatrixw[][i][] = haveData ? FFToutw[p][r] : NaN
				endif
				i+=1
			while(i<dimsize($mat3dn_cons,zn))
			RQS_SetFFTScale(mat3dw,FFT3dmatrixw,FFToutw,zn,FFTmode_3dplot)
	RQL_Output("DoFFT_3dplot",FFT3dmatrixw) // RQL29
			killwaves FFToutw FFTslicetemp
	endif

	if(zn_cons == 2)
			make/O/N=(dimsize($mat3dn_cons,xn),dimsize($mat3dn_cons,yn),dimsize($mat3dn_cons,zn)) $FFT3dmatrix

			wave FFT3dmatrixw = $FFT3dmatrix

			i=0
			do
				FFTslicetemp[][] = mat3dw[p][q][i]
				WaveStats/Q/M=1 FFTslicetemp
				haveData = V_npnts > 0
				func_naN0(FFTslicetemp)
				execute win
				execute body
				wave FFToutw = $FFTout

				if (GBK2dornot_3dplot == 1)
					FTguassianremover(FFToutw,GBK2dsigma_3dplot)
				endif

				if(mod(FFTmode_3dplot,1) == 0)

					if (dimsize(FFToutw,0) == dimsize(FFToutw,1))
						if (dimdelta(FFToutw,0) == dimdelta(FFToutw,1))

							if (symmode_3dplot == 2)
								D4_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 3)
								Mdiag_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 4)
								Mx_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 5)
								C4_sym_3dplot(FFToutw)
							endif
						endif
					endif

					FFT3dmatrixw[][][i] = haveData ? FFToutw[p][q] : NaN
				else

					Complextoimag(FFToutw)

					if (dimsize(FFToutw,0) == dimsize(FFToutw,1))
						if (dimdelta(FFToutw,0) == dimdelta(FFToutw,1))

							if (symmode_3dplot == 2)
								D4_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 3)
								Mdiag_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 4)
								Mx_sym_3dplot(FFToutw)
							endif

							if (symmode_3dplot == 5)
								C4_sym_3dplot(FFToutw)
							endif
						endif
					endif

					FFT3dmatrixw[][][i] = haveData ? FFToutw[p][q] : NaN
				endif
				i+=1
			while(i<dimsize($mat3dn_cons,zn))
			RQS_SetFFTScale(mat3dw,FFT3dmatrixw,FFToutw,zn,FFTmode_3dplot)
	RQL_Output("DoFFT_3dplot",FFT3dmatrixw) // RQL29
			//killwaves FFToutw FFTslicetemp
	endif

	execute "d3dfft()"
end


Function Complextoimag(name1w)
	wave name1w
	string name
	string name1 = nameOfWave(name1w)

	name=name1+"_Imag"
	make/o/N=(dimsize(name1w,0),dimsize(name1w,1)) $name
	wave namew = $name
	namew=imag(name1w)
	setscale/i x,dimoffset(name1w,0),dimoffset(name1w,0)+dimdelta(name1w,0)*(dimsize(name1w,0)-1),"",namew
	setscale/i y,dimoffset(name1w,1),dimoffset(name1w,1)+dimdelta(name1w,1)*(dimsize(name1w,1)-1),"",namew
	duplicate/o namew name1w
	killwaves namew
end

Proc d3dfft()
	RQL_Event("proc","d3dfft","",1) // RQL29
	string/G mat3dn_cons
	string mat3dn = mat3dn_cons+"_FFT3d"
	string mat3dn_consf = mat3dn
	variable/G zn_cons  //the Energy in which dimension?
	variable/G z_cons
	String/G FFTWin_3dplot
	variable/G FFTmode_3dplot
	variable/G colorratio_consFFT
	//** Auto ordering layer index
		variable zn = zn_cons
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
		Variable xn = (zn == 0), yn = 1 + (zn != 2)
		//print num2str(xn)+" "+num2str(yn)

	//** Scaling the layer to show
		string slicename = "Zslice_"+mat3dn_consf
		make/o/N=(dimsize($mat3dn_consf,xn),dimsize($mat3dn_consf,yn)) $slicename
		setscale/p x,dimoffset($mat3dn_consf,xn),dimdelta($mat3dn_consf,xn),WaveUnits($mat3dn_consf,xn),$slicename
		setscale/p y,dimoffset($mat3dn_consf,yn),dimdelta($mat3dn_consf,yn),WaveUnits($mat3dn_consf,yn),$slicename

		SetScale d,0,0,WaveUnits($mat3dn_consf,-1),$slicename

	//** Generate the average curve
		variable Z_constp=(z_cons-dimoffset($mat3dn_cons,zn_cons))/dimdelta($mat3dn_cons,zn_cons)

		string singlespectra = "sgsg_"+mat3dn_cons+"_FFT3d"
		sumoned(singlespectra,mat3dn_consf,zn)

		string Zpp = "Zpp_"+mat3dn_consf
		make/o/n=(2) $Zpp
		RQS_SpectrumScale($singlespectra,$Zpp)
		$Zpp=z_cons

	//** Generate layer image
		if(zn_cons == 0)
			$slicename[][]=$mat3dn_consf[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			$slicename[][]=$mat3dn_consf[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			$slicename[][]=$mat3dn_consf[p][q][Z_constp]
		endif

	//** Display layer image
		dilf($slicename)

		if (FFTmode_3dplot == 5)
			ModifyImage $slicename ctab= {*,*,VioletOrangeYellow,1}
		else
			color3s_for3dinv($slicename,colorratio_consFFT)
		endif
		modifygraph width=300,height=300
		ModifyGraph width={Plan,1,bottom,left}
		SetAxis bottom dimoffset($slicename,0),dimoffset($slicename,0)+(dimsize($slicename,0)-1)*dimdelta($slicename,0)
		SetAxis left dimoffset($slicename,1),dimoffset($slicename,1)+(dimsize($slicename,1)-1)*dimdelta($slicename,1)

	//** Make subwindow to show average curve
		Dowindow/F $grabwin(slicename)
		ModifyGraph margin(bottom)=144
		variable subn = itemsInList(childWindowList(grabwinnonew(slicename)))
		if (subn == 0)
		else
			killwindow $winname(0,1)+"#G0"
		endif
		Display/HOST=#/W=(0,0.7,1,1)  $singlespectra
		ModifyGraph/W=$(grabwin(slicename)+"#"+stringFromList(0,childWindowList(grabwin(slicename))))  rgb($singlespectra)=(52428,52428,52428)
		appendtoGraph/W=$(grabwin(slicename)+"#"+stringFromList(0,childWindowList(grabwin(slicename))))/VERT $Zpp
		ModifyGraph/W=$(grabwin(slicename)+"#"+stringFromList(0,childWindowList(grabwin(slicename)))) lsize($Zpp)=2,rgb($Zpp)=(0,0,0),nticks(bottom)=10,minor(bottom)=1
		SetActiveSubwindow ##
	//** SetVariable of Layer energy
		SetVariable setvarz_cons win=$grabwin(slicename),title="Z",size={65,14},value=z_cons,proc=SetVarProc_Cons3dplotf
		SetVariable setvarz_cons win=$grabwin(slicename),limits={dimoffset($mat3dn_consf,zn_cons),(dimoffset($mat3dn_consf,zn_cons)+dimdelta($mat3dn_consf,zn_cons)*(dimsize($mat3dn_consf,zn_cons)-1)),dimdelta($mat3dn_consf,zn_cons)}

	//** Knob to launch linecut
		Button launchLinecutf win=$grabwin(slicename),title="Linecut FFT",size={82,14},pos={70,1},fSize=10,proc=ButtonProc_Cons3dplotlcf

	//** Cursor moving sts
		Cursor/W=$grabwin(slicename)/P/I/C=(1,65535,33232)/T=6 A $slicename 0,0
		//ShowInfo
		getsinglestsf($mat3dn_consf,0,0,zn_cons)

		string ssn = "sts_"+mat3dn_consf
		//display $ssn
		appendtoGraph/W=$(grabwin(slicename)+"#"+stringFromList(0,childWindowList(grabwin(slicename))))/R $ssn
		SetWindow $grabwin(slicename) hook(myHook)=myCursorMovedHookf
		UpdateControls_3dpf(slicename, "A", 0,0)

	//** Knob to append Magnitude FFT

		PopupMenu appendtordf win=$grabwin(slicename),value="Remove;Magnitude" ,pos={1,16},bodyWidth=25,title="Append",proc=PopMenuProc_appendimagef

	//** Knob for jump remover
		variable/G jr_3dplot = 1
		PopupMenu jumpremoveon3d win=$grabwin(slicename),value="Jump remover Off;Jump remover On",bodyWidth=110,pos={1,315},proc=PopMenuProc_jumpremover3d
	//** PI NORM
		variable/G pinorm_3dplot = 0
		SetVariable pinorm_3d title="π norm",size={60,14},pos={49,334},value=pinorm_3dplot,proc=SetVarProc_pinorm_3dplot,limits={0,1,1}

	//** Set color scale
		SetVariable setvarz_csfft win=$grabwin(slicename),title="σ",size={65,14},pos={1,75},value=colorratio_consFFT,limits={1,inf,1},proc=SetVarProc_colorratio_consFFT

	//** Norm sts by average curve
		variable/G normfft_3dplot = 1
		PopupMenu stsnormfft win=$grabwin(slicename),value="Norm Off;Norm On",bodyWidth=110,pos={113,315},proc=PopMenuProc_stsnormfft


		Button sumZ win=$grabwin(slicename),title="Sum(E)",pos={2,92},size={50,14},fSize=10,proc=ButtonProc_SumlayerFFT3Dc
		Button sumZ win=$grabwin(slicename),userData(rqStack)=GetWavesDataFolder($mat3dn_consf,2)
	//** Tile window
		tilewindows/Wins=grabwin(slicename)/R/w=(56.5,0,83,85)/A=(1,1)
		tilewindows/Wins=grabwin("Zslice_"+mat3dn_cons)/R/w=(3,0,83,85)/A=(1,1)
		//Dowindow/F $grabwin(slicename)
end

Function PopMenuProc_stsnormfft(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_stsnormfft","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29
	variable/G jr_3dplot
	variable/G normfft_3dplot

	normfft_3dplot = popNum

	string/G mat3dn_cons
	string mat3dn = mat3dn_cons+"_FFT3d"
	string mat3dn_consf = mat3dn
	variable/G zn_cons  //the Energy in which dimension?
	variable/G z_cons
	getsinglestsf($mat3dn_consf,pcsr(A),qcsr(A),zn_cons)
end


Function SetVarProc_pinorm_3dplot(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_pinorm_3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29

	variable/G pinorm_3dplot

	variable/G jr_3dplot

	string/G mat3dn_cons
	string mat3dn = mat3dn_cons+"_FFT3d"
	string mat3dn_consf = mat3dn
	variable/G zn_cons  //the Energy in which dimension?
	variable/G z_cons
	getsinglestsf($mat3dn_consf,pcsr(A),qcsr(A),zn_cons)
end
//
Function PopMenuProc_jumpremover3d(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_jumpremover3d","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29
	variable/G jr_3dplot
	jr_3dplot = popNum

	string/G mat3dn_cons
	string mat3dn = mat3dn_cons+"_FFT3d"
	string mat3dn_consf = mat3dn
	variable/G zn_cons  //the Energy in which dimension?
	variable/G z_cons
	getsinglestsf($mat3dn_consf,pcsr(A),qcsr(A),zn_cons)
end

Function getsinglestsf(name,pp,qq,zn)
	wave name
	variable pp
	variable qq
	variable zn
	//** Auto ordering layer index
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
		//print num2str(xn)+" "+num2str(yn)
	string ssn = "sts_"+nameofwave(name)
	make/N=(dimsize(name,zn))/O $ssn
	setscale/p x,dimoffset(name,zn),dimdelta(name,zn),"",$ssn
	wave ssnw = $ssn
	//** Generate sts
		if(zn == 0)
			ssnw[] = name[p][pp][qq]
		endif
		if(zn == 1)
			ssnw[] = name[pp][p][qq]
		endif
		if(zn == 2)
			ssnw[] = name[pp][qq][p]
		endif
	//**
	variable/G jr_3dplot

	if(jr_3dplot == 2)
		autoremovejump1D(ssnw,2,2*pi,1.2*pi)
	endif
	variable/G pinorm_3dplot
	if (	pinorm_3dplot == 1)
		ssnw/=pi
		wavestats/Q ssnw
		ssnw-=V_min
		//Label/W=$grabwinchild() right "\\Z16 θ (π)"
	endif

	variable/G normfft_3dplot
//	string/G mat3dn_cons
//	string singlespectra = "sgsg_"+mat3dn_cons+"_FFT3d"
	String singlespectra="sgsg_"+NameOfWave(name)
	wave singlespectraw = $singlespectra
	if(normfft_3dplot == 2)
		ssnw/=singlespectraw
	endif


end
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Dsiplay 3D matrix by selected layer:control function }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function SetVarProc_Cons3dplotf(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_Cons3dplotf","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29

	string/G mat3dn_cons
	string mat3dn = mat3dn_cons+"_FFT3d"
	string mat3dn_consf = mat3dn
	variable/G zn_cons  //the Energy in which dimension?
	variable/G z_cons

	Cons3dplotc()
	Cons3dplotcf()

End

////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Update layer }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function Cons3dplotcf()

	string/G mat3dn_cons
	string mat3dn = mat3dn_cons+"_FFT3d"
	string mat3dn_consf = mat3dn
	variable/G zn_cons  //the Energy in which dimension?
	variable/G z_cons

	variable/G colorratio_consFFT
	variable/G FFTmode_3dplot
	wave mat3dnw = $mat3dn_consf
	variable Z_constp=(z_cons-dimoffset(mat3dnw,zn_cons))/dimdelta(mat3dnw,zn_cons)


	string slicename = "Zslice_"+mat3dn_consf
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

	if (FFTmode_3dplot == 5)
		ModifyImage $slicename ctab= {*,*,VioletOrangeYellow,0}
	else
		color3s_for3dinv($slicename,colorratio_consFFT)
	endif




	//** Indicative line
	string Zpp = "Zpp_"+mat3dn_consf
	wave zppw = $zpp
	Zppw=z_cons
end
/////////////////////////////////////////////////////////////////////////////////////////////////
Function myCursorMovedHookf(s)
	STRUCT WMWinHookStruct &s
	Variable statusCode= 0
	strswitch( s.eventName )
		case "cursormoved":
			// see "Members of WMWinHookStruct Used with cursormoved Code"
			UpdateControls_3dpf(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)
			UpdateControls_3dp(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)
			break
	endswitch
	return statusCode
End

Function UpdateControls_3dpf(traceName, cursorName, pointNumber, yPointNumber)
	String traceName, cursorName
	Variable pointNumber,yPointNumber
//	string/G mat3dn_cons
//	variable/G zn_cons
    String mat3dn_cons=RQS_CursorGrid(traceName)
    if (!strlen(mat3dn_cons))
        return 0
    endif
    Wave/Z grid=$mat3dn_cons
    if (!WaveExists(grid))
        return 0
    endif
    Variable zn_cons=RQS_LayerAxis(grid)
    if (zn_cons<0 || numtype(pointNumber+yPointNumber) || pointNumber<0 || yPointNumber<0)
        return 0
    endif
    if (pointNumber>=DimSize(grid,(zn_cons == 0)) || yPointNumber>=DimSize(grid,1+(zn_cons != 2)))
        return 0
    endif
	variable/G pointNumberx_3dp = pointNumber
	variable/G PointNumbery_3dp = yPointNumber

//	string/G mat3dn_cons
	string mat3dn = mat3dn_cons+"_FFT3d"
	string mat3dn_consf = mat3dn
//	variable/G zn_cons  //the Energy in which dimension?
	variable/G z_cons
    Wave/Z pairspec=$mat3dn_consf
    if (!WaveExists(pairspec))
        return 0
    endif
	getsinglestsf($mat3dn_consf,pointNumber,yPointNumber,zn_cons)

	//Update the FFT cursor if displayed
		string fftslice = "Zslice_"+mat3dn_cons
		wave fftslicew = $fftslice

		if (waveexists(fftslicew) == 0)
		else
			checkDisplayed/W=$grabwinnonew(fftslice) fftslicew
			if (V_flag == 1)
				Cursor/W=$grabwin(fftslice)/P/I/C=(1,65535,33232)/T=6 A $fftslice pointNumberx_3dp,PointNumbery_3dp
			endif
		endif
End


Function PopMenuProc_appendimagef(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_appendimagef","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29

	string/G mat3dn_cons
	string mat3dn = mat3dn_cons+"_FFT_Modula"
	string mat3dn_consf = mat3dn
	variable/G zn_cons  //the Energy in which dimension?
	variable/G z_cons

	string slicename = "Zslice_"+mat3dn_consf
	string Tr = slicename

	string listcheck = wavelist("*",";","Win:"+grabwinnonew(slicename))+"1"
	//print listcheck
	string W_coef = "W_coef"
	variable lc,lh
	variable sigma

	if (popNum == 1)
		if (cmpstr(StringByKey(tr,listcheck,";"),"") == 1)
			removeimage $Tr
		endif
	endif
	if (popNum == 2)

		if (cmpstr(StringByKey(tr,listcheck,";"),"") == 1)
			removeimage $Tr
		endif
		Appendimage $Tr
		gethistgram_npcolor(Tr)
		wave W_coefw = $W_coef
		sigma = sqrt(2)*W_coefw[3]

		wavestats/Q $Tr
		if (W_coefw[2]-0.5*30*sigma >V_min)
			lc = W_coefw[2]-0.5*30*sigma
		else
			lc =V_min
		endif
		if (W_coefw[2]+0.5*30*sigma < V_max)
			lh = W_coefw[2]+0.5*30*sigma
		else
			lh =V_max
		endif

		ModifyImage $Tr ctab= {lc,lh,VioletOrangeYellow,0}
	endif
//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif

end

Function/s grabwin_sfft(name)
	string name
 	string fulllist = WinList("*", ";","WIN:1")
	string nn,waveong,cmdn,out
	out = ""
	variable i
	for(i=0; i<itemsinlist(fulllist); i +=1)
        nn= stringfromlist(i, fulllist)
        cmdn="WIN:"+nn
        waveong = stringfromlist(0,WaveList("*", ";",cmdn))  //Only detect the first element.
        if (CmpStr(name,waveong) == 0)
        	out = nn
        else
        endif
    endfor

    if (cmpstr(out,"") == 0)
    	if (exists(name) == 1)
    		wave namew = $name

    		di(namew)

    		out = winname(0,1)
			tilewindows/Wins=winname(0,1)/R/w=(55.5,0,83,40)/A=(1,1)
			Dowindow/F $winname(1,1)
    	endif
    endif
    Return out
end


////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Launch arbitary Linecut extraction }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_Cons3dplotlcf(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Cons3dplotlcf","ctrlName="+RQL_S(ctrlName),1) // RQL29
	string/G mat3dn_cons

	RQL_Event("state","ButtonProc_Cons3dplotlcf","mat3dn_cons="+RQL_S(mat3dn_cons),1) // RQL29
	string mat3dn_consf = mat3dn_cons+"_FFT3d"


	variable/G zn_cons
	RQL_Event("state","ButtonProc_Cons3dplotlcf","zn_cons="+RQL_N(zn_cons),1) // RQL29
	string slicename = "Zslice_"+mat3dn_consf

	variable/G angle_3dplot=0
	variable/G addY_3dplot=0
	variable/G addX_3dplot=0
	variable/G normornot_3dplot =1
	variable/G smornot_3dplot =0

	//** Auto ordering layer index
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn_cons)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum

	//** append H indicating line (Blue)
		variable qqs,qqe,pps,ppe,xxs,xxe,yys,yye
		variable Nx,Ny,Nz
		Nx = dimsize($mat3dn_consf,xn)
		Ny = dimsize($mat3dn_consf,yn)
		Nz = dimsize($mat3dn_consf,zn_cons)
		pps=findstartppf(mat3dn_consf,angle_3dplot,zn_cons,addY_3dplot)
		ppe=findendppf(mat3dn_consf,angle_3dplot,zn_cons,addY_3dplot)
		xxs = dimoffset($mat3dn_consf,xn)+pps*dimdelta($mat3dn_consf,xn)
		xxe = dimoffset($mat3dn_consf,xn)+ppe*dimdelta($mat3dn_consf,xn)
		qqs = round(tan(angle_3dplot*pi/180)*(pps-round(Nx/2))+round(Ny/2)+addY_3dplot)
		qqe = round(tan(angle_3dplot*pi/180)*(ppe-round(Nx/2))+round(Ny/2)+addY_3dplot)
		yys = dimoffset($mat3dn_consf,yn)+qqs*dimdelta($mat3dn_consf,yn)
		yye = dimoffset($mat3dn_consf,yn)+qqe*dimdelta($mat3dn_consf,yn)

		string linetest="linetest_"+mat3dn_consf
		make/N=2/o $linetest
		wave linetestw =$linetest
		linetestw={yys,yye}
		setscale/I x, xxs,xxe,"",linetestw
		appendtograph/W=$grabwin(slicename) linetestw
		ModifyGraph/W=$grabwin(slicename) lsize($linetest)=2,rgb($linetest)=(0,0,65535)

	//** append V indicating line (Green)**************
		variable qqsv,qqev,ppsv,ppev,xxsv,xxev,yysv,yyev
		qqsv=findstartqqf(mat3dn_consf,angle_3dplot,zn_cons,addX_3dplot)
		qqev=findendqqf(mat3dn_consf,angle_3dplot,zn_cons,addX_3dplot)
		yysv = dimoffset($mat3dn_consf,yn)+qqsv*dimdelta($mat3dn_consf,yn)
		yyev = dimoffset($mat3dn_consf,yn)+qqev*dimdelta($mat3dn_consf,yn)
		ppsv = round(tan(-angle_3dplot*pi/180)*(qqsv-round(Ny/2))+round(Nx/2)+addX_3dplot)
		ppev = round(tan(-angle_3dplot*pi/180)*(qqev-round(Ny/2))+round(Nx/2)+addX_3dplot)
		xxsv = dimoffset($mat3dn_consf,xn)+ppsv*dimdelta($mat3dn_consf,xn)
		xxev = dimoffset($mat3dn_consf,xn)+ppev*dimdelta($mat3dn_consf,xn)

		string linetestv="linetestv_"+mat3dn_consf
		make/N=2/o $linetestv
		wave linetestvw = $linetestv
		linetestvw={yysv,yyev}
		if(abs(angle_3dplot) < 0.1)
			if(addX_3dplot ==0)
				setscale/I x, 0,0.0000001,"",linetestvw
			else
				setscale/I x, xxsv,1.0000001*xxsv,"",linetestvw
			endif
		else
			setscale/I x, xxsv,xxev,"",linetestvw
		endif
		appendtograph/W=$grabwin(slicename) linetestvw
		ModifyGraph/W=$grabwin(slicename) lsize($linetestv)=2,rgb($linetestv)=(16385,65535,41303)

	//**SetVar of Rotation
		SetVariable setvarangle win=$grabwin(slicename),title="Rotate",size={65,14},value=angle_3dplot,proc=SetVarProc_rotate3dplotf,pos={159,1}
		SetVariable setvarangle win=$grabwin(slicename),limits={-89,89,1}

	//**SetVar of AddY [set the Yrange(angel) by auto search]
		SetVariable setaddY win=$grabwin(slicename),title="LH",size={65,14},value=addY_3dplot,proc=SetVarProc_addY3dplotf,pos={225,1}
		duplicate/o findrangeforangle_LHf(mat3dn_consf,angle_3dplot,zn_cons) rotateYlimit
		SetVariable setaddY win=$grabwin(slicename),limits={rotateYlimit[0],rotateYlimit[1],1}

	//**SetVar of AddX [set the Xrange(angel) by auto search]
		SetVariable setaddX win=$grabwin(slicename),title="LV",size={65,14},value=addX_3dplot,proc=SetVarProc_addX3dplotf,pos={292,1}
		duplicate/o findrangeforangle_LVf(mat3dn_consf,angle_3dplot,zn_cons) rotateXlimit
		SetVariable setaddX win=$grabwin(slicename),limits={rotateXlimit[0],rotateXlimit[1],1}

	//**Extract LinecutH and make graph
		anglelinecutHf(mat3dn_consf,angle_3dplot,zn_cons,addY_3dplot,normornot_3dplot,smornot_3dplot)
		string linecutH = "LH_"+mat3dn_consf
		di($linecutH)
		variable/G FFTmode_3dplot
	RQL_Event("state","ButtonProc_Cons3dplotlcf","FFTmode_3dplot="+RQL_N(FFTmode_3dplot),1) // RQL29
		if (FFTmode_3dplot == 5)
			ModifyImage $linecutH ctab= {*,*,VioletOrangeYellow,1}
		else
			color3s_for3dFFT($linecutH,30)
		endif
		Modifygraph/W=$grabwinnonew(linecutH) width=400, height=200
		Label left "\\Z16\\F'times'\\f02E - E\\BF\\f00\\M\\F'times'\\Z16 (meV)"
		Label bottom "\\Z16\\f02k\\f00 (2π Å\\S\\Z10-1\\M\\Z16)"

		ModifyGraph/W=$grabwinnonew(linecutH) axThick=3,axRGB=(0,0,65535),tlblRGB=(0,0,65535),alblRGB=(0,0,65535)
		tilewindows/WINS=grabwinnonew(linecutH)/R/w=(56,34,100,100)/A=(1,1)
		//Modifygraph/W=$grabwinnonew(linecutH) width=0, height=0
		//slicesMDC($linecutH)

	//**Extract LinecutV and make graph
		anglelinecutVf(mat3dn_consf,angle_3dplot,zn_cons,addX_3dplot,normornot_3dplot,smornot_3dplot)
		string linecutV = "LV_"+mat3dn_consf
		di($linecutV)
		if (FFTmode_3dplot == 5)
			ModifyImage $linecutV ctab= {*,*,VioletOrangeYellow,1}
		else
			color3s_for3dFFT($linecutV,30)
		endif
		Modifygraph/W=$grabwinnonew(linecutV) width=400, height=200
		Label left "\\Z16\\F'times'\\f02E - E\\BF\\f00\\M\\F'times'\\Z16 (meV)"
		Label bottom "\\Z16\\f02k\\f00 (2π Å\\S\\Z10-1\\M\\Z16)"

		ModifyGraph/W=$grabwinnonew(linecutV) axThick=3,axRGB=(16385,65535,41303),tlblRGB=(16385,65535,41303),alblRGB=(16385,65535,41303)
		tilewindows/WINS=grabwinnonew(linecutV)/R/w=(56,0,100,30)/A=(1,1)



	//** Control of Advanced Modes
		popupmenu popselectmode3d win=$grabwin(slicename), pos={1,36},bodyWidth=65,proc=PopMenuProc_selmode3dplotf,value="2Point;FreeHand;Circular",bodyWidth=68
		Button Bfreehandprofile3d win=$grabwin(slicename), title="Go",proc=ButtonProc_L3dplotdof,size={30,15},fSize=11,pos={35,56}


	//** Tile window
		//tilewindows/WINS=WinList("*", ";","WIN:1")/R/w=(3,0,92,100)/A=(2,4)


end


////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//** INTERACTING FUNCTIONAL: Control Function
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////

////////////////////////////////////////////////////////////////////////////////////////////////////////////
//##01
//** Control Function:Change addY,
//** Call to change LinecutH and change the indicative line
Function SetVarProc_addY3dplotf(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_addY3dplotf","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot

	string mat3dn_consf = mat3dn_cons+"_FFT3d"


	anglelinecutHf(mat3dn_consf,angle_3dplot,zn_cons,addY_3dplot,normornot_3dplot,smornot_3dplot)
	angleline_3dpf()
	//string linecutH = "LH_"+mat3dn_consf
	//slicesMDC($linecutH)
end
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//##02
//** Control Function:Change addX,
//** Call to change LinecutH and change the indicative line
Function SetVarProc_addX3dplotf(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_addX3dplotf","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot

	string mat3dn_consf= mat3dn_cons+"_FFT3d"

	anglelinecutVf(mat3dn_consf,angle_3dplot,zn_cons,addX_3dplot,normornot_3dplot,smornot_3dplot)
	angleline_3dpf()
	//string linecutH = "LH_"+mat3dn_consf
	//slicesMDC($linecutH)
end

////////////////////////////////////////////////////////////////////////////////////////////////////////////
//##03
//** Control Function:Change Rotation,
//** Call to change LinecutH, LinecutV and change the indicative line, and Setvariable range setaddX/setaddY
Function SetVarProc_rotate3dplotf(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_rotate3dplotf","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot
	variable/G normornot_3dplot
	variable/G smornot_3dplot

	string mat3dn_consf= mat3dn_cons+"_FFT3d"

	string slicename = "Zslice_"+mat3dn_consf

	//Update Linecut
		anglelinecutHf(mat3dn_consf,angle_3dplot,zn_cons,addY_3dplot,normornot_3dplot,smornot_3dplot)
		anglelinecutVf(mat3dn_consf,angle_3dplot,zn_cons,addX_3dplot,normornot_3dplot,smornot_3dplot)

	//Update indicative line
		angleline_3dpf()

	//Reset the range for addY
		duplicate/o findrangeforangle_LHf(mat3dn_consf,angle_3dplot,zn_cons) rotateYlimit
		SetVariable setaddY win=$grabwin(slicename),limits={rotateYlimit[0],rotateYlimit[1],1}

	//Reset the range for addX
		duplicate/o findrangeforangle_LVf(mat3dn_consf,angle_3dplot,zn_cons) rotateXlimit
		SetVariable setaddX win=$grabwin(slicename),limits={rotateXlimit[0],rotateXlimit[1],1}

		//string linecutH = "LH_"+mat3dn_consf
		//slicesMDC($linecutH)
end


////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//** INTERACTING FUNCTIONAL: Update indicative lines
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
Function angleline_3dpf()
	string/G mat3dn_cons
	variable/G zn_cons

	string mat3dn_consf= mat3dn_cons+"_FFT3d"

	string slicename = "Zslice_"+mat3dn_consf

	variable/G angle_3dplot
	variable/G addY_3dplot
	variable/G addX_3dplot

	//** Auto ordering layer index
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn_cons)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum

	//** The part for horizental line (blue)
		variable qqs,qqe,pps,ppe,xxs,xxe,yys,yye
		variable Nx,Ny,Nz
		Nx = dimsize($mat3dn_consf,xn)
		Ny = dimsize($mat3dn_consf,yn)
		Nz = dimsize($mat3dn_consf,zn_cons)
		pps=findstartppf(mat3dn_consf,angle_3dplot,zn_cons,addY_3dplot)
		ppe=findendppf(mat3dn_consf,angle_3dplot,zn_cons,addY_3dplot)
		xxs = dimoffset($mat3dn_consf,xn)+pps*dimdelta($mat3dn_consf,xn)
		xxe = dimoffset($mat3dn_consf,xn)+ppe*dimdelta($mat3dn_consf,xn)
		qqs = round(tan(angle_3dplot*pi/180)*(pps-round(Nx/2))+round(Ny/2)+addY_3dplot)
		qqe = round(tan(angle_3dplot*pi/180)*(ppe-round(Nx/2))+round(Ny/2)+addY_3dplot)
		yys = dimoffset($mat3dn_consf,yn)+qqs*dimdelta($mat3dn_consf,yn)
		yye = dimoffset($mat3dn_consf,yn)+qqe*dimdelta($mat3dn_consf,yn)

		string linetest="linetest_"+mat3dn_consf
		wave linetestw = $linetest
		//make/N=2/o linetest
		linetestw={yys,yye}
		setscale/I x, xxs,xxe,"",linetestw

	//** The part for vertical line (white)
		variable qqsv,qqev,ppsv,ppev,xxsv,xxev,yysv,yyev
		qqsv=findstartqqf(mat3dn_consf,angle_3dplot,zn_cons,addX_3dplot)
		qqev=findendqqf(mat3dn_consf,angle_3dplot,zn_cons,addX_3dplot)
		yysv = dimoffset($mat3dn_consf,yn)+qqsv*dimdelta($mat3dn_consf,yn)
		yyev = dimoffset($mat3dn_consf,yn)+qqev*dimdelta($mat3dn_consf,yn)
		ppsv = round(tan(-angle_3dplot*pi/180)*(qqsv-round(Ny/2))+round(Nx/2)+addX_3dplot)
		ppev = round(tan(-angle_3dplot*pi/180)*(qqev-round(Ny/2))+round(Nx/2)+addX_3dplot)
		xxsv = dimoffset($mat3dn_consf,xn)+ppsv*dimdelta($mat3dn_consf,xn)
		xxev = dimoffset($mat3dn_consf,xn)+ppev*dimdelta($mat3dn_consf,xn)

		string linetestv="linetestv_"+mat3dn_consf
		wave linetestvw = $linetestv
		//make/N=2/o linetest
		linetestvw={yysv,yyev}
		if(abs(angle_3dplot) < 0.1)
			if (addX_3dplot == 0)
				setscale/I x, xxsv,0.0000001,"",linetestvw
			else
				setscale/I x, xxsv,1.0000001*xxsv,"",linetestvw
			endif
		else
			setscale/I x, xxsv,xxev,"",linetestvw
		endif
end



////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//** INTERACTING FUNCTIONAL: Extract rotated Horizental Linecut
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//%%%%%%%%%%%%** get rotated H-linecut, addY here is counted from center.
//%%%%%%%%%%%%** H-linecut can move in Y direction, addY is DQ(Int)
////////////////////////////////////////////////////////////////////////////////////////////////////////////

//*****************************************************
//## 01
//** Main Function
Function anglelinecutHf(mat,angle,Zn,addY,normornot,smornot)
	String mat
	variable angle
	variable Zn
	variable addY
	variable normornot
	variable smornot
	//** Auto ordering layer index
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

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)
		variable pp, qq

	//** Determine Limit for Assignment Loop
		variable qqs,qqe,pps,ppe,xxs,xxe,yys,yye  //** qq = tan(angle*pi/180)*(pp-round(Nx/2))+round(Ny/2)+addY

		//** Determine the First and Last P when extracting the rotated Linecut
			pps=findstartppf(mat,angle,Zn,addY) //** First P at certain Rotation[angle] and shift[addY]
			ppe=findendppf(mat,angle,Zn,addY)   //** Last P at certain Rotation[angle] and shift[addY]

		//** Calculate Q and X, Y
			xxs = dimoffset(matw,xn)+pps*dimdelta(matw,xn)
			xxe = dimoffset(matw,xn)+ppe*dimdelta(matw,xn)
			qqs = round(tan(angle*pi/180)*(pps-round(Nx/2))+round(Ny/2)+addY)
			qqe = round(tan(angle*pi/180)*(ppe-round(Nx/2))+round(Ny/2)+addY)
			yys = dimoffset(matw,yn)+qqs*dimdelta(matw,yn)
			yye = dimoffset(matw,yn)+qqe*dimdelta(matw,yn)

		//** Calculate Linecut Scale
			variable len = sqrt((xxe-xxs)^2+(yye-yys)^2)
			string linecutH = "LH_"+mat
			//make/N=(Nz,(ppe-pps+1))/o $linecutH
			make/N=((ppe-pps+1),Nz)/o $linecutH
			wave linecutHw = $linecutH
			setscale/p y,dimoffset(matw,zn),dimdelta(matw,zn),"",linecutHw
			setscale/i x,xxs,xxs+len,"",linecutHw
	//** Extract value from 3D matrix
		//** The value assignment loop is runing along P
		variable i
		i=0
		pp=pps
		do
			qq= round(tan(angle*pi/180)*(pp-round(Nx/2))+round(Ny/2)+addY) //[Formula of Rotated HLine]
			//linecutHw[][i] = matw[pp][qq][p]
			if(zn == 0)
				linecutHw[i][] = matw[q][pp][qq]
			endif
			if(zn == 1)
				linecutHw[i][] = matw[pp][q][qq]
			endif
			if(zn == 2)
				linecutHw[i][] = matw[pp][qq][q]
			endif
			pp+=1
			i+=1
		while(pp < ppe+1)
		//di(linecutHw)

	//** Shift the zero for FFT linecut
	string slicename = "Zslice_"+mat
	wave slicenamew = $slicename
	variable kk = (yys-yye)/(xxs-xxe)
	variable bb = yys-kk*xxs
	variable zx,zy
	zx = -(bb*kk)/(kk^2+1)
	zy = bb/(kk^2+1)
	variable zp,zq
	zp = round((zx-dimoffset(slicenamew,0))/dimdelta(slicenamew,0))
	zq = round((zy-dimoffset(slicenamew,1))/dimdelta(slicenamew,1))
	variable dimoff = dimoffset(linecutHw,0)
	variable dimdel = dimdelta(linecutHw,0)
	variable correcteddimoffset = -(zp-pps)*dimdel
	setscale/p x,correcteddimoffset,dimdel,"",linecutHw
end

//*****************************************************
//## 02
//** Determine the First P for assignment loop
Function findstartppf(mat,angle,Zn,addY)
	String mat
	variable angle
	variable Zn
	variable addY

	//** Auto ordering layer index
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

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)

	//** Search for the Start P
		variable pp, qq,pps
		variable i
		pps=nan
		i=0 //## Search from the smallest P [i.e. 0], calculate when Q is in range, that position is pps
		do
			qq = tan(angle*pi/180)*(i-round(Nx/2))+round(Ny/2)+addY //[Formula of Rotated HLine]
			//print qq
			if(round(qq) >= 0 && round(qq) <= Ny-1 ) //** condition of Q in range
				pps = i
				break
			endif
			i+=1
		while(i < Nx)
		return pps
end

//*****************************************************
//## 03
//** Determine the Last P for assignment loop
Function findendppf(mat,angle,Zn,addY)
	String mat
	variable angle
	variable Zn
	variable addY

	//** Auto ordering layer index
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

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)

	//** Search for the End P
		variable pp, qq,ppe
		variable i
		ppe=nan
		i=Nx-1 //## Search from the largest P, calculate when Q is in range, that position is ppe
		do
			qq = tan(angle*pi/180)*(i-round(Nx/2))+round(Ny/2)+addY //[Formula of Rotated HLine]
				//print qq
			if(round(qq) <= Ny-1 && round(qq) >= 0) //** condition of Q in range
				ppe = i
				break
			endif
			i-=1
		while(i >= 0)
		return ppe
end

//*****************************************************
//## 04
//** Find the addY Range for rotated H-Linecut
Function/Wave findrangeforangle_LHf(mat,angle,Zn)
	String mat
	variable angle
	variable Zn

	//** Auto ordering layer index
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum

	//** Search for high limit
		variable addY, addYmax, addYmin,body
		addY =0
		do
			body = mod(Round(findendppf(mat,angle,Zn,addY)),1)
			if (body != 0)
				addYmax = addY-1
				break
			endif
			addY+=1
		while(addY < 3*dimsize($mat,yn))

	//** Search for low limit
		addY =0
		do
			body = mod(Round(findendppf(mat,angle,Zn,addY)),1)
			if (body != 0)
				addYmin = addY+1
				break
			endif
			addY-=1
		while(addY >  -3*dimsize($mat,yn))

	//** Return the limit wave
		make/N=2/o Hcut_Vrange
		//print addYmin
		//print addYmax
		Hcut_Vrange={addYmin,addYmax}
		return Hcut_Vrange
end

////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//** INTERACTING FUNCTIONAL: Extract rotated Vertical Linecut
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//%%%%%%%%%%%%** get rotated V-linecut, addX here is counted from center.
//%%%%%%%%%%%%** V-linecut can move in X direction, addX is DP(Int)
////////////////////////////////////////////////////////////////////////////////////////////////////////////

//*****************************************************
//## 01
//** Main Function
Function anglelinecutVf(mat,angle,Zn,addX,normornot,smornot)
	String mat
	variable angle
	variable Zn
	variable addX
	variable normornot
	variable smornot
	//** Auto ordering layer index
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

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)
		variable pp, qq

	//** Determine Limit for Assignment Loop
		//## Play with vertical Line
		//## Logistically, we swap P and Q
		//## that mean, set Q as independent variable
		//## and check P the dependent variable

		//** Determine the First and Last Q for value assignment loop
			variable qqs,qqe,pps,ppe,xxs,xxe,yys,yye //pp = tan(angle*pi/180)*(qq-round(Ny/2))+round(Nx/2)+addX
			qqs=findstartqqf(mat,angle,Zn,addX) //First Q
			qqe=findendqqf(mat,angle,Zn,addX)   //Last Q

		//** Calculate P and X, Y
			yys = dimoffset(matw,yn)+qqs*dimdelta(matw,yn)
			yye = dimoffset(matw,yn)+qqe*dimdelta(matw,yn)
			pps = tan(-angle*pi/180)*(qqs-round(Ny/2))+round(Nx/2)+addX
			ppe = tan(-angle*pi/180)*(qqe-round(Ny/2))+round(Nx/2)+addX
			xxs = dimoffset(matw,xn)+pps*dimdelta(matw,xn)
			xxe = dimoffset(matw,xn)+ppe*dimdelta(matw,xn)


		//** Calculate linecut scale
			variable len = sqrt((xxe-xxs)^2+(yye-yys)^2)
			string linecutV = "LV_"+mat
			make/N=((qqe-qqs+1),Nz)/o $linecutV
			wave linecutVw = $linecutV
			setscale/p y,dimoffset(matw,zn),dimdelta(matw,zn),"",linecutVw
			setscale/i x,yys,yys+len,"",linecutVw

	//** Extract value from 3D matrix
		//** The value assignment loop is runing along Q
		variable i
		i=0
		qq=qqs
		do
			//qq= round(tan(-angle*pi/180)*(pp-round(Nx/2))+round(Ny/2)+addY)
			pp = round(tan(-angle*pi/180)*(qq-round(Ny/2))+round(Nx/2)+addX) //[Formula of Rotated VLine]

			//linecutHw[][i] = matw[pp][qq][p]

			if(zn == 0)
				linecutVw[i][] = matw[q][pp][qq]
			endif
			if(zn == 1)
				linecutVw[i][] = matw[pp][q][qq]
			endif
			if(zn == 2)
				linecutVw[i][] = matw[pp][qq][q]
			endif
			qq+=1
			i+=1
		while(qq < qqe+1)
		//di(linecutHw)



	//** Shift the zero for FFT linecut
	string slicename = "Zslice_"+mat
	wave slicenamew = $slicename
	variable kk = (xxs-xxe)/(yys-yye)
	variable bb = xxs-kk*yys
	variable zx,zy
	zy = -(bb*kk)/(kk^2+1)
	zx = bb/(kk^2+1)
	variable zp,zq
	zp = round((zx-dimoffset(slicenamew,0))/dimdelta(slicenamew,0))
	zq = round((zy-dimoffset(slicenamew,1))/dimdelta(slicenamew,1))
	variable dimoff = dimoffset(linecutVw,0)
	variable dimdel = dimdelta(linecutVw,0)

	variable correcteddimoffset = -(zq-qqs)*dimdel
	setscale/p x,correcteddimoffset,dimdel,"",linecutVw
	//** Shift the zero for FFT linecut
	//string slicename = "Zslice_"+mat
	//wave slicenamew = $slicename
	//variable kk = (xxs-xxe)/(yys-yye)
	//variable bb = xxs-kk*yys
	//variable zx,zy
	//zy = -(bb*kk)/(kk^2+1)
	//zx = bb/(kk^2+1)
	//variable zp,zq
	//zp = round((zx-dimoffset(slicenamew,0))/dimdelta(slicenamew,0))
	//zq = round((zy-dimoffset(slicenamew,1))/dimdelta(slicenamew,1))

	//correcteddimoffset + dimdelta(linecutHw,0)*zp = 0
	//variable correcteddimoffset = -dimdelta(slicenamew,1)*zq
	//setscale/p x,correcteddimoffset,dimdelta(slicenamew,1),"",linecutVw

end

//*****************************************************
//## 02
//** Determine the First Q for assignment loop
Function findstartqqf(mat,angle,Zn,addX)
	String mat
	variable angle
	variable Zn
	variable addX

	//** Auto ordering layer index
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

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)

	//** Search for the Start Q
		variable pp, qq,qqs
		variable i
		qqs=nan
		i=0 //## Search from the smallest Q [i.e. 0], calculate when P is in range, that position is pps
		do
			pp = tan(-angle*pi/180)*(i-round(Ny/2))+round(Nx/2)+addX //[Formula of Rotated VLine]
			if(round(pp) >= 0 && round(pp) <= Nx-1 ) //Condition for P in range
				qqs = i
				break
			endif
			i+=1
		while(i < Ny)
		return qqs
end

//*****************************************************
//## 03
//** Determine the Last Q for assignment loop
Function findendqqf(mat,angle,Zn,addX)
	String mat
	variable angle
	variable Zn
	variable addX

	//** Auto ordering layer index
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

	//** Initial layer dimsize
		wave matw = $mat
		variable Nx,Ny,Nz
		Nx = dimsize(matw,xn)
		Ny = dimsize(matw,yn)
		Nz = dimsize(matw,zn)

	//** Search for the End Q
		variable pp, qq,qqe
		variable i
		qqe=nan
		i=Nx-1 //## Search from the largest Q, calculate when P is in range, that position is pps
		do
			pp = tan(-angle*pi/180)*(i-round(Ny/2))+round(Nx/2)+addX //[Formula of Rotated VLine]
			//print qq
			if(round(pp) >= 0 && round(pp) <= Nx-1) //Condition for P in range
				qqe = i
				break
			endif
			i-=1
		while(i >= 0)
		return qqe
end

//*****************************************************
//## 04
//** Find the addX Range for rotated V-Linecut
Function/Wave findrangeforangle_LVf(mat,angle,Zn)
	String mat
	variable angle
	variable Zn

	//** Auto ordering layer index
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum

	//** High Limit
		variable addX, addXmax, addXmin,body
		addX =0
		do
			body = mod(Round(findendqqf(mat,angle,Zn,addX)),1)
			if (body != 0)
				addXmax = addX-1
				break
			endif
			addX+=1
		while(addX < 3*dimsize($mat,xn))

	//** Low Limit
		addX =0
		do
			body = mod(Round(findendppf(mat,angle,Zn,addX)),1)
			if (body != 0)
				addXmin = addX+1
				break
			endif
			addX-=1
		while(addX >  -3*dimsize($mat,xn))

	//** Return Limit
		make/N=2/o Vcut_Vrange
		//print addYmin
		//print addYmax
		Vcut_Vrange={addXmin,addXmax}
		return Vcut_Vrange
end


////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** Auxiliary Functions
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////





//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
//** 3D Advanced EMDC Mode
//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////

//#1 control of Advanced mode (select modes)
Function PopMenuProc_selmode3dplotf(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_selmode3dplotf","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29


	variable/G sel_L_3dplot
	sel_L_3dplot = popNum


	string/G mat3dn_cons //= mat3dn
	variable/G zn_cons//the Energy in which dimension?

	string mat3dn_consf= mat3dn_cons+"_FFT3d"

	//** Auto ordering layer index
		variable zn =zn_cons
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
	string ZoutI
	variable/G FFTmode_3dplot
	if (sel_L_3dplot == 1) //Two Points Mode
		Cursor/W=$winname(0,1)/P/I/C=(1,65535,33232)/T=6 A $tpw() 0,0
		Cursor/W=$winname(0,1)/P/I/C=(0,65535,65535)/T=6 B $tpw() round(dimsize($tpw(),0)/2),round(dimsize($tpw(),1)/2)
		SetWindow $winname(0,1) hook(myHook)=myCursorMovedHook3Dfdnf

		ZoutI = "ZoutI_"+mat3dn_consf
		make/N =((abs(pcsr(B)-pcsr(A))+1),dimsize($mat3dn_consf,zn))/o $ZoutI
		wave ZoutIw = $ZoutI
		ZoutIw = nan
		di(ZoutIw)

		//tilewindows/WINS=grabwin(ZoutI)/R/w=(74,0,100,50)/A=(1,1)
		Modifygraph width=400, height=200
		Label left "\\Z16\\F'times'\\f02E - E\\BF\\f00\\M\\F'times'\\Z16 (meV)"
		Label bottom "\\Z16\\f02k\\f00 (2π Å\\S\\Z10-1\\M\\Z16)"
		tilewindows/WINS=grabwinnonew(ZoutI)/R/w=(56,64,100,100)/A=(1,1)
	endif

	if (sel_L_3dplot == 2) //Free Hand Mode
		Cursor/W=$winname(0,1)/P/I/C=(1,65535,33232)/T=6 A $tpw() 0,0
		SetWindow $winname(0,1) hook(myHook)=myCursorMovedHook3Dfreehandf

		ZoutI = "ZoutI_"+mat3dn_consf
		make/N =((abs(pcsr(B)-pcsr(A))+1),dimsize($mat3dn_consf,zn))/o $ZoutI
		wave ZoutIw = $ZoutI
		ZoutIw = nan
		di(ZoutIw)
		//Modifygraph width=450, height=250
		//tilewindows/WINS=grabwin(ZoutI)/R/w=(74,0,100,50)/A=(1,1)

		Modifygraph width=400, height=200
		Label left "\\Z16\\F'times'\\f02E - E\\BF\\f00\\M\\F'times'\\Z16 (meV)"
		Label bottom "\\Z16\\f02k\\f00 (2π Å\\S\\Z10-1\\M\\Z16)"
		tilewindows/WINS=grabwinnonew(ZoutI)/R/w=(56,64,100,100)/A=(1,1)
		//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
	endif

	if (sel_L_3dplot == 3) //Circle Mode
		Cursor/W=$winname(0,1)/P/I/C=(1,65535,33232)/T=6 A $tpw() 0,round(dimsize($tpw(),1)/2)
		Cursor/W=$winname(0,1)/P/I/C=(0,65535,65535)/T=6 B $tpw() round(dimsize($tpw(),0)/2),round(dimsize($tpw(),1)/2)
		SetWindow $winname(0,1) hook(myHook)=myCursorMovedHook3Dccf

		ZoutI = "ZoutI_"+mat3dn_consf
		make/N =((abs(pcsr(B)-pcsr(A))+1),dimsize($mat3dn_consf,zn))/o $ZoutI
		wave ZoutIw = $ZoutI
		ZoutIw = nan
		di(ZoutIw)

		//Modifygraph width=450, height=250
		//tilewindows/WINS=grabwin(ZoutI)/R/w=(74,0,100,50)/A=(1,1)
		Modifygraph width=400, height=200
		Label left "\\Z16\\F'times'\\f02E - E\\BF\\f00\\M\\F'times'\\Z16 (meV)"
		Label bottom "\\Z16\\f02k\\f00 (2π Å\\S\\Z10-1\\M\\Z16)"
		tilewindows/WINS=grabwinnonew(ZoutI)/R/w=(56,64,100,100)/A=(1,1)
	endif

end

//#2 Update freehand modes
Function ButtonProc_L3dplotdof(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_L3dplotdof","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Variable/G sel_L_3dplot

	RQL_Event("state","ButtonProc_L3dplotdof","sel_L_3dplot="+RQL_N(sel_L_3dplot),1) // RQL29
	makefreehandwave_3dplotf()
	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
end

////////////////////////////////////////////////////////////////////
//#3** (1): Two Points Method

//#3_01 Cursor Hook
Function myCursorMovedHook3Dfdnf(s)
	STRUCT WMWinHookStruct &s
	Variable statusCode= 0
	strswitch( s.eventName )
		case "cursormoved":
			twopgetline3df()
			UpdateControls_3dpf1(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)
			break
	endswitch
	return statusCode
End

Function UpdateControls_3dpf1(traceName, cursorName, pointNumber, yPointNumber)
	String traceName, cursorName
	Variable pointNumber,yPointNumber
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G pointNumberx_3dp = pointNumber
	variable/G PointNumbery_3dp = yPointNumber

	string/G mat3dn_cons
	string mat3dn = mat3dn_cons+"_FFT3d"
	string mat3dn_consf = mat3dn
	variable/G zn_cons  //the Energy in which dimension?
	variable/G z_cons
	getsinglests($mat3dn_consf,pointNumber,yPointNumber,zn_cons)

End
//#3_02 Hook Called: Extract Line profile from two points
//		{Note: this function will be called every time cursor moves}
FUnction twopgetline3df()
	variable dx = abs(pcsr(A) - pcsr(B))
	variable dy = abs(qcsr(A) - qcsr(B))
	if (dx > dy)
		twopgetline3dxf()
	else
		twopgetline3dyf()
	endif
end

Function twopgetline3dxf()
	variable k,b
	// define the line parameters
	k = (qcsr(A)-qcsr(B))/(pcsr(A)-pcsr(B))
	b = qcsr(A) - k*pcsr(A)


	string/G mat3dn_cons //= mat3dn
	string mat3dn_consf= mat3dn_cons+"_FFT3d"

	variable/G zn_cons//the Energy in which dimension?
	//** Auto ordering layer index
		variable zn = zn_cons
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

	wave tpww = $mat3dn_consf
	string ZoutI = "ZoutI_"+mat3dn_consf
	make/N =((abs(pcsr(B)-pcsr(A))+1),dimsize($mat3dn_consf,zn))/o $ZoutI
	wave ZoutIw = $ZoutI

	variable i , yy, signw,signwq
	signw = pcsr(A) - pcsr(B)
	signwq=qcsr(A) - qcsr(B)
	variable xx1 = dimoffset(tpww,0)+dimdelta(tpww,0)*pcsr(A)
	variable xx2 = dimoffset(tpww,0)+dimdelta(tpww,0)*pcsr(B)
	variable yy1 = dimoffset(tpww,1)+dimdelta(tpww,1)*qcsr(A)
	variable yy2 = dimoffset(tpww,1)+dimdelta(tpww,1)*qcsr(B)
	variable len = sqrt((xx1-xx2)^2+(yy1-yy2)^2)

	//Make Z wave follow the two-point line
	i = pcsr(A)
	if (signw < 0)
		do
			yy = round(k*i+b)

			if(zn_cons == 0)
				ZoutIw[i-pcsr(A)][] = tpww[q][i][yy]
			endif
			if(zn_cons == 1)
				ZoutIw[i-pcsr(A)][] = tpww[i][q][yy]
			endif
			if(zn_cons == 2)
				ZoutIw[i-pcsr(A)][] = tpww[i][yy][q]
			endif

			//ZoutIw[i-pcsr(A)] = tpww[i][yy]
			i+=1
		while(i< pcsr(B)+1)
	endif

	variable j =pcsr(A)
	if (signw > 0)
		do
			yy = round(k*i+b)

			if(zn_cons == 0)
				ZoutIw[j-pcsr(A)][] = tpww[q][i][yy]
			endif
			if(zn_cons == 1)
				ZoutIw[j-pcsr(A)][] = tpww[i][q][yy]
			endif
			if(zn_cons == 2)
				ZoutIw[j-pcsr(A)][] = tpww[i][yy][q]
			endif

			//ZoutIw[j-pcsr(A)] = tpww[i][yy]
			j+=1
			i-=1
		while(i > pcsr(B)-1)
	endif

	if (signw == 0)
		i = qcsr(A)
		if (signwq < 0)
		do
			yy = round((i-b)/k)

			if(zn_cons == 0)
				ZoutIw[i-qcsr(A)][] = tpww[q][yy][i]
			endif
			if(zn_cons == 1)
				ZoutIw[i-qcsr(A)][] = tpww[yy][q][i]
			endif
			if(zn_cons == 2)
				ZoutIw[i-qcsr(A)][] = tpww[yy][i][q]
			endif

			i+=1
		while(i< qcsr(B)+1)
		endif

		j =qcsr(A)
		if (signwq > 0)
		do
			yy = round((i-b)/k)

			if(zn_cons == 0)
				ZoutIw[i-qcsr(A)][] = tpww[q][yy][i]
			endif
			if(zn_cons == 1)
				ZoutIw[i-qcsr(A)][] = tpww[yy][q][i]
			endif
			if(zn_cons == 2)
				ZoutIw[i-qcsr(A)][] = tpww[yy][i][q]
			endif

			//ZoutIw[j-qcsr(A)] = tpww[yy][i]
			j+=1
			i-=1
		while(i > qcsr(B)-1)
		endif
	endif
	setscale/I x,0,len, "",ZoutIw
	setscale/p y,dimoffset($mat3dn_consf,zn),dimdelta($mat3dn_consf,zn), "",ZoutIw



	//Make the X&Y wave for indication
	string xwaveout = "Xout_"+mat3dn_consf
	string ywaveout = "Yout_"+mat3dn_consf
	make/N=2/O $ywaveout
	make/N=2/O $Xwaveout
	wave xwaveoutw = $xwaveout
	wave ywaveoutw = $ywaveout
	ywaveoutw[0]=yy1
	ywaveoutw[1]=yy2
	xwaveoutw={xx1,xx2}

	//Append indicative Ywave vs Xwave if it is not on graph
	checkDisplayed ywaveoutw
	if(V_flag == 0)
		appendtograph ywaveoutw vs Xwaveoutw
		ModifyGraph/W=$winname(0,1) lsize($ywaveout)=1,rgb($ywaveout)=(3690,43690,43690),mode($ywaveout)=4	,lstyle($ywaveout)=7, mrkThick($ywaveout)=2,useMrkStrokeRGB($ywaveout)=1,mrkStrokeRGB($ywaveout)=(1,52428,26586),msize($ywaveout)=1
	else
	endif

	TextBox/W=$grabwinnonew(ZoutI)/C/N=text0/F=0/A=LT/X=0.00/Y=0.00 "Two Points Mode"

	variable/G FFTmode_3dplot
	if (FFTmode_3dplot == 5)
		ModifyImage $ZoutI ctab= {*,*,VioletOrangeYellow,1}
	else
		color3s_for3dFFT($ZoutI,30)
	endif

	//** Shift the zero for FFT linecut
	string slicename = "Zslice_"+mat3dn_consf
	wave slicenamew = $slicename
	variable kk,bb
	variable xxa,xxb,yya,yyb
	xxa = dimoffset(slicenamew,0)+pcsr(A)*dimdelta(slicenamew,0)
	xxb = dimoffset(slicenamew,0)+pcsr(B)*dimdelta(slicenamew,0)

	yya = dimoffset(slicenamew,1)+qcsr(A)*dimdelta(slicenamew,1)
	yyb = dimoffset(slicenamew,1)+qcsr(B)*dimdelta(slicenamew,1)

	kk = (yya-yyb)/(xxa-xxb)
	bb = yya - kk*xxa

	variable zx,zy
	zx = -(bb*kk)/(kk^2+1)
	zy = bb/(kk^2+1)
	variable zp,zq
	zp = round((zx-dimoffset(slicenamew,0))/dimdelta(slicenamew,0))
	zq = round((zy-dimoffset(slicenamew,1))/dimdelta(slicenamew,1))
	variable dimoff = dimoffset(ZoutIw,0)
	variable dimdel = dimdelta(ZoutIw,0)
	variable correcteddimoffset = -(zp-pcsr(A))*dimdel
	if(qcsr(A)==qcsr(b))
		setscale/p x,xxa,dimdel,"",ZoutIw
	else
		setscale/p x,correcteddimoffset,dimdel,"",ZoutIw
	endif
	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
end

Function twopgetline3dyf()
	variable k,b
	// define the line parameters
	k = (pcsr(A)-pcsr(B))/(qcsr(A)-qcsr(B))
	b = pcsr(A) - k*qcsr(A)


	string/G mat3dn_cons //= mat3dn
	string mat3dn_consf= mat3dn_cons+"_FFT3d"

	variable/G zn_cons//the Energy in which dimension?
	//** Auto ordering layer index
		variable zn = zn_cons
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

	wave tpww = $mat3dn_consf
	string ZoutI = "ZoutI_"+mat3dn_consf
	make/N =((abs(qcsr(B)-qcsr(A))+1),dimsize($mat3dn_consf,zn))/o $ZoutI
	wave ZoutIw = $ZoutI

	variable i , yy, signw,signwq
	signw = qcsr(A) - qcsr(B)
	signwq=pcsr(A) - pcsr(B)
	variable xx1 = dimoffset(tpww,1)+dimdelta(tpww,1)*qcsr(A)
	variable xx2 = dimoffset(tpww,1)+dimdelta(tpww,1)*qcsr(B)
	variable yy1 = dimoffset(tpww,0)+dimdelta(tpww,0)*pcsr(A)
	variable yy2 = dimoffset(tpww,0)+dimdelta(tpww,0)*pcsr(B)
	variable len = sqrt((xx1-xx2)^2+(yy1-yy2)^2)

	//Make Z wave follow the two-point line
	i = qcsr(A)
	if (signw < 0)
		do
			yy = round(k*i+b)

			if(zn_cons == 0)
				ZoutIw[i-qcsr(A)][] = tpww[q][yy][i]
			endif
			if(zn_cons == 1)
				ZoutIw[i-qcsr(A)][] = tpww[yy][q][i]
			endif
			if(zn_cons == 2)
				ZoutIw[i-qcsr(A)][] = tpww[yy][i][q]
			endif

			//ZoutIw[i-pcsr(A)] = tpww[i][yy]
			i+=1
		while(i< qcsr(B)+1)
	endif

	variable j =qcsr(A)
	if (signw > 0)
		do
			yy = round(k*i+b)

			if(zn_cons == 0)
				ZoutIw[j-qcsr(A)][] = tpww[q][yy][i]
			endif
			if(zn_cons == 1)
				ZoutIw[j-qcsr(A)][] = tpww[yy][q][i]
			endif
			if(zn_cons == 2)
				ZoutIw[j-qcsr(A)][] = tpww[yy][i][q]
			endif

			//ZoutIw[j-pcsr(A)] = tpww[i][yy]
			j+=1
			i-=1
		while(i > qcsr(B)-1)
	endif

	if (signw == 0)
		i = pcsr(A)
		if (signwq < 0)
		do
			yy = round((i-b)/k)
			//ZoutIw[i-pcsr(A)] = tpww[i][yy]
			if(zn_cons == 0)
				ZoutIw[i-pcsr(A)][] = tpww[q][i][yy]
			endif
			if(zn_cons == 1)
				ZoutIw[i-pcsr(A)][] = tpww[i][q][yy]
			endif
			if(zn_cons == 2)
				ZoutIw[i-pcsr(A)][] = tpww[i][yy][q]
			endif
			i+=1
		while(i< pcsr(B)+1)
		endif

		j =pcsr(A)
		if (signwq > 0)
		do
			yy = round((i-b)/k)

			if(zn_cons == 0)
				ZoutIw[i-pcsr(A)][] = tpww[q][i][yy]
			endif
			if(zn_cons == 1)
				ZoutIw[i-pcsr(A)][] = tpww[i][q][yy]
			endif
			if(zn_cons == 2)
				ZoutIw[i-pcsr(A)][] = tpww[i][yy][q]
			endif

			//ZoutIw[j-qcsr(A)] = tpww[yy][i]
			j+=1
			i-=1
		while(i > pcsr(B)-1)
		endif
	endif
	setscale/I x,0,len, "",ZoutIw
	setscale/p y,dimoffset($mat3dn_consf,zn),dimdelta($mat3dn_consf,zn), "",ZoutIw



	//Make the X&Y wave for indication
	string xwaveout = "Xout_"+mat3dn_consf
	string ywaveout = "Yout_"+mat3dn_consf
	make/N=2/O $ywaveout
	make/N=2/O $Xwaveout
	wave xwaveoutw = $xwaveout
	wave ywaveoutw = $ywaveout
	ywaveoutw[0]=xx1
	ywaveoutw[1]=xx2
	xwaveoutw={yy1,yy2}

	//Append indicative Ywave vs Xwave if it is not on graph
	checkDisplayed ywaveoutw
	if(V_flag == 0)
		appendtograph ywaveoutw vs Xwaveoutw
		ModifyGraph/W=$winname(0,1) lsize($ywaveout)=1,rgb($ywaveout)=(3690,43690,43690),mode($ywaveout)=4	,lstyle($ywaveout)=7, mrkThick($ywaveout)=2,useMrkStrokeRGB($ywaveout)=1,mrkStrokeRGB($ywaveout)=(1,52428,26586),msize($ywaveout)=1
	else
	endif

	TextBox/W=$grabwinnonew(ZoutI)/C/N=text0/F=0/A=LT/X=0.00/Y=0.00 "Two Points Mode"

	variable/G FFTmode_3dplot
	if (FFTmode_3dplot == 5)
		ModifyImage $ZoutI ctab= {*,*,VioletOrangeYellow,1}
	else
		color3s_for3dFFT($ZoutI,30)
	endif

	//** Shift the zero for FFT linecut
	//string slicename = "Zslice_"+mat3dn_consf
	//wave slicenamew = $slicename
	//variable zx,zy
	//zx = -(b*k)/(k^2+1)
	//zy = b/(k^2+1)
	//variable zp,zq
	//zp = round((zx-dimoffset(slicenamew,0))/dimdelta(slicenamew,0))
	//zq = round((zy-dimoffset(slicenamew,1))/dimdelta(slicenamew,1))
	//variable dimoff = dimoffset(ZoutIw,0)
	//variable dimdel = dimdelta(ZoutIw,0)
	//variable correcteddimoffset = -(zq-qcsr(A))*dimdel
	//setscale/p x,correcteddimoffset,dimdel,"",ZoutIw

	//** Shift the zero for FFT linecut
	string slicename = "Zslice_"+mat3dn_consf
	wave slicenamew = $slicename
	variable kk,bb
	variable xxa,xxb,yya,yyb
	xxa = dimoffset(slicenamew,0)+pcsr(A)*dimdelta(slicenamew,0)
	xxb = dimoffset(slicenamew,0)+pcsr(B)*dimdelta(slicenamew,0)

	yya = dimoffset(slicenamew,1)+qcsr(A)*dimdelta(slicenamew,1)
	yyb = dimoffset(slicenamew,1)+qcsr(B)*dimdelta(slicenamew,1)

	kk = (xxa-xxb)/(yya-yyb)
	bb = xxa - kk*yya

	variable zx,zy
	zy = -(bb*kk)/(kk^2+1)
	zx = bb/(kk^2+1)
	variable zp,zq
	zp = round((zx-dimoffset(slicenamew,0))/dimdelta(slicenamew,0))
	zq = round((zy-dimoffset(slicenamew,1))/dimdelta(slicenamew,1))
	variable dimoff = dimoffset(ZoutIw,0)
	variable dimdel = dimdelta(ZoutIw,0)
	variable correcteddimoffset = -(zq-qcsr(A))*dimdel
	setscale/p x,correcteddimoffset,dimdel,"",ZoutIw

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
end
////////////////////////////////////////////////////////////////////
//#3** (2): Free hand Mode

//#3_03 Cursor Hook
Function myCursorMovedHook3Dfreehandf(s)
	STRUCT WMWinHookStruct &s
	Variable statusCode= 0
	strswitch( s.eventName )
		case "cursormoved":
			// see "Members of WMWinHookStruct Used with cursormoved Code"
			//UpdateControls_2df(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)
			UpdateControls_3dff(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)
			UpdateControls_3dpf1(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)

			break
	endswitch
	return statusCode
End

//#3_04 Extract line profile by free hand draw
//		{Note: this function will be called every time cursor moves}
Function UpdateControls_3dff(traceName, cursorName, pointNumber, yPointNumber)
	String traceName, cursorName
	Variable pointNumber,yPointNumber


	string/G mat3dn_cons //= mat3dn
	string mat3dn_consf= mat3dn_cons+"_FFT3d"

	variable/G zn_cons//the Energy in which dimension?

	//** Auto ordering layer index
		variable zn = zn_cons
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

	wave tpww = $mat3dn_consf
	//pointNumber = pcsr(A)
	//ypointNumber = qcsr(A)

	//**Initialize indicative X&Y wave and [temporary profile Z wave]
	string xwaveout = "Xout_"+mat3dn_consf
	string ywaveout = "Yout_"+mat3dn_consf
	string zwave = "Zwave_"+mat3dn_consf
	if (waveexists($xwaveout) == 1)
	else
		make/n=(0)/o $xwaveout
		wave xwaveoutw = $xwaveout
	endif
	if (waveexists($ywaveout) == 1)
	else
		make/n=(0)/o $ywaveout
		wave ywaveoutw = $ywaveout
	endif
	if (waveexists($zwave) == 1)
	else
		make/n=(1,dimsize($mat3dn_consf,zn))/o $zwave
		wave zwavew = $zwave
		setscale/p y,dimoffset($mat3dn_consf,zn),dimdelta($mat3dn_consf,zn),"",zwavew
	endif
	wave zwavew = $zwave
	wave xwaveoutw = $xwaveout
	wave ywaveoutw = $ywaveout

	InsertPoints dimsize(xwaveoutw,0),1, xwaveoutw
	xwaveoutw[dimsize(xwaveoutw,0)-1]= dimoffset(tpww,0)+dimdelta(tpww,0)*pointNumber

	InsertPoints dimsize(ywaveoutw,0),1, ywaveoutw
	ywaveoutw[dimsize(ywaveoutw,0)-1]= dimoffset(tpww,1)+dimdelta(tpww,1)*ypointNumber

	if(dimsize(xwaveoutw,0) == 1)
	else
		InsertPoints/M=0 dimsize(zwavew,0),1, zwavew
	endif

	//make/N=(dimsize($mat3dn_consf,zn))/O test

	if(zn_cons == 0)
		zwavew[dimsize(zwavew,0)-1][]= tpww[q][pointNumber][ypointNumber]
	endif
	if(zn_cons == 1)
		zwavew[dimsize(zwavew,0)-1][]= tpww[pointNumber][q][ypointNumber]
	endif
	if(zn_cons == 2)
		zwavew[dimsize(zwavew,0)-1][]= tpww[pointNumber][ypointNumber][q]

		//test = tpww[pointNumber][ypointNumber][p]
		//zwavew[][dimsize(zwavew,0)-1]=test[p]
	endif
	//zwavew[dimsize(zwavew,0)-1]= tpww[pointNumber][ypointNumber]


	//**Checking auxiliary indicative wave defined in the "Go function" below
	string xwaveout2 = "Xout2_"+mat3dn_consf
	string ywaveout2 = "Yout2_"+mat3dn_consf
	checkDisplayed $ywaveout2
	if(V_flag == 0)
	else
		RemoveFromGraph $ywaveout2
	endif
		//## {Note} X&Ywave2 are introduced for defining the start curor hood of a new free hand draw
		//## {Note} See details in the Go function.

	//**Append Indicative X&Y wave if it is not on the graph
	checkDisplayed ywaveoutw
	if(V_flag == 0)
		appendtograph ywaveoutw vs Xwaveoutw
		ModifyGraph/W=$winname(0,1) lsize($ywaveout)=1,rgb($ywaveout)=(3690,43690,43690),mode($ywaveout)=4	,lstyle($ywaveout)=7, mrkThick($ywaveout)=2,useMrkStrokeRGB($ywaveout)=1,mrkStrokeRGB($ywaveout)=(1,52428,26586),msize($ywaveout)=1
	else
	endif

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
End

//#3_05 GO Function
//		{Note: this function Define the end of the free hand draw and set the next cursor hook call belong to new lineprofile}
Function makefreehandwave_3dplotf()
	string/G mat3dn_cons //= mat3dn
	variable/G zn_cons//the Energy in which dimension?
	string mat3dn_consf= mat3dn_cons+"_FFT3d"

	//** Auto ordering layer index
		variable zn = zn_cons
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

	wave tpww = $mat3dn_consf

	//** Create scattered Z wave from temporary Z wave]
	string zwave = "Zwave_"+mat3dn_consf
	wave zwavew = $zwave
	string zwaveout = "Zout_"+mat3dn_consf
	string xwaveout = "Xout_"+mat3dn_consf
	string ywaveout = "Yout_"+mat3dn_consf
	wave xwaveoutw = $xwaveout
	wave ywaveoutw = $ywaveout
	duplicate/O zwavew $zwaveout
	wave zwaveoutw = $zwaveout
	killwaves zwavew

	//** Calculate the trajectory distance of the free-hand-draw trace
	string trajdis = "trajdis_"+mat3dn_consf
	make/N=(dimsize($zwaveout,0))/o $trajdis
	wave trajdisw = $trajdis
	trajdisw[0] = 0

	//**calculate trajectory distance
		variable i,delta
		i = 1
		do
			delta = sqrt((xwaveoutw[i]-xwaveoutw[i-1])^2+(ywaveoutw[i]-ywaveoutw[i-1])^2)
			trajdisw[i] = delta+trajdisw[i-1]
			i+=1
		while (i< dimsize($zwaveout,0))


	//**From scattered Z wave and trajectory wave to make waveform Z wave
		//Interpolate2/T=1/N=(2*dimsize(Xwaveoutw,0))/E=2/Y=$ZoutI trajdisw, zwaveoutw
		string ZoutI = "ZoutI_"+mat3dn_consf
		func_NaN0(zwaveoutw)
		rescalemapasa1dcurveFf(zwaveout,trajdis,5*dimsize(zwaveoutw,0))
		linkEDCs_nodisf(zwaveout,trajdis,5*dimsize(zwaveoutw,0))
		killEDCsf(zwaveout)
		string mapcorrect = "mapcorrect"
		wave mapcorrectw = $mapcorrect
		func_zeroNaN(mapcorrectw)
		duplicate/o mapcorrectw $ZoutI
		wave ZoutIw = $ZoutI
		killwaves mapcorrectw, zwaveoutw

			//duplicate/o zwaveoutw $ZoutI
			//killwaves zwaveoutw

	//**Create auxiliary indicative X&Ywave2
	string xwaveout2 = "Xout2_"+mat3dn_consf
	string ywaveout2 = "Yout2_"+mat3dn_consf
	duplicate/o xwaveoutw $xwaveout2
	duplicate/o ywaveoutw $ywaveout2
	wave xwaveout2w = $xwaveout2
	wave ywaveout2w = $ywaveout2
		//** {Note} In order to define new start of the indicative X&Ywave for a free hand drawing, it is important to
		//** {Note} set X&Y wave dimsize to be zero at this Go function, so that it cause a problem that after click the
		//** {Note} "Go" button, the current free hand draw is generated but the indicative lines disappear. In order to
		//** {Note} solve this problem, we introduced this auxiliary X&Ywave2 that before set the dimsize of XYwave to zero
		//** {Note} we transfer the information to the auxiliarys, remove the X&Ywave and append the X&Ywave2 with same format
		//** {Note} These auxiliarys will be remove and X&Ywave will be appended again when Cursor Hook runs in the next free hand draw.

	//**Remove indicative X&Ywave preparing for redefine the new start.
	RemoveFromGraph $ywaveout

	//**Append auxiliary indicative X&Ywave2
	checkDisplayed ywaveout2w
	if(V_flag == 0)
		appendtograph ywaveout2w vs Xwaveout2w
		ModifyGraph/W=$winname(0,1) lsize($ywaveout2)=1,rgb($ywaveout2)=(3690,43690,43690),mode($ywaveout2)=4,lstyle($ywaveout2)=7, mrkThick($ywaveout2)=2,useMrkStrokeRGB($ywaveout2)=1,mrkStrokeRGB($ywaveout2)=(1,52428,26586),msize($ywaveout2)=1
	else
	endif

	variable/G FFTmode_3dplot
	if (FFTmode_3dplot == 5)
		ModifyImage $ZoutI ctab= {*,*,VioletOrangeYellow,1}
	else
		color3s_for3dFFT($ZoutI,30)
	endif

	//**Reinitial the X&Ywave for the next free hand drawing
	deletePoints 0,dimsize($xwaveout,0), xwaveoutw
	deletePoints 0,dimsize($ywaveout,0), ywaveoutw
	TextBox/W=$grabwinnonew(ZoutI)/C/N=text0/F=0/A=LT/X=0.00/Y=0.00 "Free Hand Mode"
end

//#3_05_02 GO Function Called Interpolation fucntions
Function killEDCsf(namemap)
	string namemap
	wave namemapw = $namemap

	variable i
	String name, name1

	i=0
	do
		name="MDCmapsts"+num2str(i)+"_L"
		name1="MDCmapsts"+num2str(i)

		wave namew = $name
		wave name1w = $name1

		killwaves namew name1w
		i+=1
	while(i<dimsize(namemapw,1))
END
Function rescalemapasa1dcurveFf(namemap,namecurve,factor)
	String namemap
	String namecurve
	Variable factor

	wave namemapw = $namemap
	wave namecurvew = $namecurve

	String slice
	variable i
	i=0
	do
		slice = "MDCmapsts"+num2str(i)
		make/o/n=(dimsize(namemapw,0)) $slice
		//make/o/n=743 $slice
		wave slicew = $slice

		String dest
		dest=slice+"_L"
		wave destw = $dest

		slicew[] = 	namemapw[p][i]
		//Interpolate2/T=1/N=(factor*dimsize(namemapw,1)) namecurvew,slicew;
		Interpolate2/T=1/N=(factor) namecurvew,slicew;

		i+=1

	while(i<dimsize(namemapw,1))
end
Function linkEDCs_nodisf(namemap,namecurve,factor)
	string namemap
	String namecurve
	variable factor

	wave namemapw = $namemap
	wave namecurvew = $namecurve
	wavestats/Q namecurvew

	variable i,j

	//make/o/n=(dimsize(namemapw,0),factor*dimsize(namemapw,1)) mapcorrect
	make/o/n=(factor,dimsize(namemapw,1)) mapcorrect
	setscale/p y, dimoffset(namemapw,1),dimdelta(namemapw,1),"",mapcorrect
	setscale/I x, V_min,V_max,"",mapcorrect

	String name

	i=0
	do
		name="MDCmapsts"+num2str(i)+"_L"
		wave namew = $name

		j=0
		do
			mapcorrect[j][i]=namew[j]
			j+=1
		while(j < dimsize(namew,0))
		i+=1

	while(i<dimsize(namemapw,1))
	//display;appendimage mapcorrect
	//ModifyImage mapcorrect ctab= {*,*,VioletOrangeYellow,0}
end

////////////////////////////////////////////////////////////////////
//#3** (3): Circular Mode

//#3_06 Cursor Hook
Function myCursorMovedHook3Dccf(s)
	STRUCT WMWinHookStruct &s
	Variable statusCode= 0
	strswitch( s.eventName )
		case "cursormoved":
			Lineprofilefromcircle3df()
			UpdateControls_3dpf1(s.traceName, s.cursorName, s.pointNumber, s.yPointNumber)
			break
	endswitch
	return statusCode
End

//#3_07 Extract line profile by Circular Mode
//		{Note: this function will be called every time cursor moves}
Function Lineprofilefromcircle3df()

	string/G mat3dn_cons //= mat3dn
	variable/G zn_cons//the Energy in which dimension?
	string mat3dn_consf= mat3dn_cons+"_FFT3d"

	//** Auto ordering layer index
		variable zn = zn_cons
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

	//**Define the Origin
	variable Ox = pcsr(B)
	variable Oy = qcsr(B)

	//**Define the radium
	variable ax = pcsr(A)
	variable ay = qcsr(A)
	variable rr = round(sqrt((ox-ax)^2+(oy-ay)^2))

	//**Define the circular trace
	variable xx, yy
		//(xx-ox)^2+(yy-oy)^2 = rr^2
		//yy = +-sqrt(rr^2 - (xx-ox)^2)+oy

	//**Define the  leftP (polar pi) and rightP (Polar 0)
	variable leftP,rightP
	leftP = round(ox - rr)
	rightP = round(ox +rr)

	//**Create Z wave
	string ZoutI = "ZoutI_"+mat3dn_consf
	variable num = abs(rightP-leftP)+1+(abs(rightP-leftP)+1-1)
	make/N=(num,dimsize($mat3dn_consf,zn))/o $ZoutI
	wave ZoutIw =$ZoutI
	setscale/I x 0,2*pi,"",ZoutIw
	setscale/p y,dimoffset($mat3dn_consf,zn),dimdelta($mat3dn_consf,zn),"",ZoutIw
	ZoutIw=nan

	//**Create Indicative X&Y wave
	string xwaveout = "Xout_"+mat3dn_consf
	string ywaveout = "Yout_"+mat3dn_consf
	make/N=(num)/O $ywaveout
	make/N=(num)/O $Xwaveout
	wave xwaveoutw = $xwaveout
	wave ywaveoutw = $ywaveout

	//**Build Z wave and X&Ywave [Upper half circle (counter-clockwise)]
	string slicename = "Zslice_"+mat3dn_consf

	wave tpww = $mat3dn_consf
	variable i, qq,j
	i=rightp
	j=0
	do
		xx = i
		yy = sqrt(rr^2 - (xx-ox)^2)+oy
		qq = round(yy)
		if (qq >=0 && qq <dimsize($slicename,1))
			if(i>=0 && i <dimsize($slicename,0))
				//ZoutIw[j] = tpww[i][qq]
				if(zn_cons == 0)
					ZoutIw[j][] = tpww[q][i][qq]
				endif
				if(zn_cons == 1)
					ZoutIw[j][] = tpww[i][q][qq]
				endif
				if(zn_cons == 2)
					ZoutIw[j][] = tpww[i][qq][q]
				endif

			else
			endif
		else

			//if(j == rightp)
			//elseif (j == leftp)
			//else
			//	ZoutIw[][j] = nan
			//endif

		endif
		xwaveoutw[j] = dimoffset($slicename,0)+xx*dimdelta($slicename,0)
		ywaveoutw[j] = dimoffset($slicename,1)+qq*dimdelta($slicename,1)
		j+=1
		i-=1
	while (i > leftp-1)

	//**[Continuing] Build Z wave and X&Ywave [Lower half circle (counter-clockwise)]

	j=0
	i=leftp+1
	do
		xx = i
		yy = -sqrt(rr^2 - (xx-ox)^2)+oy
		qq = round(yy)
		if (qq >=0 && qq <dimsize($slicename,1))
			if(i>=0 && i <dimsize($slicename,0))
				//ZoutIw[abs(rightP-leftP)+1+j] = tpww[i][qq]
				if(zn_cons == 0)
					ZoutIw[abs(rightP-leftP)+1+j][] = tpww[q][i][qq]
				endif
				if(zn_cons == 1)
					ZoutIw[abs(rightP-leftP)+1+j][] = tpww[i][q][qq]
				endif
				if(zn_cons == 2)
					ZoutIw[abs(rightP-leftP)+1+j][] = tpww[i][qq][q]
				endif

				else
			endif
		else

			//if(j == rightp)
			//elseif (j == leftp)
			//else
			//	ZoutIw[][abs(rightP-leftP)+1+j] = nan
			//endif

		endif
		xwaveoutw[abs(rightP-leftP)+1+j] = dimoffset($slicename,0)+xx*dimdelta($slicename,0)
		ywaveoutw[abs(rightP-leftP)+1+j] = dimoffset($slicename,1)+qq*dimdelta($slicename,1)
		j+=1
		i+=1
	while (i < rightp+1)
	ZoutIw[dimsize(ZoutIw,0)-1][] = ZoutIw[q][0]


	//**Append Indicative X&Ywaves
	checkDisplayed ywaveoutw
	if(V_flag == 0)
		appendtograph ywaveoutw vs Xwaveoutw
		ModifyGraph/W=$winname(0,1) lsize($ywaveout)=1,rgb($ywaveout)=(3690,43690,43690),mode($ywaveout)=4	,lstyle($ywaveout)=7, mrkThick($ywaveout)=2,useMrkStrokeRGB($ywaveout)=1,mrkStrokeRGB($ywaveout)=(1,52428,26586),msize($ywaveout)=1
	else
	endif
	TextBox/W=$grabwinnonew(ZoutI)/C/N=text0/F=0/A=LT/X=0.00/Y=0.00 "Circular Mode"
	variable/G FFTmode_3dplot
	if (FFTmode_3dplot == 5)
		ModifyImage $ZoutI ctab= {*,*,VioletOrangeYellow,1}
	else
		color3s_for3dFFT($ZoutI,30)
	endif
	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
end

////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Multiple 2D-lock-in }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_2dlockinmultifft(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_2dlockinmultifft","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "ffc3dp()"
End
Proc ffc3dp()
	RQL_Event("proc","ffc3dp","",1) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G z_cons
	String slicename = "Zslice_"+mat3dn_cons

	ff3dp($slicename)
	string aa="Zslice_" +mat3dn_cons+"_FFT_Modula_INTER"
	tilewindows/WINS=grabwinnonew(aa)/R/w=(29.5,0,83,85)/A=(1,1)

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
end
Function ff3dp(name)
	wave name
	func_NaN0(name)
	String FFTout
	FFTout = nameofWave(name) + "_FFT"
	FFT/PAD={3*dimsize(name,0),3*dimsize(name,1)}/out=1/WINF=Hanning/DEST=$FFTout cvtcmplx(name)

	Complextorealf13dp($FFTout,1)
	String FFToutm = FFTout+"_Modula"
	//di($FFToutm)
	twoDinterpolatexyFFT3dp(FFToutm,4*dimsize($FFTout,0),4*dimsize($FFTout,1))
	Modifygraph width=200,height=200
	//ShowInfo

	Button Map793d title="Get A",proc=ButtonProc_GPAc3dp
	Button Map803d title="Get B",proc=ButtonProc_GPBc3dp
	Button Symx123d title="2D lock-in",size={120,20},proc=ButtonProc_2dlockinmulti

	//killwaves
		String namec
		namec = "c_"+nameofwave(name)
		string FFToutm1 = FFToutm+"1"
		killwaves $FFTout $namec  $FFToutm1 //$FFToutm
end
Function Complextorealf13dp(name1w,select)
	wave name1w
	variable select
	string name
	string name1 = nameOfWave(name1w)
	if (select==1)
		name=name1+"_Modula"
		make/o/N=(dimsize(name1w,0),dimsize(name1w,1)) $name
		wave namew = $name
		namew=sqrt(real(name1w)^2+imag(name1w)^2)
	endif
	setscale/i x,dimoffset(name1w,0),dimoffset(name1w,0)+dimdelta(name1w,0)*(dimsize(name1w,0)-1),"",namew
	setscale/i y,dimoffset(name1w,1),dimoffset(name1w,1)+dimdelta(name1w,1)*(dimsize(name1w,1)-1),"",namew
end

Function twoDinterpolatexyFFT3dp(name,xpoint,ypoint)
	string name
	variable xpoint
	variable ypoint

	variable i
	variable j
	variable k
	variable sizex, sizey
	string curve1,curve2,curve11,curve22,name1,name2
	wave namew=$name
	sizex=dimsize(namew,0)
	sizey=dimsize(namew,1)
	i=0
	do
		curve1="curve1_"+num2str(i)
		curve11="curve1L_"+num2str(i)

		make/O/N=(sizey) $curve1
		wave curve1w = $curve1

		curve1w[]=namew[i][p]
		interpolate2/n=(ypoint) /t=1/Y=$curve11 $curve1
		killwaves curve1w
		i+=1
	while(i<sizex)
	name1=name+"1"
	make/O/N=(sizex,ypoint) $name1
	wave name1w = $name1
	makematrix2(name1,sizex,ypoint)
	//display;appendimage name1w

	j=0
	do
		curve2="curve2_"+num2str(j)
		curve22="curve2L_"+num2str(j)

		make/O/N=(sizex) $curve2
		wave curve2w = $curve2

		curve2w[]=name1w[p][j]
		interpolate2/n=(xpoint) /t=1/Y=$curve22 $curve2
		killwaves curve2w
		j+=1
	while(j<ypoint)
	name2=name+"_INTER"
	make/O/N=(xpoint,ypoint) $name2
	makematrix3(name2,xpoint,ypoint)
	setscale/I x,dimoffset($name,0),dimoffset($name,0)+dimdelta($name,0)*(dimsize($name,0)-1),""$name2
	setscale/I y,dimoffset($name,1),dimoffset($name,1)+dimdelta($name,1)*(dimsize($name,1)-1),""$name2

	CheckDisplayed $name2
	if (V_flag == 1)
		print "display;appendimage " + name2+";ModifyGraph width={Plan,1,bottom,left}"
	else
	endif
	killwindow $grabwin2(name2)
	dilf($name2)
	wavestats/Q $name2
	color3s($name2,30)
end
///////////////////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_GPAc3dp(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_GPAc3dp","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "gpac3dp()"
end
Proc gpac3dp()
	RQL_Event("proc","gpac3dp","",1) // RQL29
	string name="Zslice_" +mat3dn_cons+"_FFT_Modula_INTER"
	Gpa3dp(name)
End
Function/Wave GpA3dp(name111)
	String name111
	//string nameraw
	GetMarquee left, bottom
	RQL_Event("region","GpA3dp","left="+RQL_N(V_left) + ", " + "right="+RQL_N(V_right) + ", " + "bottom="+RQL_N(V_bottom) + ", " + "top="+RQL_N(V_top),1) // RQL29

	wave name111w = $name111
	String name1111 = name111+"_f"
	duplicate/o name111w $name1111
	wave name1111w=$name1111
	name1111w=nan;
	//CurveFit/Q gauss2D name111w[pcsr(A),pcsr(b)][qcsr(A),qcsr(b)] /D=name1111w[pcsr(A),pcsr(b)][qcsr(A),qcsr(b)];
	CurveFit/Q gauss2D name111w(V_left,V_right)(V_bottom,V_top) /D=name1111w(V_left,V_right)(V_bottom,V_top);

	//AppendMatrixContour $name1111
	variable xa_G, ya_G, wx,wy
	string W_coef = "W_coef"
	wave W_coefw = $W_coef
	xa_G = W_coefw[2]
	ya_G = W_coefw[4]
	wx = W_coefw[3]
	wy = W_coefw[5]
	//Print "Coordiante (x,y) from Figure is ("+num2str(xa_G)+","+num2str(ya_G)+")."
	//SVAR namefftraw = $namefftraw
	String cpickas = "QA_in3dplot"
	//print cpickas
	make/N=4/o $cpickas
	wave cpicka = $cpickas
	cpicka[0] = xa_G
	cpicka[1] = ya_G
	cpicka[2] = wx
	cpicka[3] = wy
	//Print "Qa got. Qa = ("+num2str(xa_G)+","+num2str(ya_G)+")"
	TextBox/C/N=text0/F=0/A=LB/X=0.00/Y=0.00 "Qa got. Qa = ("+num2str(xa_G)+","+num2str(ya_G)+")"
	string Fitq1x ="getq1x"
	string Fitq1y ="getq1y"
	make/N=1/o $Fitq1x
	make/N=1/o $Fitq1y
	wave Fitq1xw = $Fitq1x
	wave Fitq1yw = $Fitq1y
	Fitq1xw[0] = xa_G
	Fitq1yw[0] = ya_G
	if(ckwaveonfig(winname(0,1),Fitq1y)==0)
		appendtograph Fitq1yw vs Fitq1xw
		ModifyGraph mode=3,marker=1,rgb=(65535,0,0), mrkThick=1
	endif
	Return cpicka
end
////////////////////////////////////////////////
Function ButtonProc_GpBc3dp(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_GpBc3dp","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "gpbc3dp()"
end

Proc gpbc3dp()
	RQL_Event("proc","gpbc3dp","",1) // RQL29
	string name="Zslice_" +mat3dn_cons+"_FFT_Modula_INTER"
	GpB3dp(name)
End
Function/Wave GpB3dp(name111)
	String name111
	string nameraw
	wave name111w = $name111
	String name1111 = name111+"_f"
	duplicate/o name111w $name1111
	wave name1111w=$name1111
	name1111w=nan;
	GetMarquee left, bottom
	RQL_Event("region","GpB3dp","left="+RQL_N(V_left) + ", " + "right="+RQL_N(V_right) + ", " + "bottom="+RQL_N(V_bottom) + ", " + "top="+RQL_N(V_top),1) // RQL29
	CurveFit/Q gauss2D name111w(V_left,V_right)(V_bottom,V_top) /D=name1111w(V_left,V_right)(V_bottom,V_top);


	variable xa_G, ya_G, wx,wy
	string W_coef = "W_coef"
	wave W_coefw = $W_coef
	xa_G = W_coefw[2]
	ya_G = W_coefw[4]
	wx = W_coefw[3]
	wy = W_coefw[5]
	//Print "Coordiante (x,y) from Figure is ("+num2str(xa_G)+","+num2str(ya_G)+")."
	//SVAR namefftraw = $namefftraw
	String cpickbs = "QB_in3dplot"
	make/N=4/o $cpickbs
	wave cpickb = $cpickbs
	cpickb[0] = xa_G
	cpickb[1] = ya_G
	cpickb[2] = wx
	cpickb[3] = wy
	//Print "Qb got. Qb = ("+num2str(xa_G)+","+num2str(ya_G)+")"
	TextBox/C/N=text1/F=0/A=LB/X=0.00/Y=10.00 "Qb got. Qb = ("+num2str(xa_G)+","+num2str(ya_G)+")"
	string Fitq1x ="getq2x"
	string Fitq1y ="getq2y"
	make/N=1/o $Fitq1x
	make/N=1/o $Fitq1y
	wave Fitq1xw = $Fitq1x
	wave Fitq1yw = $Fitq1y
	Fitq1xw[0] = xa_G
	Fitq1yw[0] = ya_G
	if(ckwaveonfig(winname(0,1),Fitq1y)==0)
		appendtograph Fitq1yw vs Fitq1xw
		ModifyGraph mode=3,marker=1,rgb=(65535,0,0), mrkThick=1
	endif
	Return cpickb
end

/////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_2dlockinmulti(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_2dlockinmulti","ctrlName="+RQL_S(ctrlName),1) // RQL29
	EXECUTE "t2dlockinmultic()"
end
proc t2dlockinmultic(sel)
	variable sel = 2
	prompt sel,"Which Q used?",popup,"Just Fitted;Global Q"
	RQL_Event("args","t2dlockinmultic","sel="+RQL_N(sel),1) // RQL29
	variable/G sel_multiM_3Dplot = sel-1
	t2dlockinmulti(sel_multiM_3Dplot)

	string barename = KP_GridStemFromG(mat3dn_cons)
	String bare3d

	//** g(r,V)
		bare3d = mat3dn_cons
		string sliceg = "Zslice_"+bare3d
	//** T(r,V)
		string sliceT = barename+"_T"

	//** I(r,V)
		bare3d = barename+"_I"
		string sliceI = "Zslice_"+bare3d
	//** Z(r,V)
		bare3d = mat3dn_cons+"_Z_map"
		string sliceZ = "Zslice_"+bare3d
	//** R(r,V)
		bare3d = mat3dn_cons+"_R_map"
		string sliceR = "Zslice_"+bare3d
	//** Rho(r,V)
		bare3d = mat3dn_cons+"_Rho_map"
		string sliceRho = "Zslice_"+bare3d


		string Gphase2 = sliceg+"_phi_B"
		string Gamp2 = sliceg+"_amp_B"
		string Gphase1 = sliceg+"_phi_A"
		string Gamp1 = sliceg+"_amp_A"

		string Tphase2 = sliceT+"_phi_B"
		string Tamp2 = sliceT+"_amp_B"
		string Tphase1 = sliceT+"_phi_A"
		string Tamp1 = sliceT+"_amp_A"

		string Iphase2 = sliceI+"_phi_B"
		string Iamp2 = sliceI+"_amp_B"
		string Iphase1 = sliceI+"_phi_A"
		string Iamp1 = sliceI+"_amp_A"

		string Zphase2 = sliceZ+"_phi_B"
		string Zamp2 = sliceZ+"_amp_B"
		string Zphase1 = sliceZ+"_phi_A"
		string Zamp1 = sliceZ+"_amp_A"

		string Rphase2 = sliceR+"_phi_B"
		string Ramp2 = sliceR+"_amp_B"
		string Rphase1 = sliceR+"_phi_A"
		string Ramp1 = sliceR+"_amp_A"

		string Rhophase2 = sliceRho+"_phi_B"
		string Rhoamp2 = sliceRho+"_amp_B"
		string Rhophase1 = sliceRho+"_phi_A"
		string Rhoamp1 = sliceRho+"_amp_A"

		Display;modifygraph width=550,height=(4*550/3)
		//** SetVariable of Layer energy
		SetVariable setvarz_consmli title="Z",size={65,14},value=z_cons,proc=SetVarProc_Cons3dplotmli
		SetVariable setvarz_consmli limits={dimoffset($mat3dn_cons,zn_cons),(dimoffset($mat3dn_cons,zn_cons)+dimdelta($mat3dn_cons,zn_cons)*(dimsize($mat3dn_cons,zn_cons)-1)),dimdelta($mat3dn_cons,zn_cons)}

		SetVariable setvarz_conavedia title="W",help={"The real-space Gaussian FWHM is W/pi in axis units."},size={85,15},value=avedia_3dplot,proc=SetVarProc_avedia_3dplot

		SetVariable setvarz_conavedia2 title="Global Q?",size={85,15},value=sel_multiM_3Dplot,limits={0,1,1},proc=SetVarProc_avedia_3dplot


		Display/HOST=#/W=(0,0.05,0.3,0.3);appendimage $Gphase1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Gphase1 ctab= {-pi,pi,RainbowCycle,0};TextBox/C/N=text0/O=90/F=0/A=LC/X=-20.00/Y=0.00 "\\Z16Q\\BA"
		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.05,0.6,0.3);appendimage $Tphase1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Tphase1 ctab= {-pi,pi,RainbowCycle,0}
		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.05,0.9,0.3);appendimage $Iphase1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Iphase1 ctab= {-pi,pi,RainbowCycle,0}

		setActiveSubwindow ##;Display/HOST=#/W=(0,0.25,0.3,0.5);appendimage $Gphase2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Gphase2 ctab= {-pi,pi,RainbowCycle,0};;TextBox/C/N=text0/O=90/F=0/A=LC/X=-20.00/Y=0.00 "\\Z16Q\\BB"
		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.25,0.6,0.5);appendimage $Tphase2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Tphase2 ctab= {-pi,pi,RainbowCycle,0}
		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.25,0.9,0.5);appendimage $Iphase2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Iphase2 ctab= {-pi,pi,RainbowCycle,0}

		setActiveSubwindow ##;Display/HOST=#/W=(0,0.5,0.3,0.75);appendimage $Zphase1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Zphase1 ctab= {-pi,pi,RainbowCycle,0};TextBox/C/N=text0/O=90/F=0/A=LC/X=-20.00/Y=0.00 "\\Z16Q\\BA"
		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.5,0.6,0.75);appendimage $Rphase1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Rphase1 ctab= {-pi,pi,RainbowCycle,0}
		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.5,0.9,0.75);appendimage $Rhophase1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Rhophase1 ctab= {-pi,pi,RainbowCycle,0}

		setActiveSubwindow ##;Display/HOST=#/W=(0,0.7,0.3,0.95);appendimage $Zphase2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Zphase2 ctab= {-pi,pi,RainbowCycle,0};TextBox/C/N=text0/O=90/F=0/A=LC/X=-20.00/Y=0.00 "\\Z16Q\\BB"
		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.7,0.6,0.95);appendimage $Rphase2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Rphase2 ctab= {-pi,pi,RainbowCycle,0};ColorScale/C/N=text0/F=0/A=MB/X=0.00/Y=-40.00 vert=0,frame=0.00,image=$Rphase2
		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.7,0.9,0.95);appendimage $Rhophase2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Rhophase2 ctab= {-pi,pi,RainbowCycle,0}
		setActiveSubwindow ##
		//ResumeUpdate
		ckfig_child(winname(0,1))
		TextBox/C/N=text0/F=0/A=MC/X=-29.00/Y=45.00 "\\Z16 g(r,V)"
		TextBox/C/N=text1/F=0/A=MC/X=1.00/Y=45.00 "\\Z16 T(r,V)"
		TextBox/C/N=text2/F=0/A=MC/X=31.00/Y=45.00 "\\Z16 I(r,V)"

		TextBox/C/N=text3/F=0/A=MC/X=-29.00/Y=0 "\\Z16 Z(r,V) = g(r,V)/g(r,-V)"
		TextBox/C/N=text4/F=0/A=MC/X=1.00/Y=0 "\\Z16 R(r,V) = I(r,V)/I(r,-V)"
		TextBox/C/N=text5/F=0/A=MC/X=31.00/Y=0 "\\Z16 ρ(r,V) = I(r,V)-I(r,-V) "

		Display;modifygraph width=550,height=(4*550/3)
		//** SetVariable of Layer energy
		//SetVariable setvarz_consmli title="Z",size={65,14},value=z_cons,proc=SetVarProc_Cons3dplotmli
		//SetVariable setvarz_consmli limits={dimoffset($mat3dn_cons,zn_cons),(dimoffset($mat3dn_cons,zn_cons)+dimdelta($mat3dn_cons,zn_cons)*(dimsize($mat3dn_cons,zn_cons)-1)),dimdelta($mat3dn_cons,zn_cons)}

		//SetVariable setvarz_conavedia title="W",help={"The real-space Gaussian FWHM is W/pi in axis units."},size={85,15},value=avedia_3dplot,proc=SetVarProc_avedia_3dplot

		Display/HOST=#/W=(0,0.05,0.3,0.3);appendimage $Gamp1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/O=90/F=0/A=LC/X=-20.00/Y=0.00 "\\Z16Q\\BA";ModifyImage $Gamp1 ctab= {*,*,VioletOrangeYellow,0}
		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.05,0.6,0.3);appendimage $Tamp1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Tamp1 ctab= {*,*,VioletOrangeYellow,0}
		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.05,0.9,0.3);appendimage $Iamp1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Iamp1 ctab= {*,*,VioletOrangeYellow,0}

		setActiveSubwindow ##;Display/HOST=#/W=(0,0.25,0.3,0.5);appendimage $Gamp2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/O=90/F=0/A=LC/X=-20.00/Y=0.00 "\\Z16Q\\BB";ModifyImage $Gamp2 ctab= {*,*,VioletOrangeYellow,0}
		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.25,0.6,0.5);appendimage $Tamp2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Tamp2 ctab= {*,*,VioletOrangeYellow,0}
		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.25,0.9,0.5);appendimage $Iamp2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Iamp2 ctab= {*,*,VioletOrangeYellow,0}

		setActiveSubwindow ##;Display/HOST=#/W=(0,0.5,0.3,0.75);appendimage $Zamp1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/O=90/F=0/A=LC/X=-20.00/Y=0.00 "\\Z16Q\\BA";ModifyImage $Zamp1 ctab= {*,*,VioletOrangeYellow,0}
		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.5,0.6,0.75);appendimage $Ramp1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Ramp1 ctab= {*,*,VioletOrangeYellow,0}
		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.5,0.9,0.75);appendimage $Rhoamp1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Rhoamp1 ctab= {*,*,VioletOrangeYellow,0}

		setActiveSubwindow ##;Display/HOST=#/W=(0,0.7,0.3,0.95);appendimage $Zamp2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/O=90/F=0/A=LC/X=-20.00/Y=0.00 "\\Z16Q\\BB";ModifyImage $Zamp2 ctab= {*,*,VioletOrangeYellow,0}
		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.7,0.6,0.95);appendimage $Ramp2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ColorScale/C/N=text0/F=0/A=MB/X=0.00/Y=-40.00 vert=0,frame=0.00,image=$Ramp2;ModifyImage $Ramp2 ctab= {*,*,VioletOrangeYellow,0}
		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.7,0.9,0.95);appendimage $Rhoamp2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $Rhoamp2 ctab= {*,*,VioletOrangeYellow,0}
		setActiveSubwindow ##
		//ResumeUpdate
		ckfig_child(winname(0,1))
		TextBox/C/N=text0/F=0/A=MC/X=-29.00/Y=45.00 "\\Z16 g(r,V)"
		TextBox/C/N=text1/F=0/A=MC/X=1.00/Y=45.00 "\\Z16 T(r,V)"
		TextBox/C/N=text2/F=0/A=MC/X=31.00/Y=45.00 "\\Z16 I(r,V)"

		TextBox/C/N=text3/F=0/A=MC/X=-29.00/Y=0 "\\Z16 Z(r,V) = g(r,V)/g(r,-V)"
		TextBox/C/N=text4/F=0/A=MC/X=1.00/Y=0 "\\Z16 R(r,V) = I(r,V)/I(r,-V)"
		TextBox/C/N=text5/F=0/A=MC/X=31.00/Y=0 "\\Z16 ρ(r,V) = I(r,V)-I(r,-V) "

		tilewindows/WINS=stringfromList(0,replaceString("#",grabwinchild(Rhophase1),";"))/R/w=(28.5,0,60,100)/A=(1,1)
		tilewindows/WINS=stringfromList(0,replaceString("#",grabwinchild(Rhoamp1),";"))/R/w=(64.5,0,100,100)/A=(1,1)
		tilewindows/WINS=grabwinnonew(sliceg)/R/w=(3,0,60,100)/A=(1,1)
end
Function t2dlockinmulti(sel)
	variable sel
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G z_cons
	variable/G avedia_3dplot = 1.1*dimsize($mat3dn_cons,0)*dimdelta($mat3dn_cons,0)/2//**********************
	variable Z_constp=(z_cons-dimoffset($mat3dn_cons,zn_cons))/dimdelta($mat3dn_cons,zn_cons)

	string QA_in3dplot
	string QB_in3dplot
	if (sel == 1)
		QA_in3dplot="GlobalQA"
		QB_in3dplot="GlobalQB"
	endif
	if (sel == 0)
		QA_in3dplot="QA_in3dplot"
		QB_in3dplot="QB_in3dplot"
	endif
	wave QAw = $QA_in3dplot
	wave QBw = $QB_in3dplot

	//** Auto ordering layer index
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn_cons)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum

	string barename = KP_GridStemFromG(mat3dn_cons)
	String bare3d

	//** g(r,V)
		bare3d = mat3dn_cons
		string sliceg = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceg
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceg
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceg
		wave slicegw = $sliceg
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			slicegw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			slicegw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			slicegw[][]=bare3dw[p][q][Z_constp]
		endif
		//f_for3dmulti($sliceg)
		//String FFTg = sliceg+"_FFT"+"_Modula"
		lockinp3dp(sliceg,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)
	//** T(r,V)
		string sliceT = barename+"_T"
		levelimage2($sliceT,10)
		//f_for3dmulti($sliceT)
		//String FFTT = sliceT+"_FFT"+"_Modula"
		lockinp3dp(sliceT,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)

	//** I(r,V)
		bare3d = barename+"_I"
		string sliceI = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceI
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceI
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceI
		wave sliceIw = $sliceI
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceIw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceIw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceIw[][]=bare3dw[p][q][Z_constp]
		endif
		//f_for3dmulti($sliceI)
		//String FFTI = sliceI+"_FFT"+"_Modula"
		lockinp3dp(sliceI,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)


	//** Z(r,V)
		bare3d = mat3dn_cons+"_Z_map"
		string sliceZ = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceZ
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceZ
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceZ
		wave sliceZw = $sliceZ
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceZw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceZw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceZw[][]=bare3dw[p][q][Z_constp]
		endif
		//f_for3dmulti($sliceZ)
		//String FFTZ = sliceZ+"_FFT"+"_Modula"

		lockinp3dp(sliceZ,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)

	//** R(r,V)
		bare3d = mat3dn_cons+"_R_map"
		string sliceR = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceR
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceR
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceR
		wave sliceRw = $sliceR
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceRw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceRw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceRw[][]=bare3dw[p][q][Z_constp]
		endif
		//f_for3dmulti($sliceR)
		//String FFTR = sliceR+"_FFT"+"_Modula"
		lockinp3dp(sliceR,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)


	//** Rho(r,V)
		bare3d = mat3dn_cons+"_Rho_map"
		string sliceRho = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceRho
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceRho
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceRho
		wave sliceRhow = $sliceRho
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceRhow[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceRhow[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceRhow[][]=bare3dw[p][q][Z_constp]
		endif
		//f_for3dmulti($sliceRho)
		//String FFTRho = sliceRho+"_FFT"+"_Modula"
		lockinp3dp(sliceRho,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)
end


Function SetVarProc_Cons3dplotmli(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_Cons3dplotmli","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29


	string/G mat3dn_cons
	variable/G avedia_3dplot
	string barename = KP_GridStemFromG(mat3dn_cons)

	variable/G sel_multiM_3Dplot
	variable sel = sel_multiM_3Dplot
	string QA_in3dplot
	string QB_in3dplot
	if (sel == 1)
		QA_in3dplot="GlobalQA"
		QB_in3dplot="GlobalQB"
	endif
	if (sel == 0)
		QA_in3dplot="QA_in3dplot"
		QB_in3dplot="QB_in3dplot"
	endif
	wave QAw = $QA_in3dplot
	wave QBw = $QB_in3dplot



	String bare3d
	variable/G z_cons

	//** Indicative line
	string Zpp = "Zpp_"+mat3dn_cons
	wave zppw = $zpp
	Zppw=z_cons

	//Update multi-2d-lock-in
	variable/G zn_cons
	variable Z_constp=(z_cons-dimoffset($mat3dn_cons,zn_cons))/dimdelta($mat3dn_cons,zn_cons)


	//** Auto ordering layer index
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn_cons)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum


	//** g(r,V)
		bare3d = mat3dn_cons
		string sliceg = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceg
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceg
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceg
		wave slicegw = $sliceg
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			slicegw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			slicegw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			slicegw[][]=bare3dw[p][q][Z_constp]
		endif
		//f_for3dmulti($sliceg)
		//String FFTg = sliceg+"_FFT"+"_Modula"
		lockinp3dp(sliceg,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)
	//** T(r,V)
		string sliceT = barename+"_T"
		levelimage2($sliceT,10)
		//f_for3dmulti($sliceT)
		//String FFTT = sliceT+"_FFT"+"_Modula"
		lockinp3dp(sliceT,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)

	//** I(r,V)
		bare3d = barename+"_I"
		string sliceI = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceI
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceI
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceI
		wave sliceIw = $sliceI
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceIw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceIw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceIw[][]=bare3dw[p][q][Z_constp]
		endif
		//f_for3dmulti($sliceI)
		//String FFTI = sliceI+"_FFT"+"_Modula"
		lockinp3dp(sliceI,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)


	//** Z(r,V)
		bare3d = mat3dn_cons+"_Z_map"
		string sliceZ = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceZ
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceZ
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceZ
		wave sliceZw = $sliceZ
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceZw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceZw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceZw[][]=bare3dw[p][q][Z_constp]
		endif
		//f_for3dmulti($sliceZ)
		//String FFTZ = sliceZ+"_FFT"+"_Modula"

		lockinp3dp(sliceZ,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)

	//** R(r,V)
		bare3d = mat3dn_cons+"_R_map"
		string sliceR = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceR
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceR
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceR
		wave sliceRw = $sliceR
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceRw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceRw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceRw[][]=bare3dw[p][q][Z_constp]
		endif
		//f_for3dmulti($sliceR)
		//String FFTR = sliceR+"_FFT"+"_Modula"
		lockinp3dp(sliceR,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)


	//** Rho(r,V)
		bare3d = mat3dn_cons+"_Rho_map"
		string sliceRho = "Zslice_"+bare3d
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceRho
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceRho
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceRho
		wave sliceRhow = $sliceRho
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			sliceRhow[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			sliceRhow[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			sliceRhow[][]=bare3dw[p][q][Z_constp]
		endif
		//f_for3dmulti($sliceRho)
		//String FFTRho = sliceRho+"_FFT"+"_Modula"
		lockinp3dp(sliceRho,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)
end

Function SetVarProc_avedia_3dplot(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_avedia_3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	string/G mat3dn_cons
	variable/G avedia_3dplot
	string barename = KP_GridStemFromG(mat3dn_cons)


	variable/G sel_multiM_3Dplot
	variable sel = sel_multiM_3Dplot
	string QA_in3dplot
	string QB_in3dplot
	if (sel == 1)
		QA_in3dplot="GlobalQA"
		QB_in3dplot="GlobalQB"
	endif
	if (sel == 0)
		QA_in3dplot="QA_in3dplot"
		QB_in3dplot="QB_in3dplot"
	endif
	wave QAw = $QA_in3dplot
	wave QBw = $QB_in3dplot


	String bare3d

	//Update multi-2d-lock-in
	//** g(r,V)
		bare3d = mat3dn_cons
		string sliceg = "Zslice_"+bare3d
		lockinp3dp(sliceg,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)
	//** T(r,V)
		string sliceT = barename+"_T"
		lockinp3dp(sliceT,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)

	//** I(r,V)
		bare3d = barename+"_I"
		string sliceI = "Zslice_"+bare3d
		lockinp3dp(sliceI,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)

	//** Z(r,V)
		bare3d = mat3dn_cons+"_Z_map"
		string sliceZ = "Zslice_"+bare3d
		lockinp3dp(sliceZ,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)

	//** R(r,V)
		bare3d = mat3dn_cons+"_R_map"
		string sliceR = "Zslice_"+bare3d
		lockinp3dp(sliceR,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)

	//** Rho(r,V)
		bare3d = mat3dn_cons+"_Rho_map"
		string sliceRho = "Zslice_"+bare3d
		lockinp3dp(sliceRho,2*pi*QAw[0],2*pi*QAw[1],2*pi*QBw[0],2*pi*QBw[1],avedia_3dplot)
end

Function lockinp3dp(name,qx1,qy1,qx2,qy2,avedia)
	String name    // the data to be manipulated
	variable qx1   // The FFT value of the vector, conversion (1/a), the scaled value directly readed from igor FFT image.
	variable qy1
	variable qx2
	variable qy2
	variable avedia //Gaussian W (real-space FWHM = W/pi)


	wave namew =  $name
	variable widthq
	widthq=(2*sqrt(ln(2)))/avedia

	//** Norm Data ********************************************
		String normdata = name+"_normdata"
		duplicate/o namew $normdata
		wave normdataw = $normdata
		normdataw = 1
		string normdataFFT = normdata+"_FFT"
		FFT/PAD={3*dimsize(namew,0),3*dimsize(namew,1)}/OUT=1/DEST=$normdataFFT  normdataw
		wave/c normdataFFTw = $normdataFFT

		normdataFFTw*=(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
		//normdataFFTw*=exp((-x^2-y^2)/(widthq^2))
		string normdataiff = normdata+"_IFF"
		IFFT/DEST=$normdataiff  normdataFFTw
		wave normdataiffw =$normdataiff
		unpadding(name,normdataiffw)
		string afternorm = normdataiff+"_up"
		wave afternormw = $afternorm

	//** Q_A ********************************************
	string tphase1,tamp1
	tphase1 = name+"_phi_A"
	tamp1 = name+"_amp_A"
		//****real part cosine
			String nameFFT1c,namec1c,nameFFTfilter1c,nameiff1c
			namec1c = name+"c1c"
			nameFFT1c = name+"raw_FFT1c"
			nameFFTfilter1c = nameFFT1c+"filter1c"
			nameiff1c = name+"ifft1c"
			duplicate/o namew $namec1c
			wave namec1cw = $namec1c
			namec1cw=namew*cos(qx1*x+qy1*y)
			FFT/PAD={3*dimsize(namew,0),3*dimsize(namew,1)}/OUT=1/DEST=$nameFFT1c  namec1cw
			wave/c nameFFT1cw = $nameFFT1c
			//di(nameFFT1cw)
			duplicate/c/o nameFFT1cw $nameFFTfilter1c
			wave/c nameFFTfilter1cw=$nameFFTfilter1c
			nameFFTfilter1cw=nameFFT1cw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			//nameFFTfilter1cw=nameFFT1cw*exp((-x^2-y^2)/(widthq^2))

			IFFT/DEST=$nameiff1c  nameFFTfilter1cw
			wave nameiff1cw=$nameiff1c

			unpadding(name,nameiff1cw)
			string afterup1c = nameiff1c+"_up"
			wave afterup1cw = $afterup1c
			//di(afterup1cw)

		//****Imag part cosine
			String nameFFT1s,namec1s,nameFFTfilter1s,nameiff1s
			namec1s = name+"c1s"
			nameFFT1s = name+"raw_FFT1s"
			nameFFTfilter1s = nameFFT1s+"filter1s"
			nameiff1s = name+"ifft1s"
			duplicate/o namew $namec1s
			wave namec1sw = $namec1s
			namec1sw=namew*sin(qx1*x+qy1*y)
			FFT/PAD={3*dimsize(namew,0),3*dimsize(namew,1)}/OUT=1/DEST=$nameFFT1s  namec1sw
			wave/c nameFFT1sw = $nameFFT1s
			//di(nameFFT1sw)
			duplicate/c/o nameFFT1sw $nameFFTfilter1s
			wave/c nameFFTfilter1sw=$nameFFTfilter1s
			nameFFTfilter1sw=nameFFT1sw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			//nameFFTfilter1sw=nameFFT1sw*exp((-x^2-y^2)/(widthq^2))
			IFFT/DEST=$nameiff1s  nameFFTfilter1sw
			wave nameiff1sw=$nameiff1s

			unpadding(name,nameiff1sw)
			string afterup1s = nameiff1s+"_up"
			wave afterup1sw = $afterup1s
			//di(afterup1sw)

	    //****calculate phase field theta1(r)
			duplicate/o namew $tphase1
			wave tphase1w = $tphase1
			//tphase1w=atan2(afterup1sw,afterup1cw)
			tphase1w=atan2(afterup1sw/afternormw,afterup1cw/afternormw)


		//****calculate amplitude field A1(r)
			duplicate/o namew $tamp1
			wave tamp1w = $tamp1
			tamp1w=sqrt((afterup1sw/afternormw)^2+(afterup1cw/afternormw)^2)
			//tamp1w=sqrt((afterup1sw)^2+(afterup1cw)^2)


	//** Q_B ********************************************
	string tphase2,tamp2
	tphase2 = name+"_phi_B"
	tamp2 = name+"_amp_B"

		//****real part cosine
			String nameFFT2c,namec2c,nameFFTfilter2c,nameiff2c
			namec2c = name+"c2c"
			nameFFT2c = name+"raw_FFT2c"
			nameFFTfilter2c = nameFFT2c+"filter2c"
			nameiff2c = name+"ifft2c"
			duplicate/o namew $namec2c
			wave namec2cw = $namec2c
			namec2cw=namew*cos(qx2*x+qy2*y)
			FFT/PAD={3*dimsize(namew,0),3*dimsize(namew,1)}/OUT=1/DEST=$nameFFT2c  namec2cw
			wave/c nameFFT2cw = $nameFFT2c
			//di(nameFFT2cw)
			duplicate/c/o nameFFT2cw $nameFFTfilter2c
			wave/c nameFFTfilter2cw=$nameFFTfilter2c
			nameFFTfilter2cw=nameFFT2cw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			//nameFFTfilter2cw=nameFFT2cw*exp((-x^2-y^2)/(widthq^2))
			IFFT/DEST=$nameiff2c  nameFFTfilter2cw
			wave nameiff2cw=$nameiff2c

			unpadding(name,nameiff2cw)
			string afterup2c = nameiff2c+"_up"
			wave afterup2cw = $afterup2c
			//di(afterup2cw)

		//****Imag part cosine
			String nameFFT2s,namec2s,nameFFTfilter2s,nameiff2s
			namec2s = name+"c2s"
			nameFFT2s = name+"raw_FFT2s"
			nameFFTfilter2s = nameFFT2s+"filter2s"
			nameiff2s = name+"ifft2s"
			duplicate/o namew $namec2s
			wave namec2sw = $namec2s
			namec2sw=namew*sin(qx2*x+qy2*y)
			FFT/PAD={3*dimsize(namew,0),3*dimsize(namew,1)}/OUT=1/DEST=$nameFFT2s  namec2sw
			wave/c nameFFT2sw = $nameFFT2s
			//di(nameFFT2sw)
			duplicate/c/o nameFFT2sw $nameFFTfilter2s
			wave/c nameFFTfilter2sw=$nameFFTfilter2s
			nameFFTfilter2sw=nameFFT2sw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			//nameFFTfilter2sw=nameFFT2sw*exp((-x^2-y^2)/(widthq^2))
			IFFT/DEST=$nameiff2s  nameFFTfilter2sw
			wave nameiff2sw=$nameiff2s

			unpadding(name,nameiff2sw)
			string afterup2s = nameiff2s+"_up"
			wave afterup2sw = $afterup2s
			//di(afterup2sw)

	    //****calculate phase field
			duplicate/o namew $tphase2
			wave tphase2w = $tphase2
			//tphase2w=atan2(afterup2sw,afterup2cw)
			tphase2w=atan2(afterup2sw/afternormw,afterup2cw/afternormw)

		//****calculate amplitude field A1(r)
			duplicate/o namew $tamp2
			wave tamp2w = $tamp2
			tamp2w=sqrt((afterup2sw/afternormw)^2+(afterup2cw/afternormw)^2)
			//tamp2w=sqrt((afterup2sw)^2+(afterup2cw)^2)

	//****calculate amplitude Anisotropy Field F(r)
		String Fmat = name+"_Fr"
			duplicate/o namew $Fmat
			wave Fmatw = $Fmat
			Fmatw=(tamp1w - tamp2w)/(tamp2w+tamp1w)
			//tamp2w=sqrt((afterup2sw)^2+(afterup2cw)^2)

end


////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Lattice segregation  }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_ls3dcons(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_ls3dcons","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "ffc3dpls()"
End
Proc ffc3dpls(topo)
	string topo =stringfromlist(0,getall2dwave())
	PROMPT topo,"Name of Topograph (The wave from which lattice location can be extracted)"
	RQL_Event("args","ffc3dpls","topo="+RQL_S(topo),1) // RQL29
	string/G Topo_cons = topo
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G z_cons
	String slicename = "Zslice_"+mat3dn_cons
	//string barename = replaceString("_G",mat3dn_cons,"")
	//string sliceT = barename+"_T"

	ff3dpls($topo,2)
	string aa=topo+"_FFT_Modula_INTER"
//	tilewindows/WINS=grabwinnonew(aa)/R/w=(29.5,0,83,85)/A=(1,1)

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
end

Function ff3dpls(name,sel)
	wave name
	variable sel

	duplicate/o name named
	func_NaN0(named)
	String FFTout
	FFTout = nameofWave(name) + "_FFT"
	if (sel == 1)
		FFT/out=1/DEST=$FFTout cvtcmplx(named)
	endif
	if (sel == 2)
		duplicate/o named nametemp_fft
		imagewindow/O hanning nametemp_fft
		FFT/out=1/DEST=$FFTout cvtcmplx(nametemp_fft)
		killwaves nametemp_fft
	endif
	Complextorealf13dpls($FFTout,1)
	String FFToutm = FFTout+"_Modula"
	killwaves named
	twoDinterpolatexyFFT3dpls(FFToutm,10*dimsize($FFTout,0),10*dimsize($FFTout,1))
//	Modifygraph width=200,height=200
	//ShowInfo

//	Button Map793dls title="Get A",proc=ButtonProc_GPAc3dpls
//	Button Map803dls title="Get B",proc=ButtonProc_GPBc3dpls
//	Button Symx123dls title="Lattice Segregation",size={150,20},proc=ButtonProc_latticesergeon3d
    String peakHostM=WinName(0,1)
    DoWindow/T $peakHostM,"Lattice peaks   /   "+NameOfWave(name)
    Variable peakAspectM=abs(DimDelta(name,1)*DimSize(name,1)/(DimDelta(name,0)*DimSize(name,0)))
    ModifyGraph height=min(636,720/peakAspectM),width={Plan,1,bottom,left},margin(top)=62
    Button Map793dls title="Get A",pos={12,9},size={84,22},fsize=12,proc=ButtonProc_GPAc3dpls
    Button Map803dls title="Get B",pos={106,9},size={84,22},fsize=12,proc=ButtonProc_GPBc3dpls
    Button Symx123dls title="Lattice Segregation",pos={200,9},size={155,22},fsize=12,fColor=(65535,58982,39321),proc=ButtonProc_latticesergeon3d
    TitleBox peakHelpM pos={12,37},frame=0,fsize=11,title="Box a Bragg peak and click Get A, then repeat for B."

	//killwaves
		String namec
		namec = "c_"+nameofwave(name)
		string FFToutm1 = FFToutm+"1"
		killwaves $FFTout $namec  $FFToutm1 //$FFToutm
end

Function Complextorealf13dpls(name1w,select)
	wave name1w
	variable select
	string name
	string name1 = nameOfWave(name1w)
	if (select==1)
		name=name1+"_Modula"
		make/o/N=(dimsize(name1w,0),dimsize(name1w,1)) $name
		wave namew = $name
		namew=sqrt(real(name1w)^2+imag(name1w)^2)
	endif
	setscale/i x,dimoffset(name1w,0),dimoffset(name1w,0)+dimdelta(name1w,0)*(dimsize(name1w,0)-1),"",namew
	setscale/i y,dimoffset(name1w,1),dimoffset(name1w,1)+dimdelta(name1w,1)*(dimsize(name1w,1)-1),"",namew
end

Function twoDinterpolatexyFFT3dpls(name,xpoint,ypoint)
	string name
	variable xpoint
	variable ypoint

	variable i
	variable j
	variable k
	variable sizex, sizey
	string curve1,curve2,curve11,curve22,name1,name2
	wave namew=$name
	sizex=dimsize(namew,0)
	sizey=dimsize(namew,1)
	i=0
	do
		curve1="curve1_"+num2str(i)
		curve11="curve1L_"+num2str(i)

		make/O/N=(sizey) $curve1
		wave curve1w = $curve1

		curve1w[]=namew[i][p]
		interpolate2/n=(ypoint) /t=1/Y=$curve11 $curve1
		killwaves curve1w
		i+=1
	while(i<sizex)
	name1=name+"1"
	make/O/N=(sizex,ypoint) $name1
	wave name1w = $name1
	makematrix2(name1,sizex,ypoint)
	//display;appendimage name1w

	j=0
	do
		curve2="curve2_"+num2str(j)
		curve22="curve2L_"+num2str(j)

		make/O/N=(sizex) $curve2
		wave curve2w = $curve2

		curve2w[]=name1w[p][j]
		interpolate2/n=(xpoint) /t=1/Y=$curve22 $curve2
		killwaves curve2w
		j+=1
	while(j<ypoint)
	name2=name+"_INTER"
	make/O/N=(xpoint,ypoint) $name2
	makematrix3(name2,xpoint,ypoint)
	setscale/I x,dimoffset($name,0),dimoffset($name,0)+dimdelta($name,0)*(dimsize($name,0)-1),""$name2
	setscale/I y,dimoffset($name,1),dimoffset($name,1)+dimdelta($name,1)*(dimsize($name,1)-1),""$name2

	CheckDisplayed $name2
	if (V_flag == 1)
		print "display;appendimage " + name2+";ModifyGraph width={Plan,1,bottom,left}"
	else
	endif
	killwindow $grabwin2(name2)
	dilf($name2)
	wavestats/Q $name2
	color3s($name2,30)
end
///////////////////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_GPAc3dpls(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_GPAc3dpls","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "gpac3dpls()"
end
Proc gpac3dpls()
	RQL_Event("proc","gpac3dpls","",1) // RQL29
	//string name="Zslice_" +mat3dn_cons+"_FFT_Modula_INTER"
	//string barename = replaceString("_G",mat3dn_cons,"")
	//string sliceT = barename+"_T"
	//string name = sliceT+"_FFT_Modula_INTER"
	string name = Topo_cons+"_FFT_Modula_INTER"
	Gpa3dpls(name)
End
Function/Wave GpA3dpls(name111)
	String name111
	//string nameraw
	GetMarquee left, bottom
	RQL_Event("region","GpA3dpls","left="+RQL_N(V_left) + ", " + "right="+RQL_N(V_right) + ", " + "bottom="+RQL_N(V_bottom) + ", " + "top="+RQL_N(V_top),1) // RQL29

	wave name111w = $name111
	String name1111 = name111+"_f"
	duplicate/o name111w $name1111
	wave name1111w=$name1111
	name1111w=nan;
	//CurveFit/Q gauss2D name111w[pcsr(A),pcsr(b)][qcsr(A),qcsr(b)] /D=name1111w[pcsr(A),pcsr(b)][qcsr(A),qcsr(b)];
	CurveFit/Q gauss2D name111w(V_left,V_right)(V_bottom,V_top) /D=name1111w(V_left,V_right)(V_bottom,V_top);

	//AppendMatrixContour $name1111
	variable xa_G, ya_G, wx,wy
	string W_coef = "W_coef"
	wave W_coefw = $W_coef
	xa_G = W_coefw[2]
	ya_G = W_coefw[4]
	wx = W_coefw[3]
	wy = W_coefw[5]
	//Print "Coordiante (x,y) from Figure is ("+num2str(xa_G)+","+num2str(ya_G)+")."
	//SVAR namefftraw = $namefftraw
	string/G mat3dn_cons
	//String slicename = "Zslice_"+mat3dn_cons
	//string barename = replaceString("_G",mat3dn_cons,"")
	//string sliceT = barename+"_T"
	string/G Topo_cons
	String cpickas = Topo_cons+"_QA"
		//print cpickas
	make/N=4/o $cpickas
	wave cpicka = $cpickas
	cpicka[0] = xa_G
	cpicka[1] = ya_G
	cpicka[2] = wx
	cpicka[3] = wy
	//Print "Qa got. Qa = ("+num2str(xa_G)+","+num2str(ya_G)+")"
	TextBox/C/N=text0/F=0/A=LB/X=0.00/Y=0.00 "Qa got. Qa = ("+num2str(xa_G)+","+num2str(ya_G)+")"
	string Fitq1x ="getq1x"
	string Fitq1y ="getq1y"
	make/N=1/o $Fitq1x
	make/N=1/o $Fitq1y
	wave Fitq1xw = $Fitq1x
	wave Fitq1yw = $Fitq1y
	Fitq1xw[0] = xa_G
	Fitq1yw[0] = ya_G
	if(ckwaveonfig(winname(0,1),Fitq1y)==0)
		appendtograph Fitq1yw vs Fitq1xw
		ModifyGraph mode=3,marker=1,rgb=(65535,0,0), mrkThick=1
	endif
	Return cpicka
end
////////////////////////////////////////////////
Function ButtonProc_GpBc3dpls(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_GpBc3dpls","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "gpbc3dpls()"
end

Proc gpbc3dpls()
	RQL_Event("proc","gpbc3dpls","",1) // RQL29
	//string name="Zslice_" +mat3dn_cons+"_FFT_Modula_INTER"
	//string barename = replaceString("_G",mat3dn_cons,"")
	//string sliceT = barename+"_T"
	//string name = sliceT+"_FFT_Modula_INTER"
	string name = Topo_cons+"_FFT_Modula_INTER"
	GpB3dpls(name)
End
Function/Wave GpB3dpls(name111)
	String name111
	string nameraw
	wave name111w = $name111
	String name1111 = name111+"_f"
	duplicate/o name111w $name1111
	wave name1111w=$name1111
	name1111w=nan;
	GetMarquee left, bottom
	RQL_Event("region","GpB3dpls","left="+RQL_N(V_left) + ", " + "right="+RQL_N(V_right) + ", " + "bottom="+RQL_N(V_bottom) + ", " + "top="+RQL_N(V_top),1) // RQL29
	CurveFit/Q gauss2D name111w(V_left,V_right)(V_bottom,V_top) /D=name1111w(V_left,V_right)(V_bottom,V_top);


	variable xa_G, ya_G, wx,wy
	string W_coef = "W_coef"
	wave W_coefw = $W_coef
	xa_G = W_coefw[2]
	ya_G = W_coefw[4]
	wx = W_coefw[3]
	wy = W_coefw[5]
	//Print "Coordiante (x,y) from Figure is ("+num2str(xa_G)+","+num2str(ya_G)+")."
	//SVAR namefftraw = $namefftraw
	string/G mat3dn_cons
	//String slicename = "Zslice_"+mat3dn_cons
	//string barename = replaceString("_G",mat3dn_cons,"")
	//string sliceT = barename+"_T"
	string/G Topo_cons
	String cpickbs = Topo_cons+"_QB"
	//String cpickbs = "QB_in3dplotls"
	make/N=4/o $cpickbs
	wave cpickb = $cpickbs
	cpickb[0] = xa_G
	cpickb[1] = ya_G
	cpickb[2] = wx
	cpickb[3] = wy
	//Print "Qb got. Qb = ("+num2str(xa_G)+","+num2str(ya_G)+")"
	TextBox/C/N=text1/F=0/A=LB/X=0.00/Y=10.00 "Qb got. Qb = ("+num2str(xa_G)+","+num2str(ya_G)+")"
	string Fitq1x ="getq2x"
	string Fitq1y ="getq2y"
	make/N=1/o $Fitq1x
	make/N=1/o $Fitq1y
	wave Fitq1xw = $Fitq1x
	wave Fitq1yw = $Fitq1y
	Fitq1xw[0] = xa_G
	Fitq1yw[0] = ya_G
	if(ckwaveonfig(winname(0,1),Fitq1y)==0)
		appendtograph Fitq1yw vs Fitq1xw
		ModifyGraph mode=3,marker=1,rgb=(65535,0,0), mrkThick=1
	endif
	Return cpickb
end

/////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_latticesergeon3d(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_latticesergeon3d","ctrlName="+RQL_S(ctrlName),1) // RQL29
	string/G mat3dn_cons
	variable/G zn_cons
	variable/G z_cons
	RQL_Event("state","ButtonProc_latticesergeon3d","mat3dn_cons="+RQL_S(mat3dn_cons) + ", " + "zn_cons="+RQL_N(zn_cons) + ", " + "z_cons="+RQL_N(z_cons),1) // RQL29
	variable/G avedia_3dplot = 1.1*dimsize($mat3dn_cons,0)*dimdelta($mat3dn_cons,0)/2//**********************
	variable Z_constp=(z_cons-dimoffset($mat3dn_cons,zn_cons))/dimdelta($mat3dn_cons,zn_cons)
	string/G Topo_cons

	RQL_Event("state","ButtonProc_latticesergeon3d","Topo_cons="+RQL_S(Topo_cons),1) // RQL29
	string barename = KP_GridStemFromG(mat3dn_cons)
	//string sliceT = barename+"_T"
	String cpickas = Topo_cons+"_QA"
	String cpickbs = Topo_cons+"_QB"

	string QA_in3dplot=cpickas
	wave QAw = $QA_in3dplot
	string QB_in3dplot=cpickbs
	wave QBw = $QB_in3dplot

	//** Auto ordering layer index
		make/o/N=3 ordernum ={0,1,2}
		ordernum=abs(ordernum-zn_cons)
		wavestats/Q ordernum
		ordernum={0,1,2}
		DeletePoints V_minloc,1, ordernum
		wavestats/Q ordernum
		variable xn = ordernum[V_minloc]
		variable yn = ordernum[V_maxloc]
		killwaves ordernum

	String bare3d
	//** g(r,V)
		bare3d = mat3dn_cons
		string sliceg = "Zslice_"+mat3dn_cons
		make/o/N=(dimsize($bare3d,xn),dimsize($bare3d,yn)) $sliceg
		setscale/p x,dimoffset($bare3d,xn),dimdelta($bare3d,xn),"",$sliceg
		setscale/p y,dimoffset($bare3d,yn),dimdelta($bare3d,yn),"",$sliceg
		wave slicegw = $sliceg
		wave bare3dw = $bare3d
		if(zn_cons == 0)
			slicegw[][]=bare3dw[Z_constp][p][q]
		endif
		if(zn_cons == 1)
			slicegw[][]=bare3dw[p][Z_constp][q]
		endif
		if(zn_cons == 2)
			slicegw[][]=bare3dw[p][q][Z_constp]
		endif
		//f_for3dmulti($sliceg)
		//String FFTg = sliceg+"_FFT"+"_Modula"
		LS22(sliceg,Topo_cons)
		string graphname ="Getref_"+topo_cons
		string graphname1 ="Segregated_"+sliceg
//		Modifygraph/W=$graphname width=500*0.8,height=650*0.7
//		tilewindows/WINS=graphname/R/w=(3,53,100,100)/A=(1,1)
//		tilewindows/WINS=graphname1/R/w=(30,0,100,100)/A=(1,1)
//		tilewindows/WINS=winname(0,2)/R/w=(30,72,53,100)/A=(1,1)

	string slicename = "Zslice_"+mat3dn_cons
	variable/G contour_3dplot = 0
//	SetVariable appendmatrix win=$grabwinnonew(slicename), title="Ctr",size={65,14},value=contour_3dplot,limits={0,1,1},proc=SetVarProc_appendmatrix,pos={1,91}
    String gridHostM=grabwinnonew(slicename)
    if (strlen(gridHostM))
        SetVariable appendmatrix win=$gridHostM,title="Lattice contours",size={180,18},fSize=11,value=contour_3dplot,limits={0,1,1},proc=SetVarProc_appendmatrix,pos={14,603}
    endif
end

Function SetVarProc_appendmatrix(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_appendmatrix","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	variable/G contour_3dplot

	string/G mat3dn_cons
	variable/G zn_cons
	variable/G z_cons
	//variable/G avedia_3dplot = 1.1*dimsize($mat3dn_cons,0)*dimdelta($mat3dn_cons,0)/2//**********************
	//variable Z_constp=(z_cons-dimoffset($mat3dn_cons,zn_cons))/dimdelta($mat3dn_cons,zn_cons)
	//string/G Topo_cons

	string barename = KP_GridStemFromG(mat3dn_cons)
	string coutourname = "fit_"+barename+"_T_ftd"
	if (contour_3dplot == 0)
	//AppendMatrixContour fit_g2_003_T_ftd;ModifyContour fit_g2_003_T_ftd autoLevels={0.5,0.5,11}
		RemoveContour $coutourname
		//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
	endif
	if (contour_3dplot == 1)
		AppendMatrixContour $coutourname;ModifyContour $coutourname autoLevels={0.5,0.5,11}
	endif

end

Function color3s_for3dm2(name,tt)
	wave name
	variable tt
	Variable lc,lh
	RQS_ImageColorRange(name,tt,lc,lh)
	ModifyImage/W=$grabwinchild2(nameofwave(name)) $nameofwave(name) ctab={lc,lh,VioletOrangeYellow,0}
end
Function/s grabwinchild2(name)
	string name
 	string fulllist = WinList("*", ";","WIN:1")
	string nn,waveong,cmdn,out,childchild
	out = ""
	variable i,j
	for(i=0; i<itemsinlist(fulllist); i +=1)
        nn= stringfromlist(i, fulllist)
        if(itemsInList(childWindowList(nn)) == 0)
        else
        	j=0
        	do
        		childchild = stringfromlist(j,childWindowList(nn))
        		cmdn="WIN:"+nn+"#"+childchild
        		//print cmdn
        		waveong = stringfromlist(1,WaveList("*", ";",cmdn))  //Only detect the first element.
        		if (CmpStr(name,waveong) == 0)
        			out = nn+"#"+childchild
        		else
        		endif
        	j+=1
        	while(j < itemsInList(childWindowList(nn)))

        endif
    endfor
    Return out
end


////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ MultiFunctional FFT with in a Marquee  }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function PopMenuProc_FFTmarquearea_3dplot(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_FFTmarquearea_3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29

	drawAction delete

	variable/G FFTmarque_3dplot
	FFTmarque_3dplot = popNum // 1 for whole, 2 for in marque
	if (FFTmarque_3dplot == 1)
		DoFFT_3dplot()
	endif
	if (FFTmarque_3dplot == 2)
		DoFFT_3dplot_marquee()
	endif
End

Function Frommarqueegetsubmatrix(name)
	string name
	getmarquee/W=$winname(0,1) left, bottom
	RQL_Event("region","Frommarqueegetsubmatrix","left="+RQL_N(V_left) + ", " + "right="+RQL_N(V_right) + ", " + "bottom="+RQL_N(V_bottom) + ", " + "top="+RQL_N(V_top),2) // RQL29
	variable p1,p2,q1,q2
	string/G mat3dn_cons
	string slicename = "Zslice_"+mat3dn_cons
	p1 = round((v_left-dimoffset($name,0))/dimdelta($name,0))
	p2 = round((v_right-dimoffset($name,0))/dimdelta($name,0))
	q1 = round((v_bottom-dimoffset($name,1))/dimdelta($name,1))
	q2 = round((v_top-dimoffset($name,1))/dimdelta($name,1))

	//print p1,p2,q1,q2
	duplicate/o $name ttop
	duplicate/o $name tempmean
	func_NaN0(tempmean)
	variable meanv=mean(tempmean)
	killwaves tempmean
	variable i,j,haveData=0
	i=0
	do
		j=0
		do
			if(i >= p1 && i <= p2 && j >= q1 && j <= q2)
				haveData = haveData || numtype(ttop[i][j]) == 0
			else
				 ttop[i][j]=meanv
			endif
			j+=1
		while (j<dimsize(ttop,1))
	i+=1
	while(i<dimsize(ttop,0))


	make/N=4/o PartialFFTsel
	PartialFFTsel={V_left,V_right,V_bottom,V_top}

	drawAction delete

	if (waveexists(PartialFFTsel) == 1)
		SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
		DrawRect PartialFFTsel[0],PartialFFTsel[2],PartialFFTsel[1],PartialFFTsel[3]
	endif
	return haveData
end

Function DoFFT_3dplot_marquee()
	String/G FFTWin_3dplot
	variable/G FFTmode_3dplot

	string/G mat3dn_cons
	wave mat3dw = $mat3dn_cons
	variable/G zn_cons

	//** Auto ordering layer index
		variable zn = zn_cons
//		make/o/N=3 ordernum ={0,1,2}
//		ordernum=abs(ordernum-zn)
//		wavestats/Q ordernum
//		ordernum={0,1,2}
//		DeletePoints V_minloc,1, ordernum
//		wavestats/Q ordernum
//		variable xn = ordernum[V_minloc]
//		variable yn = ordernum[V_maxloc]
//		killwaves ordernum
		Variable xn = (zn == 0), yn = 1 + (zn != 2)
		//print num2str(xn)+" "+num2str(yn)

	string Mode
	RQL_Input("DoFFT_3dplot_marquee",mat3dw) // RQL29
	RQL_Event("state","DoFFT_3dplot_marquee","cube="+RQL_W(mat3dw) + ", " + "axis="+RQL_N(zn) + ", " + "window="+RQL_S(FFTWin_3dplot) + ", " + "mode="+RQL_N(FFTmode_3dplot),1) // RQL29
	string win

	//Set mode
	if(mod(FFTmode_3dplot,1) == 0)
		Mode = "/OUT="+num2str(FFTmode_3dplot)
	else
		Mode = "/OUT=1"
		//this is for imag mode rewrite
	endif

	//Set window
	if(cmpstr(FFTWin_3dplot,"None") == 0)
		win = ""
	elseif (cmpstr(FFTWin_3dplot,"") == 0)
	else
		win = "imagewindow/o "+FFTWin_3dplot+" FFTslicetemp"
	endif

	make/O/N=(dimsize($mat3dn_cons,xn),dimsize($mat3dn_cons,yn)) FFTslicetemp
	setscale/p x,dimoffset($mat3dn_cons,xn),dimdelta($mat3dn_cons,xn),"",FFTslicetemp
	setscale/p y,dimoffset($mat3dn_cons,yn),dimdelta($mat3dn_cons,yn),"",FFTslicetemp

	duplicate/o FFTslicetemp FFTslicetemp2
	string ttop

	string FFT3dmatrix = mat3dn_cons+"_FFT3d"
	variable i,haveData


	string FFTout = "FFTdesttemp"
	string body
	body = "FFT"+Mode+"/DEST=FFTdesttemp cvtcmplx(FFTslicetemp)"

	//print body

	if(zn_cons == 0)
			make/O/N=(dimsize($mat3dn_cons,zn),dimsize($mat3dn_cons,xn),dimsize($mat3dn_cons,yn)) $FFT3dmatrix

			wave FFT3dmatrixw = $FFT3dmatrix

			i=0
			do
				FFTslicetemp2[][] = mat3dw[i][p][q]
				haveData = frommarqueegetsubmatrix("FFTslicetemp2")
				ttop="ttop"
				wave ttopw = $ttop
				FFTslicetemp = ttopw
				func_naN0(FFTslicetemp)
				execute win
				execute body
				wave FFToutw = $FFTout
				if(mod(FFTmode_3dplot,1) == 0)
					FFT3dmatrixw[i][][] = haveData ? FFToutw[q][r] : NaN
				else
					Complextoimag(FFToutw)
					FFT3dmatrixw[i][][] = haveData ? FFToutw[q][r] : NaN
				endif
				i+=1
			while(i<dimsize($mat3dn_cons,zn))
			RQS_SetFFTScale(mat3dw,FFT3dmatrixw,FFToutw,zn,FFTmode_3dplot)
	RQL_Output("DoFFT_3dplot_marquee",FFT3dmatrixw) // RQL29
			killwaves FFToutw FFTslicetemp
	endif

	if(zn_cons == 1)
			make/O/N=(dimsize($mat3dn_cons,xn),dimsize($mat3dn_cons,zn),dimsize($mat3dn_cons,yn)) $FFT3dmatrix

			wave FFT3dmatrixw = $FFT3dmatrix

			i=0
			do
				FFTslicetemp2[][] = mat3dw[p][i][q]
				haveData = frommarqueegetsubmatrix("FFTslicetemp2")
				ttop="ttop"
				wave ttopw = $ttop
				FFTslicetemp = ttopw
				func_naN0(FFTslicetemp)
				//FFTslicetemp[][] = mat3dw[p][i][q]
				execute win
				execute body
				wave FFToutw = $FFTout
				if(mod(FFTmode_3dplot,1) == 0)
					FFT3dmatrixw[][i][] = haveData ? FFToutw[p][r] : NaN
				else
					Complextoimag(FFToutw)
					FFT3dmatrixw[][i][] = haveData ? FFToutw[p][r] : NaN
				endif
				i+=1
			while(i<dimsize($mat3dn_cons,zn))
			RQS_SetFFTScale(mat3dw,FFT3dmatrixw,FFToutw,zn,FFTmode_3dplot)
	RQL_Output("DoFFT_3dplot_marquee",FFT3dmatrixw) // RQL29
			killwaves FFToutw FFTslicetemp
	endif

	if(zn_cons == 2)
			make/O/N=(dimsize($mat3dn_cons,xn),dimsize($mat3dn_cons,yn),dimsize($mat3dn_cons,zn)) $FFT3dmatrix

			wave FFT3dmatrixw = $FFT3dmatrix

			i=0
			do
				FFTslicetemp2[][] = mat3dw[p][q][i]
				haveData = frommarqueegetsubmatrix("FFTslicetemp2")
				ttop="ttop"
				wave ttopw = $ttop
				FFTslicetemp = ttopw
				func_naN0(FFTslicetemp)
				//FFTslicetemp[][] = mat3dw[p][q][i]
				execute win
				execute body
				wave FFToutw = $FFTout
				if(mod(FFTmode_3dplot,1) == 0)
					FFT3dmatrixw[][][i] = haveData ? FFToutw[p][q] : NaN
				else
					Complextoimag(FFToutw)
					FFT3dmatrixw[][][i] = haveData ? FFToutw[p][q] : NaN
				endif
				i+=1
			while(i<dimsize($mat3dn_cons,zn))
			RQS_SetFFTScale(mat3dw,FFT3dmatrixw,FFToutw,zn,FFTmode_3dplot)
	RQL_Output("DoFFT_3dplot_marquee",FFT3dmatrixw) // RQL29
			//killwaves FFToutw FFTslicetemp
	endif
	killwaves ttopw
	execute "d3dfft()"
end

///////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_Fmarqueegetsub(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Fmarqueegetsub","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "Frommarqueegetsubmatrixsc()"
end
Proc Frommarqueegetsubmatrixsc(name)
	string name = tpw()
	prompt name,"Wave name to put marquee"
	RQL_Event("args","Frommarqueegetsubmatrixsc","name="+RQL_S(name),1) // RQL29
	Frommarqueegetsubmatrixs(name)
end
Function Frommarqueegetsubmatrixs(name)
	string name
	di($name)
	getmarquee/W=$winname(0,1) left, bottom
	RQL_Event("region","Frommarqueegetsubmatrixs","left="+RQL_N(V_left) + ", " + "right="+RQL_N(V_right) + ", " + "bottom="+RQL_N(V_bottom) + ", " + "top="+RQL_N(V_top),2) // RQL29
	variable p1,p2,q1,q2


	p1 = round((v_left-dimoffset($name,0))/dimdelta($name,0))
	p2 = round((v_right-dimoffset($name,0))/dimdelta($name,0))
	q1 = round((v_bottom-dimoffset($name,1))/dimdelta($name,1))
	q2 = round((v_top-dimoffset($name,1))/dimdelta($name,1))

	//print p1,p2,q1,q2
	duplicate/o $name ttop
	duplicate/o $name tempmean
	//func_NaN0(tempmean)
	variable meanv=mean(tempmean)
	killwaves tempmean
	variable i,j
	i=0
	do
		j=0
		do
			if(i >= p1 && i <= p2 && j >= q1 && j <= q2)
			else
				 ttop[i][j]=nan
			endif
			j+=1
		while (j<dimsize(ttop,1))
	i+=1
	while(i<dimsize(ttop,0))


	make/N=4/o PartialFFTsel
	PartialFFTsel={V_left,V_right,V_bottom,V_top}

	drawAction delete

	if (waveexists(PartialFFTsel) == 1)
		SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),fillpat= 0,linethick= 1.00;DelayUpdate
		DrawRect PartialFFTsel[0],PartialFFTsel[2],PartialFFTsel[1],PartialFFTsel[3]
	endif
	string nameout = "SelectA_"+name
	duplicate/o ttop $nameout
	wave nameoutw = $nameout
	di(nameoutw)
	Button b1 pos={1,1},size={120,20},title="Calculate average",proc=ButtonProc_ave


	killwaves ttop
end
Function ButtonProc_ave(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_ave","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Print "Average value of the Marquee area is " + num2str(ave_inmarque())
end
Function ave_inmarque()
	wave name = $tpw()
	variable i,j
	variable ave = 0
	variable count = 0
	variable suma = 0

	i=0
	do
		j=0
		do
			if(mod(Round(name[i][j]),1)!=0)
			else
				suma += name[i][j]
				count += 1
			Endif
			j+=1
		while (j<dimsize(name,1))
		i+=1
	while (i<dimsize(name,0))
	ave =  suma/count
	return ave
end
///////////////////////////////////////////////////////////////////////////////////


Function ButtonProc_selecshowsp(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_selecshowsp","ctrlName="+RQL_S(ctrlName),1) // RQL29
	execute "maf()"
end
proc maf()
	RQL_Event("proc","maf","",1) // RQL29
	variable a = pcsr(A)
	variable b = qcsr(A)
	string name = "sts_"+num2str(a)+"_"+num2str(b)
	string nameo = "sts_"+mat3dn_cons

	duplicate/o $nameo $name;
	display $name;
	normwave(name,-15,15);
	smooth 2,$name;
	SetAxis left -0.15,*;
	SetAxis bottom -14.9,14.9;
	ModifyGraph lsize=2,rgb=(0,0,0);
	modifygraph width=300,height=130
	ModifyGraph mirror=2
	ModifyGraph tick=2
	ModifyGraph noLabel=2,axThick=2
	tilewindows/WINS=winname(0,1)/R/w=(40,0,83,85)/A=(1,1)
end

Function ButtonProc_lsturnoff3d(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_lsturnoff3d","ctrlName="+RQL_S(ctrlName),1) // RQL29

	string/G topo_cons
	string/G mat3dn_cons

	//string matnew = stringfromlist(0,mat3dn_cons,"_")+"_"+stringfromlist(1,mat3dn_cons,"_")+"_"+stringfromlist(2,mat3dn_cons,"_")
	//string win2 = "graph"+num2str(str2num(replaceString("graph",winname(0,1),""))+1)
	RQL_Event("state","ButtonProc_lsturnoff3d","topo_cons="+RQL_S(topo_cons) + ", " + "mat3dn_cons="+RQL_S(mat3dn_cons),1) // RQL29
	killwindow $winname(0,1)
	killwindow ThreeDPlotFTslicewin

	//killwindow $win2
	//mat3dn_cons = matnew
	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		endif
End

Function removeappendimage()
	Variable popNum = 1

	string/G mat3dn_cons


	string slicename = "Zslice_"+mat3dn_cons

	string appendvalue

	//Get Bare string
			//**This due to sometime the input 3dwave is not g(r,V)
		string barename
		//#case of R map
		if (stringmatch(mat3dn_cons,"*_R_map") == 1)
			barename = replaceString("_R_map",mat3dn_cons,"")
		//#case of Z map
		elseif (stringmatch(mat3dn_cons,"*_Z_map") == 1)
			barename = replaceString("_Z_map",mat3dn_cons,"")
		//#case of Rho map
		elseif (stringmatch(mat3dn_cons,"*_Rho_map") == 1)
			barename = replaceString("_Rho_map",mat3dn_cons,"")
		//#case of I map
		elseif (stringmatch(mat3dn_cons,"*_I") == 1)
			barename = replaceString("_I",mat3dn_cons,"")+"_G"
		elseif (stringmatch(mat3dn_cons,"*_G") == 1)
			barename = mat3dn_cons
		endif


	string gapmap = barename+"_Gap_map"

	if (waveexists($gapmap) == 1)
		appendvalue = "Remove;T(r);Δ(r)"
	else
		appendvalue = "Remove;T(r)"
	endif
	string winn = grabwinnonew(slicename)
	string exbody ="PopupMenu appendtord value= \""+appendvalue+"\""
	execute exbody
	string Tr = KP_GridStemFromG(barename)+"_T"
	string dr = gapmap//mat3dn_cons+"_Gap_map"
	//print dr
	string listcheck = wavelist("*",";","Win:"+grabwinnonew(slicename))+"1"
	//print listcheck
	string W_coef = "W_coef"
	variable lc,lh
	variable sigma

	if (popNum == 1)
		if (cmpstr(StringByKey(tr,listcheck,";"),"") == 1)
			removeimage $Tr
		endif

		//print StringByKey(dr,listcheck,";")
		//print cmpstr(StringByKey(dr,listcheck,";"),"")

		if (cmpstr(StringByKey(dr,listcheck,";"),"") == 1)
			removeimage $dr
		endif
	endif
end

Static Function RQS_ApplyDivColor(data)
	Wave data
	String imageName = NameOfWave(data)
	String hostName = grabwinnonew(imageName)
	Variable lo,hi
	RQS_ImageColorRange(data,0,lo,hi)
	Variable extent = max(abs(lo),abs(hi))
	if (!WaveExists(root:Packages:NewColortable:dvg_seismic))
		KP_EnsureNewColorTables()
	endif
	if (!WaveExists(root:Packages:NewColortable:dvg_seismic))
		color3s_for3d(data,3)
		return 0
	endif
	ModifyImage/W=$hostName $imageName ctab={-extent,extent,root:Packages:NewColortable:dvg_seismic,0}
//	ColorScale/W=$hostName/C/N=textcc/X=-21.00/Y=5.00/F=0 heightPct=30,nticks=5,minor=1,tickLen=1.00,image=$imageName
    ColorScale/W=$hostName/C/N=textcc/A=LC/X=101.50/Y=0/F=0 heightPct=50,width=10,fSize=9,nticks=5,minor=1,tickLen=1,image=$imageName
End

Function SetVarProc_Cons3dplotdivc(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_Cons3dplotdivc","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	variable/G divcolor_cons
	if (divcolor_cons == 1)
		RQS_ApplyDivColor($tpw())
	endif

	if (divcolor_cons == 0)
		Variable lo,hi
		RQS_ImageColorRange($tpw(),0,lo,hi)
		ModifyImage $tpw() ctab={lo,hi,VioletOrangeYellow,0}
		ColorScale/K/N=textcc
	endif
end

Function SetVarProc_colorratio_consFFT(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_colorratio_consFFT","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29

	variable/G colorratio_consFFT
	string/G mat3dn_cons
	string slicename = "Zslice_"+mat3dn_cons
	String FFToutm = slicename+"_FFT"+"_Modula"
	String FFToutmsym = slicename+"_FFT"+"_sym"


	color3s_subfor3dFFT($FFToutm,colorratio_consFFT)
	color3s_subfor3dFFT($FFToutmsym,colorratio_consFFT)
End

////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//** {{{{{{{{{{ Select area average dI/dV curve  }}}}}}}}}}
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////

Function ButtonProc_subavedidv(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_subavedidv","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "comparehotandcoldc()"
End

Proc comparehotandcoldc(name,prefwave,thresh)
	string name = stringfromlist(0,getall3dwave())// 3D wave the STS come from
	string Prefwave =name+"_Gap_map"// the gap map
	variable thresh =0.2// threshold for defining a lattice position (max=1)
	Prompt name,"3D wave G(r,E) the STS come from"
	Prompt Prefwave,"Gap map"
	prompt thresh,"Threshold for defining a sublattice"
	RQL_Event("args","comparehotandcoldc","name="+RQL_S(name) + ", " + "prefwave="+RQL_S(prefwave) + ", " + "thresh="+RQL_N(thresh),1) // RQL29
	string gaptrend = name+"_gaptrend"
	duplicate/o $prefwave $gaptrend
	levelimage2($gaptrend,10)
	wavestats/Q $gaptrend
	$gaptrend/=((V_max-V_min)/2)
	comparehotandcold(name,gaptrend,thresh)
end

Function comparehotandcold(name,prefwave,thresh)
	string name // 3D wave the STS come from
	string Prefwave // trend remove and value normalized gap map
	variable thresh // threshold for defining a lattice position (max=1)

	string coldname = prefwave+"_cold"
	string hotname = prefwave+"_hot"
	Selnumavests_p(name,prefwave,thresh,hotname)
	Selnumavests_n(name,prefwave,-thresh,coldname)

	string segmatrixhot = "Hotspot_"+name
	string segmatrixcold = "Coldspot_"+name

	string polarize = Prefwave+"_hmcoverhpc"
	duplicate/o $coldname $polarize
	wave polarizew = $polarize
	string ratio = Prefwave+"_hoverc"
	duplicate/o $coldname $ratio
	wave ratiow = $ratio
	wave coldnamew = $coldname
	wave hotnamew = $hotname
	ratiow = hotnamew/coldnamew
	polarizew = 100*(hotnamew-coldnamew)/(coldnamew+hotnamew)



	display/N=hotcoldcompare_makeitlonglonglong
	modifygraph width=400,height=600

	//Display/HOST=#/W=(0,0.05,0.4,0.5);appendimage $segmatrixhot;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $segmatrixhot ctab= {-1,1,VioletOrangeYellow,0}
	//setActiveSubwindow ##;Display/HOST=#/W=(0.45,0.05,0.85,0.5);appendimage $segmatrixcold;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $segmatrixcold ctab= {-1,1,VioletOrangeYellow,0}//;AppendMatrixContour $ContourZwave;ModifyContour $ContourZwave autoLevels= {0, 0.5, 1};ModifyGraph rgb=(65535,65535,65535)
	//setActiveSubwindow ##;Display/HOST=#/W=(0,0.5,1,1);appendtograph $coldname;appendtograph $hotname;ModifyGraph rgb($coldname)=(0,0,0);ModifyGraph lsize=2

	Display/HOST=#/W=(0,0.05,0.4,0.33);appendimage $segmatrixhot;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $segmatrixhot ctab= {-1,1,VioletOrangeYellow,0}
	setActiveSubwindow ##;Display/HOST=#/W=(0.45,0.05,0.85,0.33);appendimage $segmatrixcold;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $segmatrixcold ctab= {-1,1,VioletOrangeYellow,0}//;AppendMatrixContour $ContourZwave;ModifyContour $ContourZwave autoLevels= {0, 0.5, 1};ModifyGraph rgb=(65535,65535,65535)
	setActiveSubwindow ##;Display/HOST=#/W=(0,0.33,1,0.66);appendtograph $coldname;appendtograph $hotname;ModifyGraph rgb($coldname)=(0,0,0);ModifyGraph lsize=2;TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "\\Z16\\s("+coldname+") Fe II\n\\s("+hotname+") Fe I";Label left "\\Z16dI/dV (a.u.)";Label bottom "\\Z16 Energy (meV) "
	setActiveSubwindow ##;Display/HOST=#/W=(0,0.66,1,0.99);appendtograph polarizew;appendtograph/R ratiow;ModifyGraph lsize=2;•ModifyGraph rgb($ratio)=(0,0,65535);ModifyGraph axRGB(right)=(0,0,65535),tlblRGB(right)=(0,0,65535),alblRGB(right)=(0,0,65535);ModifyGraph axThick(left)=2,axRGB(left)=(52428,1,1),tlblRGB(left)=(52428,1,1),alblRGB(left)=(52428,1,1);Label right "\\Z16 g(Fe-I)/g(Fe-II)";Label left "\\Z10 [g(Fe-I)-g(Fe-II)]/[g(Fe-I)+g(Fe-II)] (%)";ModifyGraph axThick(right)=2;Legend/C/N=text0/J/F=0/A=RB/X=0.00/Y=0.00 "\\Z12\\s("+polarize+") P([I-II]/[I+II])\r\\s("+Ratio+") Ratio(I/II)"
	setActiveSubwindow ##;
	TextBox/C/N=text0/F=0/A=LT/X=20.00/Y=3.00 "\\Z16 ∆(Fe-I)"
	TextBox/C/N=text1/F=0/A=LT/X=67.00/Y=3.00 "\\Z16 ∆(Fe-II)"
	variable/G thresh_cmp = thresh
	String/G name_cmp = name
	string/G prefwave_cmp = prefwave
	SetVariable setCthershold win=hotcoldcompare_makeitlonglonglong, title="Thres",size={120,20},value=thresh_cmp,limits={0,1,0.05},proc=SetVarProc_thresh_cmp
	tilewindows/WINS=winname(0,1)/R/w=(30,0,83,85)/A=(1,1)
end

Function SetVarProc_thresh_cmp(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_thresh_cmp","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29

	variable/G thresh_cmp
	String/G name_cmp
	string/G prefwave_cmp

	string coldname = prefwave_cmp+"_cold"
	string hotname = prefwave_cmp+"_hot"
	Selnumavests_p(name_cmp,prefwave_cmp,thresh_cmp,hotname)
	Selnumavests_n(name_cmp,prefwave_cmp,-thresh_cmp,coldname)


	string polarize = prefwave_cmp+"_hmcoverhpc"
	duplicate/o $coldname $polarize
	wave polarizew = $polarize
	string ratio = prefwave_cmp+"_hoverc"
	duplicate/o $coldname $ratio
	wave ratiow = $ratio
	wave coldnamew = $coldname
	wave hotnamew = $hotname
	ratiow = hotnamew/coldnamew
	polarizew = 100*(hotnamew-coldnamew)/(coldnamew+hotnamew)
end


Function Selnumavests_p(name,prefwave,thresh,stsname)
	string name // 3D wave the STS come from
	string Prefwave // 2D wave from which simulated lattice can be extracted
	variable thresh // threshold for defining a lattice position (max=1)
	string stsname
	RQL_Event("call","Selnumavests_p","name="+RQL_S(name) + ", " + "prefwave="+RQL_S(prefwave) + ", " + "thresh="+RQL_N(thresh) + ", " + "stsname="+RQL_S(stsname),1) // RQL29

	wave namew = $name
	wave Prefwavew = $Prefwave
	RQL_Input("Selnumavests_p",namew) // RQL29
	RQL_Input("Selnumavests_p",Prefwavew) // RQL29

	//** Create selected area Matrix, the mask is defined by prefwave
		make/n=(dimsize(namew,2))/o $stsname
		wave stsnamew = $stsname
		setscale/p x,dimoffset(namew,2),dimdelta(namew,2),"",stsnamew
		stsnamew = 0
		string segmatrix = "Hotspot_"+name
		make/o/N=(dimsize($Prefwave,0),dimsize($Prefwave,1)) $segmatrix
		setscale/p x, dimoffset($Prefwave,0),dimdelta($Prefwave,0),"",$segmatrix
		setscale/p y, dimoffset($Prefwave,1),dimdelta($Prefwave,1),"",$segmatrix
		wave segmatrixw = $segmatrix
		segmatrixw=nan
		//variable meanvalue=mean(namew)
		variable i,j,times
		times=0
		i=0
		do
			j=0
			do
				if (Prefwavew[i][j]>thresh) //|| Prefwave2w[i][j]>thresh)
					stsnamew[] += namew[i][j][p]
					segmatrixw[i][j] = Prefwavew[i][j]
					times+=1
				endif
			j+=1
			while(j<dimsize(Prefwavew,1))
		i+=1
		while(i<dimsize(Prefwavew,0))
	stsnamew/=times
	//display stsnamew
	//** Error message, no stop but Continuing execution
		//String msg
		//Variable err
		//msg=GetErrMessage(GetRTError(0),3);
		//err=GetRTError(1)
		//if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		//endif
	RQL_Event("summary","Selnumavests_p","times="+RQL_N(times),1) // RQL29
	RQL_Output("Selnumavests_p",stsnamew) // RQL29
	RQL_Output("Selnumavests_p",segmatrixw) // RQL29
end


Function Selnumavests_n(name,prefwave,thresh,stsname)
	string name // 3D wave the STS come from
	string Prefwave // 2D wave from which simulated lattice can be extracted
	variable thresh // threshold for defining a lattice position (max=1)
	string stsname
	RQL_Event("call","Selnumavests_n","name="+RQL_S(name) + ", " + "prefwave="+RQL_S(prefwave) + ", " + "thresh="+RQL_N(thresh) + ", " + "stsname="+RQL_S(stsname),1) // RQL29

	wave namew = $name
	wave Prefwavew = $Prefwave
	RQL_Input("Selnumavests_n",namew) // RQL29
	RQL_Input("Selnumavests_n",Prefwavew) // RQL29

	//** Create selected area Matrix, the mask is defined by prefwave
		make/n=(dimsize(namew,2))/o $stsname
		wave stsnamew = $stsname
		setscale/p x,dimoffset(namew,2),dimdelta(namew,2),"",stsnamew
		stsnamew = 0
		string segmatrix = "Coldspot_"+name
		make/o/N=(dimsize($Prefwave,0),dimsize($Prefwave,1)) $segmatrix
		setscale/p x, dimoffset($Prefwave,0),dimdelta($Prefwave,0),"",$segmatrix
		setscale/p y, dimoffset($Prefwave,1),dimdelta($Prefwave,1),"",$segmatrix
		wave segmatrixw = $segmatrix
		segmatrixw=nan
		//variable meanvalue=mean(namew)
		variable i,j,times
		times=0
		i=0
		do
			j=0
			do
				if (Prefwavew[i][j]<thresh) //|| Prefwave2w[i][j]>thresh)
					stsnamew[] += namew[i][j][p]
					segmatrixw[i][j] = Prefwavew[i][j]

					times+=1
				endif
			j+=1
			while(j<dimsize(Prefwavew,1))
		i+=1
		while(i<dimsize(Prefwavew,0))
	stsnamew/=times
	//display stsnamew
	//** Error message, no stop but Continuing execution
		//String msg
		//Variable err
		//msg=GetErrMessage(GetRTError(0),3);
		//err=GetRTError(1)
		//if (err != 0)
			//Print "Error in Demo: " + msg
			//Print "Continuing execution"
		//endif
	RQL_Event("summary","Selnumavests_n","times="+RQL_N(times),1) // RQL29
	RQL_Output("Selnumavests_n",stsnamew) // RQL29
	RQL_Output("Selnumavests_n",segmatrixw) // RQL29
end

Function ButtonProc_SumlayerFFT3Dc2(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_SumlayerFFT3Dc2","ctrlName="+RQL_S(ctrlName),1) // RQL29
	execute "SumlayerFFT3D2()"
end
Proc SumlayerFFT3D2(name,startE,endE,sel)
	string name
	variable startE
	variable endE
	variable sel
	prompt name,"3D wave",popup,getall3dwave()
	prompt sel,"All range?",popup,"Yes;No"
	RQL_Event("args","SumlayerFFT3D2","name="+RQL_S(name) + ", " + "startE="+RQL_N(startE) + ", " + "endE="+RQL_N(endE) + ", " + "sel="+RQL_N(sel),1) // RQL29
	if (sel == 1)
		startE = RQS_LayerEnd($name,0)
		endE = RQS_LayerEnd($name,1)
	endif
	SumlayerFFT3D($name,startE,endE)
end

Function ButtonProc_SumlayerFFT3Dc(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_SumlayerFFT3Dc","ctrlName="+RQL_S(ctrlName),1) // RQL29
	// Bind Sum(E) to the FFT window even if another grid has since been opened.
	String target=GetUserData(WinName(0,1),ctrlName,"rqStack")
	if (!strlen(target))
		// Legacy windows have no saved binding. Never guess from a different grid.
		Print "Reopen this FFT viewer to bind the stack, or call SumlayerFFT3Dc with the wave name."
	RQL_Event("reject","ButtonProc_SumlayerFFT3Dc","Reopen this FFT viewer to bind the stack, or call SumlayerFFT3Dc with the wave name.",1) // RQL29
		return -1
	endif
	Wave/Z data=$target
	if (!WaveExists(data))
		Print "FFT stack unavailable. Reopen the viewer."
	RQL_Event("reject","ButtonProc_SumlayerFFT3Dc","FFT stack unavailable. Reopen the viewer.",1) // RQL29
		return -1
	endif
	if (cmpstr(GetWavesDataFolder(data,1),GetDataFolder(1))!=0)
		Print "Switch to the FFT source folder before averaging: "+GetWavesDataFolder(data,1)
	RQL_Event("reject","ButtonProc_SumlayerFFT3Dc","Switch to the FFT source folder before averaging:",1) // RQL29
		return -1
	endif
	Variable startE=RQS_LayerEnd(data,0), endE=RQS_LayerEnd(data,1)
	Prompt startE,"First energy"
	Prompt endE,"Last energy"
	DoPrompt "Sum(E) - mean of selected layers",startE,endE
	if (V_flag)
	RQL_Event("cancel","ButtonProc_SumlayerFFT3Dc","Sum(E)",1) // RQL29
		return 0
	endif
	RQL_Event("args","ButtonProc_SumlayerFFT3Dc","data="+RQL_W(data) + ", " + "startE="+RQL_N(startE) + ", " + "endE="+RQL_N(endE),1) // RQL29
	return SumlayerFFT3D(data,startE,endE)
end

Proc SumlayerFFT3Dc(name,startE,endE)
	string name=mat3dn_cons+"_FFT3d"
	variable startE = RQS_LayerEnd($name,0)
	variable endE = RQS_LayerEnd($name,1)
	RQL_Event("args","SumlayerFFT3Dc","name="+RQL_S(name) + ", " + "startE="+RQL_N(startE) + ", " + "endE="+RQL_N(endE),1) // RQL29
	SumlayerFFT3D($name,startE,endE)
end

Function SumlayerFFT3D(name,startE,endE)
	Wave name
	Variable startE,endE
	RQL_Event("call","SumlayerFFT3D","name="+RQL_W(name) + ", " + "startE="+RQL_N(startE) + ", " + "endE="+RQL_N(endE),1) // RQL29
	return RQS_MeanLayers(name,startE,endE,RQS_LayerAxis(name))
end

// Stored FFT axis, matching active viewer, unambiguous bias units, then legacy z.
// Do not apply a different grid's zn_cons to an unrelated wave.
Function RQS_LayerAxis(data)
	Wave data
	Variable dim,found=-1
	if (WaveDims(data)!=3)
		return -1
	endif
	String tag=StringByKey("rqScopeEnergyDim",note(data),"=","\r")
	if (strlen(tag))
		return str2num(tag)
	endif
	// The viewer remembers which dimension was chosen even when another tool resets zn_cons.
	String graphs=WinList("*",";","WIN:1"),source=GetWavesDataFolder(data,2),win
	Variable k
	for (k=0; k<ItemsInList(graphs); k+=1)
		win=StringFromList(k,graphs)
		if (strlen(source) && !cmpstr(GetUserData(win,"","rqSource"),source))
			return str2num(GetUserData(win,"","rqEnergyDim"))
		endif
	endfor
	for (dim=0; dim<3; dim+=1)
		if (WhichListItem(WaveUnits(data,dim),"V;mV;uV;µV;eV;meV;ueV;µeV;", ";",0,1)>=0)
			if (found>=0)
				found=-1
				break
			endif
			found=dim
		endif
	endfor
	if (found>=0)
		return found
	endif
	SVAR/Z current=mat3dn_cons
	NVAR/Z energyDim=zn_cons
	if (SVAR_Exists(current) && NVAR_Exists(energyDim))
		if (strlen(current))
			Wave/Z grid=$current, stack=$(current+"_FFT3d")
			if (WaveRefsEqual(data,grid) || WaveRefsEqual(data,stack))
				return energyDim
			endif
		endif
	endif
	return 2
End

// Nanonis multi-segment grids carry numeric mV labels on an index axis.
Static Function/WAVE RQS_LayerCoords(data,axis)
	Wave data
	Variable axis
	Variable n=DimSize(data,axis)
	Make/FREE/D/N=(n) values=DimOffset(data,axis)+p*DimDelta(data,axis)
	if (DimOffset(data,axis)==0 && DimDelta(data,axis)==1 && !strlen(WaveUnits(data,axis)))
		String first=GetDimLabel(data,axis,0)
		if (strlen(first) && numtype(str2num(first))==0)
			values=str2num(GetDimLabel(data,axis,p))
		endif
	endif
	return values
End

Function RQS_LayerEnd(data,last)
	Wave data
	Variable last
	Variable axis=RQS_LayerAxis(data)
	if (WaveDims(data)!=3 || numtype(axis) || axis<0 || axis>2 || axis!=round(axis))
		return NaN
	endif
	Wave coords=RQS_LayerCoords(data,axis)
	return coords[last ? numpnts(coords)-1 : 0]
End

// Explicit dimension for callers working on a grid outside the viewer.
Function RQS_MeanLayers(data,startE,endE,axis)
	Wave data
	Variable startE,endE,axis
	RQL_Event("call","RQS_MeanLayers","data="+RQL_W(data) + ", " + "startE="+RQL_N(startE) + ", " + "endE="+RQL_N(endE) + ", " + "axis="+RQL_N(axis),1) // RQL29
	RQL_Input("RQS_MeanLayers",data) // RQL29
	if (WaveDims(data)!=3 || !WaveType(data) || (WaveType(data) & 1) || numtype(axis) || axis<0 || axis>2 || axis!=round(axis) || numtype(startE) || numtype(endE))
		Print "Select a real 3D wave, a dimension (0, 1 or 2) and two finite endpoints."
	RQL_Event("reject","RQS_MeanLayers","Select a real 3D wave, a dimension (0, 1 or 2) and two finite endpoints.",1) // RQL29
		return -1
	endif
	Wave coords=RQS_LayerCoords(data,axis)
	Variable n=numpnts(coords),i,first=0,last=0
	Variable signE=coords[n-1] >= coords[0] ? 1 : -1
	Variable span=max(abs(coords[0]),abs(coords[n-1])),tol=0, minStep=Inf
	for (i=0; i<n; i+=1)
		if (numtype(coords[i]) || (i>0 && signE*(coords[i]-coords[max(0,i-1)])<=0))
			Print "The selected layer coordinates must be finite and strictly monotonic."
	RQL_Event("reject","RQS_MeanLayers","The selected layer coordinates must be finite and strictly monotonic.",1) // RQL29
			return -1
		endif
		if (i>0)
			minStep=min(minStep,abs(coords[i]-coords[i-1]))
		endif
	endfor
	// A decimal half-step can differ from the exact midpoint by a few ulps.
	tol=min(minStep*1e-6,span*2e-15)
	for (i=1; i<n; i+=1)
		if (abs(startE-coords[i])<=abs(startE-coords[first])+tol)
			first=i
		endif
		if (abs(endE-coords[i])<=abs(endE-coords[last])+tol)
			last=i
		endif
	endfor
	tol=min(minStep*1e-3,span*6e-8) // Float32 voltage roundoff, capped at 0.1% of one sample interval.
	if (min(startE,endE)<min(coords[0],coords[n-1])-tol || max(startE,endE)>max(coords[0],coords[n-1])+tol)
		Print "Selected interval outside the layer coordinates. Previous output retained."
	RQL_Event("reject","RQS_MeanLayers","Selected interval outside the layer coordinates. Previous output retained.",1) // RQL29
		return -1
	endif
	Variable lo=min(first,last),hi=max(first,last)
	RQL_Event("axis","RQS_MeanLayers","axis="+RQL_N(axis) + ", " + "first="+RQL_N(first) + ", " + "last="+RQL_N(last) + ", " + "lo="+RQL_N(lo) + ", " + "hi="+RQL_N(hi) + ", " + "layers="+RQL_N(hi-lo+1) + ", " + "firstE="+RQL_N(coords[first]) + ", " + "lastE="+RQL_N(coords[last]),1) // RQL29
	Variable xd=axis==0 ? 1 : 0, yd=axis==2 ? 1 : 2
	Variable nx=DimSize(data,xd),ny=DimSize(data,yd)
	Make/FREE/D/N=(nx,ny) plane,total=0,valid=0
	for (i=lo; i<=hi; i+=1)
		if (axis==0)
			plane[][]=data[i][p][q]
		elseif (axis==1)
			plane[][]=data[p][i][q]
		else
			plane[][]=data[p][q][i]
		endif
		total += numtype(plane[p][q])==0 ? plane[p][q] : 0
		valid += numtype(plane[p][q])==0
	endfor
	total[][]=valid[p][q]>0 ? total[p][q]/valid[p][q] : NaN
	SetScale/P x,DimOffset(data,xd),DimDelta(data,xd),WaveUnits(data,xd),total
	SetScale/P y,DimOffset(data,yd),DimDelta(data,yd),WaveUnits(data,yd),total
	SetScale d,0,0,WaveUnits(data,-1),total
	if (WaveType(data)==2)
		Redimension/S total
	endif
	String ss=NameOfWave(data)+"_integ"
	Duplicate/O total,$ss
	Wave result=$ss
	RQL_Output("RQS_MeanLayers",result) // RQL29
	Print "Mean along dimension ",axis," over layers ",lo," to ",hi," inclusive"
	RQS_ShowLayerMean(result)
	return 0
End

Static Function RQS_ShowLayerMean(data)
	Wave data
	Variable lo,hi
	RQS_ImageColorRange(data,0,lo,hi)
	// The generic d() scale bar assumes angstroms, even for reciprocal axes.
	if (DimSize(data,0)<2 || DimSize(data,1)<2)
		return 0
	endif
	d(data)
	DrawAction delete
	ModifyGraph noLabel=0,axThick=1
	Variable extent=max(abs(lo),abs(hi))
	ModifyImage $NameOfWave(data) ctab={-extent,extent,root:Packages:NewColortable:dvg_seismic,1}
	Variable/G colormin_ind=-extent,colormax_ind=extent,colorinver_ind=1
End

/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
//** Part of symmetrized QPI
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
Function PopMenuProc_bkgrmv2D_3dplot(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_bkgrmv2D_3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29
	String/G FFTWin_3dplot
	variable/G FFTmode_3dplot
	string/G mat3dn_cons
	variable/G zn_cons

	variable/G GBK2dornot_3dplot
	variable/G GBK2dsigma_3dplot

	GBK2dornot_3dplot = popNum

		f_for3d()

	//** Turn automatically the symmetrized FFT
	variable/G symmode_3dplot
	variable/G colorratio_consFFT

	string slicename = "Zslice_"+mat3dn_cons
	String FFToutm = slicename+"_FFT"+"_Modula"
	String FFToutmsym = slicename+"_FFT"+"_sym"
	duplicate/o $FFToutm $FFToutmsym

	if (symmode_3dplot == 2)
		D4_sym_3dplot($FFToutmsym)
	endif

	if (symmode_3dplot == 3)
		Mdiag_sym_3dplot($FFToutmsym)
	endif

	if (symmode_3dplot == 4)
		Mx_sym_3dplot($FFToutmsym)
	endif

	if (symmode_3dplot == 5)
		C4_sym_3dplot($FFToutmsym)
	endif

	color3s_subfor3dFFT($FFToutmsym,colorratio_consFFT)

end


Function SetVarProc_bkgrmv2D_3dplot(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_bkgrmv2D_3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29


	String/G FFTWin_3dplot
	variable/G FFTmode_3dplot
	string/G mat3dn_cons
	variable/G zn_cons

	variable/G GBK2dornot_3dplot
	variable/G GBK2dsigma_3dplot

	GBK2dsigma_3dplot = varNum

		f_for3d()

	//** Turn automatically the symmetrized FFT
	variable/G symmode_3dplot
	variable/G colorratio_consFFT

	string slicename = "Zslice_"+mat3dn_cons
	String FFToutm = slicename+"_FFT"+"_Modula"
	String FFToutmsym = slicename+"_FFT"+"_sym"
	duplicate/o $FFToutm $FFToutmsym

	if (symmode_3dplot == 2)
		D4_sym_3dplot($FFToutmsym)
	endif

	if (symmode_3dplot == 3)
		Mdiag_sym_3dplot($FFToutmsym)
	endif

	if (symmode_3dplot == 4)
		Mx_sym_3dplot($FFToutmsym)
	endif

	if (symmode_3dplot == 5)
		C4_sym_3dplot($FFToutmsym)
	endif

	color3s_subfor3dFFT($FFToutmsym,colorratio_consFFT)
End



Function PopMenuProc_symmode_3dplot(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_symmode_3dplot","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29
	String/G FFTWin_3dplot
	variable/G FFTmode_3dplot
	string/G mat3dn_cons
	variable/G zn_cons

	variable/G symmode_3dplot
	symmode_3dplot = popNum
	variable/G colorratio_consFFT

	string slicename = "Zslice_"+mat3dn_cons
	String FFToutm = slicename+"_FFT"+"_Modula"
	String FFToutmsym = slicename+"_FFT"+"_sym"
	duplicate/o $FFToutm $FFToutmsym

	if (symmode_3dplot == 2)
		D4_sym_3dplot($FFToutmsym)
	endif

	if (symmode_3dplot == 3)
		Mdiag_sym_3dplot($FFToutmsym)
	endif

	if (symmode_3dplot == 4)
		Mx_sym_3dplot($FFToutmsym)
	endif

	if (symmode_3dplot == 5)
		C4_sym_3dplot($FFToutmsym)
	endif

	color3s_subfor3dFFT($FFToutmsym,colorratio_consFFT)
End


Function C4_sym_3dplot(name)
	wave name

	variable pc,qc
	pc = round((-dimoffset(name,0))/dimdelta(name,0))
	qc = round((-dimoffset(name,1))/dimdelta(name,1))

	string name_C4 = nameofwave(name)+"_C4"
	duplicate/o name $name_C4
	wave name_C4w = $name_C4
	make/o/n=2 M_product
	wave M_product = $"M_product"

	variable i,j
	i=0
	do
		j=0
		do
			calculateRC(i,j,pc,qc,90)
			if (M_product[0] >= 0 && M_product[0] < dimsize(name,0))
				if (M_product[1] >= 0 && M_product[1] < dimsize(name,1))
					multithread name_C4w[i][j]+= name[M_product[0]][M_product[1]]
				else
					name_C4w[i][j]+= name[i][j]
				endif
			else
				name_C4w[i][j]+= name[i][j]
			endif

			name_C4w[i][j]/=2

			j+=1
		while (j<dimsize(name,1))
		i+=1
	while (i<dimsize(name,0))
	name = name_C4w
	killwaves name_C4w
end

Function Mdiag_sym_3dplot(name)
	wave name
	string name_Md = nameofwave(name)+"_Md"
	duplicate/o name $name_Md
	wave name_Mdw = $name_Md

	matrixtranspose name_Mdw
	name_Mdw +=name
	name_Mdw/=2
	name = name_Mdw
	killwaves name_Mdw
end

Function Mx_sym_3dplot(name)
	wave name
	variable pc,qc
	pc = round((-dimoffset(name,0))/dimdelta(name,0))
	qc=round((-dimoffset(name,1))/dimdelta(name,1))

	string name_mx = nameofwave(name)+"_mx"
	duplicate/o name $name_mx
	wave name_mxw = $name_mx

	variable distance

	variable j

		j=0
		do
			distance = j-qc

			if (qc-distance >= 0 && qc-distance < dimsize(name,1))
				name_mxw[][j] += name[p][qc-distance]
			else
				name_mxw[][j] += name[p][j]
			endif

			j+=1
		while (j<dimsize(name,1))

	name_mxw/=2

	name = name_mxw
	killwaves name_mxw
end

Function D4_sym_3dplot(name)
	wave name

	//Do Mx first
	variable pc,qc
	pc = round((-dimoffset(name,0))/dimdelta(name,0))
	qc=round((-dimoffset(name,1))/dimdelta(name,1))

	string name_mx = nameofwave(name)+"_mx"
	duplicate/o name $name_mx
	wave name_mxw = $name_mx

	variable distance

	variable j

		j=0
		do
			distance = j-qc

			if (qc-distance >= 0 && qc-distance < dimsize(name,1))
				name_mxw[][j] += name[p][qc-distance]
			else
				name_mxw[][j] += name[p][j]
			endif

			j+=1
		while (j<dimsize(name,1))

	name_mxw/=2

	string name_D4 = nameofwave(name)+"_D4"
	duplicate/o name_mxw $name_D4
	wave name_D4w = $name_D4

	matrixtranspose name_D4w
	name_D4w +=name_mxw
	name_D4w/=2
	name = name_D4w
	killwaves name_mxw name_D4w
end
// Strip only the channel suffix. A filename may itself contain "_G".
Function/S KP_GridStemFromG(name)
	String name
	Variable n = strlen(name)
	if (n > 2 && !CmpStr(name[n-2,inf], "_G"))
		return name[0,n-3]
	endif
	return name
End

Function/S KP_GridFromSlice(sliceName)
	String sliceName
	if (StringMatch(sliceName, "Zslice_*"))
		return sliceName[7,inf]
	endif
	return sliceName
End

// FFT indices are spatial frequencies in cycles per original length unit.
Static Function/S RQS_RecipUnit(unit)
	String unit
	if (!strlen(unit))
		return ""
	endif
	return "1/"+unit
End

Static Function RQS_SetFFTScale(data,out,plane,axis,mode)
	Wave data,out,plane
	Variable axis,mode
	Variable xd=axis==0 ? 1 : 0,yd=axis==2 ? 1 : 2,i
	String xu=RQS_RecipUnit(WaveUnits(data,xd)),yu=RQS_RecipUnit(WaveUnits(data,yd))
	String eu=WaveUnits(data,axis),du=WaveUnits(data,-1)
	if (mode==5)
		du="rad"
	endif
	if (axis==0)
		SetScale/P x,DimOffset(data,axis),DimDelta(data,axis),eu,out
		SetScale/P y,DimOffset(plane,0),DimDelta(plane,0),xu,out
		SetScale/P z,DimOffset(plane,1),DimDelta(plane,1),yu,out
	elseif (axis==1)
		SetScale/P x,DimOffset(plane,0),DimDelta(plane,0),xu,out
		SetScale/P y,DimOffset(data,axis),DimDelta(data,axis),eu,out
		SetScale/P z,DimOffset(plane,1),DimDelta(plane,1),yu,out
	else
		SetScale/P x,DimOffset(plane,0),DimDelta(plane,0),xu,out
		SetScale/P y,DimOffset(plane,1),DimDelta(plane,1),yu,out
		SetScale/P z,DimOffset(data,axis),DimDelta(data,axis),eu,out
	endif
	SetScale d,0,0,du,out
	Note/K out,"rqScopeEnergyDim="+num2istr(axis)
	for (i=0; i<DimSize(data,axis); i+=1)
		String label=GetDimLabel(data,axis,i)
		if (strlen(label))
			SetDimLabel axis,i,$label,out
		endif
	endfor
End


// Grid display helpers. Axis labels come from the 3D source without changing wave metadata.
Function/S RQV3Label(caption,u)
    String caption,u
    if (strlen(u))
        return caption+" ("+u+")"
    endif
    return caption
End

Function/S RQV3LayerLabel(grid,zn)
    Wave grid
    Variable zn
    String units=WaveUnits(grid,zn)
    if (!cmpstr(units,"mV") || !cmpstr(units,"V") || !cmpstr(units,"µV"))
        return RQV3Label("Bias",units)
    endif
    if (StringMatch(units,"*eV"))
        return RQV3Label("Energy",units)
    endif
    return RQV3Label("Layer",units)
End

Function/S RQV3Inverse(u)
    String u
    if (!strlen(u))
        return ""
    endif
    return "1/"+u
End

Function RQV3Section(topEdge,txt)
    Variable topEdge
    String txt
    SetDrawEnv xcoord=abs,ycoord=abs,fillfgc=(58082,61423,63736),linethick=0
    DrawRect 10,topEdge,198,topEdge+24
    SetDrawEnv xcoord=abs,ycoord=abs,textrgb=(5911,12079,17990),fSize=12,fStyle=1
    DrawText 16,topEdge+20,txt
End

// Size the map and the four cut graphs in points on the screen containing the map.
// Recheck the host on Launch Linecut in case it has moved to a different display.
Static Function RQV3PairFrame(host3,forCuts,x3,y3,w3,h3)
    String host3
    Variable forCuts,&x3,&y3,&w3,&h3
    String info3=IgorInfo(0),box3
    Variable n3=NumberByKey("NSCREENS",info3),scale3=72/ScreenResolution
    Variable cx3=0,cy3=0,hostW=0,hostH=0,sw3=1440,sh3=900,i3,l3,t3,r3,b3
    x3=0
    y3=0
    if (strlen(host3) && WinType(host3)==1)
        GetWindow $host3 wsize
        cx3=(V_left+V_right)/2
        cy3=(V_top+V_bottom)/2
        hostW=round(V_right-V_left)
        hostH=round(V_bottom-V_top)
    endif
    for (i3=1;i3<=n3;i3+=1)
        box3=StringFromList(2,StringByKey("SCREEN"+num2istr(i3),info3),"=")
        l3=str2num(StringFromList(0,box3,","))*scale3
        t3=str2num(StringFromList(1,box3,","))*scale3
        r3=str2num(StringFromList(2,box3,","))*scale3
        b3=str2num(StringFromList(3,box3,","))*scale3
        if (r3>l3 && b3>t3 && (i3==1 || (cx3>=l3 && cx3<r3 && cy3>=t3 && cy3<b3)))
            x3=l3
            y3=t3
            sw3=floor(r3-l3)
            sh3=floor(b3-t3)
        endif
    endfor
    Variable gap3=14,available3=sw3-40-gap3
    Variable mapW=min(800,floor(0.485*available3))
    h3=limit(min(sh3-130,mapW-50),584,750)
    if (forCuts && hostW>0)
        mapW=hostW
        h3=hostH
    endif
    Variable cutW=min(964,available3-mapW)
    x3+=floor((sw3-mapW-gap3-cutW)/2)
    y3+=65
    w3=mapW
    if (forCuts)
        if (hostW>0)
            DoWindow/F $host3
            MoveWindow/W=$host3 x3,y3,x3+mapW,y3+h3
        endif
        x3+=mapW+gap3
        w3=cutW
    endif
End

Function RQV3Image(grid,slice,xn,yn)
    Wave grid,slice
    Variable xn,yn
    String title3=NameOfWave(grid),caption="Real space"
    if (StringMatch(title3,"*_G"))
        caption="Conductance    g(r,V)"
    elseif (StringMatch(title3,"*_I"))
        caption="Current    I(r,V)"
    elseif (StringMatch(title3,"*_Z_map"))
        caption="Z(r,V)    g(r,V) / g(r,-V)"
    elseif (StringMatch(title3,"*_R_map"))
        caption="R(r,V)    I(r,V) / I(r,-V)"
    elseif (StringMatch(title3,"*_Rho_map"))
        caption="ρ(r,V)    I(r,V) - I(r,-V)"
    endif
    String h3=WinName(0,1)
    DoWindow/T $h3,"3D Multifunctional Display   /   "+title3
    Variable dx=DimDelta(slice,0),dy=DimDelta(slice,1)
    Variable ar=abs(dx*DimSize(slice,0)/(dy*DimSize(slice,1)))
//    Variable hh=max(1,floor(min(540,548/ar))),ww=ceil(ar*hh-1e-10)
    Variable pairX,pairY,pairW,pairH
    RQV3PairFrame(h3,0,pairX,pairY,pairW,pairH)
    Variable hh=max(1,floor(min(pairH-278,(pairW-328)/ar)+1e-8)),ww=ceil(ar*hh-1e-10)
    Variable x0=DimOffset(slice,0)+(DimSize(slice,0)-1)*dx/2
    Variable sx=(ww+1e-10)*abs(dy)*DimSize(slice,1)/(2*hh)
    Variable sy=DimOffset(slice,1)-dy/2
    Variable endY=sy+DimSize(slice,1)*dy
//    Variable leftSpace=256+max(0,floor((414-ww)/2)),rightSpace=82+max(0,ceil((414-ww)/2))
    Variable leftSpace=256+floor((pairW-328-ww)/2),rightSpace=pairW-leftSpace-ww
    Variable topSpace=40+floor((pairH-278-hh)/2),botSpace=pairH-topSpace-hh
    SetAxis bottom x0-sign(dx)*sx,x0+sign(dx)*sx
    SetAxis left sy,endY
//    ModifyGraph margin(left)=leftSpace,margin(right)=rightSpace,margin(top)=40,margin(bottom)=max(238,708-hh)
    ModifyGraph margin(left)=leftSpace,margin(right)=rightSpace,margin(top)=topSpace,margin(bottom)=botSpace
    ModifyGraph height=hh,width={Plan,1,bottom,left},mirror=2,axThick=1,tick=2,fSize=11,nticks=6
    ModifyGraph lblPosMode(left)=0,lblMargin(left)=leftSpace-47,lblPos(left)=38
//    ModifyGraph lblPosMode(bottom)=0,lblMargin(bottom)=max(238,708-hh)-42,lblPos(bottom)=30
    ModifyGraph lblPosMode(bottom)=0,lblMargin(bottom)=botSpace-42,lblPos(bottom)=30
    Label left RQV3Label("Y",WaveUnits(grid,yn))
    Label bottom RQV3Label("X",WaveUnits(grid,xn))
//    TitleBox qvHead,pos={leftSpace,13},title=caption,frame=0,fSize=13,fStyle=1
    TitleBox qvHead,pos={leftSpace,topSpace-27},title=caption,frame=0,fSize=13,fStyle=1
    RQV3Section(10,"Spectroscopy")
    RQV3Section(206,"Fourier transform")
    RQV3Section(371,"Mapping")
//    MoveWindow/W=$h3 38,65,38+leftSpace+ww+rightSpace,65+max(748,278+hh)
    MoveWindow/W=$h3 pairX,pairY,pairX+pairW,pairY+pairH
End

Function RQV3Spectrum(host,child,sp,energy,height3)
    String host,child,energy
    Wave sp
    Variable height3
//    ModifyGraph/W=$child margin(left)=60,margin(right)=82,margin(top)=9,margin(bottom)=42
    ModifyGraph/W=$child margin(left)=60,margin(right)=72,margin(top)=9,margin(bottom)=46
    ModifyGraph/W=$child tick=2,axThick=1,fSize=10,nticks=5,mirror(bottom)=2
    ModifyGraph/W=$child lsize($NameOfWave(sp))=1.6,rgb($NameOfWave(sp))=(3900,28600,47700)
    ModifyGraph/W=$child axRGB(right)=(3900,28600,47700),tlblRGB(right)=(3900,28600,47700)
    Label/W=$child bottom energy
    TitleBox qvAvg,win=$host,pos={255,height3-191},title="Mean",frame=0,fStyle=1,fSize=11,fColor=(28160,34560,39680)
    TitleBox qvAtA,win=$host,pos={313,height3-191},title="Cursor A",frame=0,fStyle=1,fSize=11,fColor=(3900,28600,47700)
End

Function RQV3FFT(grid,raw,sym,xn,yn,sigma)
    Wave grid,raw,sym
    Variable xn,yn,sigma
    Display/N=ThreeDPlotFTslicewin/W=(935,65,1385,883) as "Layer FFT   /   "+NameOfWave(grid)
    ModifyGraph width=450,height=818,margin(left)=-1,margin(right)=-1,margin(top)=-1,margin(bottom)=-1
    String a3=RQV3Inverse(WaveUnits(grid,xn)),b3=RQV3Inverse(WaveUnits(grid,yn))
    RQV3KTile(raw,"Layer FFT",0,a3,b3,sigma)
    RQV3KTile(sym,"Symmetry preview",1,a3,b3,sigma)
End

Function RQV3KTile(im,caption,row3,u,v,sigma)
    Wave im
    String caption,u,v
    Variable row3,sigma
    Variable ar=abs(DimDelta(im,0)*DimSize(im,0)/(DimDelta(im,1)*DimSize(im,1)))
    Variable h3=max(1,floor(min(298,367/ar))),w3=ceil(h3*ar-1e-10)
    Variable xp=54+floor((367-w3)/2),yp=88+row3*374+floor((298-h3)/2)
    String tag="qvFFT"+num2istr(row3)
    TitleBox $tag,pos={xp,yp-21},title=caption,frame=0,fStyle=1,fSize=12
    Display/HOST=#/W=((xp-53)/450,yp/818,(xp+w3+20)/450,(yp+h3+44)/818)
    AppendImage im
    Variable x0=DimOffset(im,0)+DimDelta(im,0)*(DimSize(im,0)-1)/2
    Variable y0=DimOffset(im,1)+DimDelta(im,1)*(DimSize(im,1)-1)/2
    Variable sy=abs(DimDelta(im,1))*DimSize(im,1)/2,sx=sy*(w3+1e-10)/h3
    SetAxis bottom x0-sx,x0+sx
    SetAxis left y0-sy,y0+sy
    ModifyGraph height=h3,width={Plan,1,bottom,left},margin(left)=53,margin(top)=-1,margin(right)=20,margin(bottom)=43
    ModifyGraph mirror=2,axThick=1,tick=2,fSize=10,nticks=5
    Label bottom RQV3Label("Qx",u)
    Label left RQV3Label("Qy",v)
    Variable low3,high3
    RQS_ImageColorRange(im,sigma,low3,high3)
    ModifyImage $NameOfWave(im) ctab={low3,high3,VioletOrangeYellow,1}
    SetActiveSubwindow ##
End

Function RQV3Cuts(grid,lh,lv,fh,fv,xn,yn,zn)
    Wave grid,lh,lv,fh,fv
    Variable xn,yn,zn
    String e3=RQV3LayerLabel(grid,zn),u=WaveUnits(grid,xn),v=WaveUnits(grid,yn)
//    Display/N=ThreeDPlotlinecutwin/W=(188,75,1292,823) as "Linecut   /   "+NameOfWave(grid)
//    ModifyGraph width=1104,height=748,margin(left)=-1,margin(right)=-1,margin(top)=-1,margin(bottom)=-1
    Variable cutX,cutY,cutW,cutH
    RQV3PairFrame(grabwinnonew("Zslice_"+NameOfWave(grid)),1,cutX,cutY,cutW,cutH)
    Display/N=ThreeDPlotlinecutwin/W=(cutX,cutY,cutX+cutW,cutY+cutH) as "Linecut   /   "+NameOfWave(grid)
    ModifyGraph width=cutW,height=cutH,margin(left)=-1,margin(right)=-1,margin(top)=-1,margin(bottom)=-1
    RQV3CutTile(lh,0,0,"Horizontal linecut",e3,RQV3Label("Position",u))
    RQV3CutTile(lv,1,0,"Vertical linecut",e3,RQV3Label("Position",v))
    RQV3CutTile(fh,0,1,"Horizontal FFT",RQV3Label("Q",RQV3Inverse(u)),e3)
    RQV3CutTile(fv,1,1,"Vertical FFT",RQV3Label("Q",RQV3Inverse(v)),e3)
End

Function RQV3CutTile(im,col3,row3,heading,xt,yt)
    Wave im
    Variable col3,row3
    String heading,xt,yt
//    Variable x3=col3*552,y3=94+row3*334
    GetWindow ThreeDPlotlinecutwin wsize
    Variable wide3=V_right-V_left,frameH3=V_bottom-V_top
    Variable head3=118,step3=floor((frameH3-head3+18)/2)
    Variable x3=round(col3*wide3/2),y3=head3+row3*step3
    String tag="qvCut"+num2istr(col3+row3*2)
//    TitleBox $tag,pos={x3+61,y3-22},title=heading,frame=0,fSize=12,fStyle=1
    TitleBox $tag,pos={x3+69,y3-22},title=heading,frame=0,fSize=12,fStyle=1
    if (col3==0)
        TitleBox $tag,fColor=(4500,23500,50000)
    else
        TitleBox $tag,fColor=(1000,32200,22200)
    endif
//    Display/HOST=#/W=(x3/1104,y3/748,(x3+550)/1104,(y3+307)/748)
//    Display/HOST=#/W=(x3/wide3,y3/frameH3,(x3+floor(wide3/2)-2)/wide3,(y3+step3-29)/frameH3)
    Display/HOST=#/W=((x3+8)/wide3,y3/frameH3,(x3+floor(wide3/2)-2)/wide3,(y3+step3-29)/frameH3)
    AppendImage im
//    ModifyGraph margin(left)=61,margin(right)=22,margin(top)=-1,margin(bottom)=45
    ModifyGraph margin(left)=61,margin(right)=14,margin(top)=-1,margin(bottom)=45
    ModifyGraph tick=2,mirror=2,axThick=1,fSize=11,nticks=6
    Label bottom xt
    Label left yt
    if (row3)
        Variable low3,high3
        RQS_ImageColorRange(im,10,low3,high3)
        ModifyImage $NameOfWave(im) ctab={low3,high3,VioletOrangeYellow,1}
    else
        ModifyImage $NameOfWave(im) ctab={*,*,VioletOrangeYellow,0}
    endif
    SetActiveSubwindow ##
End

Static Function RQV3CutCaption(kind,source,axisZ)
    String kind,source
    Variable axisZ
    if (WinType("ThreeDPlotlinecutwin")!=1)
        return 0
    endif
    Wave srcGrid=$source
    String u=WaveUnits(srcGrid,(axisZ==0))
    String posText=RQV3Label("Position",u),freqText=RQV3Label("Q",RQV3Inverse(u))
    if (!cmpstr(kind,"Circular"))
        // Circle samples follow pixel order, with a normalized 0 to 2*pi coordinate.
        posText="Path coordinate (0 to 2π)"
        freqText="Frequency (cycles per path unit)"
    endif
    SetWindow ThreeDPlotlinecutwin userdata(rqCutKind)=kind
    SetWindow ThreeDPlotlinecutwin userdata(rqCutFreq)=freqText
    TitleBox qvCut0,win=ThreeDPlotlinecutwin,title=kind+" linecut"
    Label/W=ThreeDPlotlinecutwin#G0 left posText
End

Function RQV3CloseCuts(ctrlName) : ButtonControl
    String ctrlName
    RQL_Event("button","RQV3CloseCuts","ctrlName="+RQL_S(ctrlName),1)
    String cutHost=GetUserData("ThreeDPlotlinecutwin","","rqCutHost")
    if (strlen(cutHost) && WinType(cutHost)==1)
        SetWindow $cutHost hook(myHook)=myCursorMovedHook
    endif
    DoWindow/K ThreeDPlotlinecutwin
End

// Each header and the top left of its image use the same column origin.
// The caller sets image colors and overlays before returning to the parent.
Function RQMapTile(mapHost,mapIndex,mapData,mapLabel,colM,rowM,nColsM,cellM,pitchM,headM,barM)
    String mapHost,mapLabel
    Wave mapData
    Variable mapIndex,colM,rowM,nColsM,cellM,pitchM,headM,barM
    Variable wideM=nColsM*cellM,highM=headM+(nColsM==4 ? 4 : 3)*pitchM
    Variable spanXM=abs(DimDelta(mapData,0))*DimSize(mapData,0)
    Variable spanYM=abs(DimDelta(mapData,1))*DimSize(mapData,1)
    Variable arM=spanXM/spanYM
    Variable plotHM=max(1,floor(min(pitchM-30,(cellM-24-barM)/arM)+1e-8))
    Variable plotWM=max(1,ceil(plotHM*arM-1e-10))
    Variable leftM=colM*cellM+12,topM=headM+rowM*pitchM
    Variable midXM=DimOffset(mapData,0)+DimDelta(mapData,0)*(DimSize(mapData,0)-1)/2
    Variable midYM=DimOffset(mapData,1)+DimDelta(mapData,1)*(DimSize(mapData,1)-1)/2
    Variable halfXM=(plotWM+1e-10)*spanYM/(2*plotHM)
    String tagM="G"+num2istr(mapIndex),captionM="cap"+tagM,imageM=NameOfWave(mapData)
    TitleBox $captionM,win=$mapHost,pos={leftM,topM},title=mapLabel,frame=0,fsize=12,fstyle=1
    Display/HOST=$mapHost/N=$tagM/W=(leftM/wideM,(topM+18)/highM,(leftM+plotWM+barM)/wideM,(topM+18+plotHM)/highM)
    AppendImage mapData
    ModifyGraph noLabel=2,axThick=0,margin(left)=-1,margin(right)=max(-1,barM-1),margin(top)=-1,margin(bottom)=-1
    SetAxis bottom midXM-halfXM,midXM+halfXM
    SetAxis left midYM-spanYM/2,midYM+spanYM/2
    ModifyGraph height=plotHM,width={Plan,1,bottom,left}
    if (barM>0)
        ColorScale/C/N=legendM/A=LC/X=102/Y=0/F=0 frame=0,nticks=3,lowTrip=0.0001,fsize=9,width=7,image=$imageM
    endif
End

// L is normally precomputed by Z_R_Rhomap. For older grids derive only the
// displayed plane, leaving the original channels and other maps unchanged.
Function RQMultiL(srcM,dimM,idxM,gPlane,iPlane)
    Wave srcM,gPlane,iPlane
    Variable dimM,idxM
    String baseM=NameOfWave(srcM)+"_L_map",sliceM="Zslice_"+baseM
    Wave/Z cubeM=$baseM
    Variable nM=DimSize(gPlane,0),mM=DimSize(gPlane,1)
    Make/O/S/N=(nM,mM) $sliceM/WAVE=planeM
    CopyScales/P gPlane,planeM
    SetScale d,0,0,"",planeM
    Variable linkedM=WaveExists(cubeM)
    if (linkedM)
        linkedM=DimSize(cubeM,0)==DimSize(srcM,0) && DimSize(cubeM,1)==DimSize(srcM,1) && DimSize(cubeM,2)==DimSize(srcM,2)
    endif
    if (linkedM)
        if (dimM==0)
            planeM=cubeM[idxM][p][q]
        elseif (dimM==1)
            planeM=cubeM[p][idxM][q]
        else
            planeM=cubeM[p][q][idxM]
        endif
        SetScale d,0,0,WaveUnits(cubeM,-1),planeM
    else
        Variable vM=DimOffset(srcM,dimM)+round(idxM)*DimDelta(srcM,dimM)
        if (dimM==2 && DimOffset(srcM,2)==0 && DimDelta(srcM,2)==1 && !strlen(WaveUnits(srcM,2)) && strlen(GetDimLabel(srcM,2,0)))
            vM=str2num(GetDimLabel(srcM,2,round(idxM)))
        endif
        if (numtype(vM) || vM==0)
            planeM=NaN
        else
            planeM=(numtype(gPlane[p][q]) || numtype(iPlane[p][q]) || iPlane[p][q]==0) ? NaN : gPlane[p][q]/(iPlane[p][q]/vM)
        endif
    endif
    return f_for3dmulti(planeM)
End
