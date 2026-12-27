#pragma TextEncoding = "UTF-8"
#pragma rtGlobals=3				// Use modern global access method and strict wave access
#pragma DefaultTab={3,20,4}		// Set default tab width in Igor Pro 9 and later
Function ButtonProc_extract3dslinecut(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_extract3dslinecut","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "extract3dslinecut()"
end

Proc extract3dslinecut(name)
	String name
	Prompt name,"Data name from nanonis"
	RQL_Event("args","extract3dslinecut","name="+RQL_S(name),1) // RQL29

	duplicate/o $name linecut3dsa
    make/O/N=(dimsize($name,2),dimsize($name,0)) linecut3dsa
    setscale/p x, dimoffset($name,2),dimdelta($name,2),linecut3dsa
	setscale/p y, dimoffset($name,0),dimdelta($name,0),linecut3dsa
	linecut3dsa=$name[q][0][p]
	//display;appendimage linecut3ds

End


Function ButtonProc_slice1ddpro(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_slice1ddpro","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "slice1ddpro()"
end

Proc slice1ddpro(matt)
	String matt="linecut3dsa"
	RQL_Event("args","slice1ddpro","matt="+RQL_S(matt),1) // RQL29
	slice1dd(matt)
end

Function slice1dd(matt)
	string matt
	Variable i
	wave n=$matt

	variable number
	number= dimsize(n,1)

	string stsname
	i=1
	do
		stsname="sts"+num2str(i)
		make/N=(dimsize(n,0))/o $stsname

		wave nn=$stsname
		setscale/p x, dimoffset(n,0),dimdelta(n,0),"",nn
		nn=n[p][i-1]
		i+=1
	while (i<number+1)
end
//////////////////////////////////////////////////////////////////////////////

//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
//This procedure used to automatically plot linecut from nanonis 3ds
//the datafolder is coverted to the subdatafolder
//Before launching this procedure, select a Nanonis .3ds file when prompted.
//This procedure will call the load procedure and retrieve the dI/dV and Height data from the subfolder to root:
//and automatically read the length scale and energy scale of the linecut.
//We defined some global variable, that allow user to reuse the procedure in one .pxp
//Only the first time use this procedure will call load procedure.
//If you are not the first time use this procedure, it will call the Killallgraph function to make sure layout correctly
//If you want to do SC gap fitting, please choose Advanced, if not just set that value to anynumber except "1", e.g. "0"
//There are several parameters we do not put on the head of procedure, that if you want to
//change, you need open the code to modify the Kernel.
//For example, the smooth time for reference normalization; the font size for figure plot,
//the gap fiting range, the lattice constant,....
//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
Function ButtonProc_AutoNanislinecut(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_AutoNanislinecut","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "AutoNanislinecut()"
end

Proc initialg()
	RQL_Event("proc","initialg","",1) // RQL29
	variable/G cktimesforAutol
	cktimesforAutol = 0
end
Proc initialgl()
	RQL_Event("proc","initialgl","",1) // RQL29
	variable/G loadforAutol
	loadforAutol = 0
end

Proc AutoNanislinecut(FFTp,partial1,partial2,AorB,flag,flag2,flag3)
	Variable FFTp = 24
	variable partial1 = 0
	variable partial2 = 0
	String AorB = "A"
	variable flag =0
	variable flag2 = 0
	variable flag3 = 0
	Prompt FFTp, "the P number of the FFT peak, where to pick the phase difference"
	Prompt partial1, "the Q Start of interested region of the linecut"
	Prompt partial2, "the Q End of interested region of the linecut"
	Prompt AorB, "A or B"
	Prompt flag, "Do you want advanced gap analysis (gap extraction & gapsize/Z-height correlation analysis)? Yes[1]/No[0]; \rIf yes, the fitting parameters need to be adjusted inside the codes"
	Prompt flag2, "Do you want normalized correlation ? Yes[1]/No[0]; \rIf yes, the smooth number for [Normalization reference curve] need to be adjusted inside the codes"
	Prompt flag3, "Do you want FFT phase analysis? Yes[1]/No[0];\rIf yes, the P value of FFT peak needs to be adjusted inside the codes"
	RQL_Event("args","AutoNanislinecut","FFTp="+RQL_N(FFTp) + ", " + "partial1="+RQL_N(partial1) + ", " + "partial2="+RQL_N(partial2) + ", " + "AorB="+RQL_S(AorB) + ", " + "flag="+RQL_N(flag) + ", " + "flag2="+RQL_N(flag2) + ", " + "flag3="+RQL_N(flag3),1) // RQL29

	variable ashift
	//Prompt ashift, "The offset of Drawing lattice line."

	////////////////////////////////////////////////////To make sure everytime rerun the Auto linecut, the previous graph can be close automatically, in order to make the layout correct.
	If (exists("cktimesforAutol") ==0)
		initialg()
	else
	endif
	if (cktimesforAutol == 0)
	else
		KillAllGraphs()
	endif
	////////////////////////////////////////////////////
	If (partial2 == 0)
	else
		if(mod(partial2-partial1,2) == 0)
		partial2+=1
		else
		endif
	endif

	////////////////////////////////////////////////////Load Data
	If (exists("loadforAutol") ==0)
		initialgl()
	else
	endif

	if (loadforAutol == 0)
		getFileFolderInfo/Q
		KP_LoadNanonisData(S_path)
		loadforAutol+=1
		string/G s_p
		s_p = S_path

	else
	endif
	////////////////////////////////////////////////////



	////////////////////////////// some variables for plot the figures
	variable fontsizee = 9//**** the size of the lable
	String fontsizees
	if (fontsizee < 10)
		fontsizees = "0"+num2str(fontsizee)
	else
		fontsizees = num2str(fontsizee)
	endif

	variable lableoffset = 10//**** offset the label
	//////////////////////////////

	//Prompt tname,"Nanonis Name of the 3ds"
	string tname
	tname=KP_GetLastLoadedNanonisFolder() // Grab the Nanonis name of 3ds from the last loaded data folder.

	string ttname
	ttname="root:"+PossiblyQuoteName(tname)
	SetDataFolder ttname
	string rawStem = StrVarOrDefault("KP_GridSourceStem",tname)
	string wname = rawStem+"_LI_Demod_1_Y"
	tname=KP_GridSafeStem(tname)
	duplicate/o $wname root:$tname
	String zname = tname+"_Z"
	string rawZ = rawStem+"_Z"
	string Znamea = tname+"_Za"
	duplicate/o $rawZ root:$znamea
	SetDataFolder root:

	extract3dslinecut(tname)

	if (partial2 == 0)
		partial2 = (dimsize(linecut3dsa,1)-1)
		partial1 = 0
	else
	endif

	duplicate/o/R=[0,dimsize(linecut3dsa,0)][partial1,partial2] linecut3dsa linecut3ds
	slice1ddpro("linecut3ds")
	variable totalnum=dimsize(linecut3ds,1)
	variable xstart=dimoffset(linecut3ds,0)
	variable xend=dimoffset(linecut3ds,0)+(dimsize(linecut3ds,0)-1)*dimdelta(linecut3ds,0)
	variable length = (dimsize(linecut3ds,1)-1)*dimdelta(linecut3ds,1)

	normrange("sts",totalnum,xstart,xend)
	smoothall("sts",totalnum,2)

	displaymulti("sts",1,totalnum)
	modifygraph width=250, height=450
	modifygraph width=0,height=0
	modifygraph lsize=1
	ModifyGraph mirror=2
	ModifyGraph tick=2
	Label left "\Z"+fontsizees+"\F'times'dI/dV (a.u.)";
	Label bottom "\Z"+fontsizees+"\F'times'Sample Bias\M\F'times'"+"\Z"+fontsizees+" (meV)"
	ModifyGraph fSize=6,tick=2
	ModifyGraph lblMargin=lableoffset

	variable shiftt
	shiftt=0.1*64/totalnum
	Constantoffset_n(shiftt,1)
	color_edc()

	linkstsmap_P("sts",1,totalnum)

	setscale/p y,dimoffset(linecut3ds,1),dimdelta(linecut3ds,1),"",mapsts
	setscale/p x,dimoffset(linecut3ds,1),dimdelta(linecut3ds,1),"",$znamea
	string znamed
	znamed=zname+"_d"
	duplicate/o $Znamea $znamed
	duplicate/o/R=[partial1,partial2] $Znamea $zname
	setscale/p x,dimoffset(mapsts,1),dimdelta(mapsts,1),"",$zname
	wavestats/Q $zname
	$zname-=V_min
	wavestats/Q $zname
	append/VERT/T $zname
	SetAxis top V_max-3*(V_max-V_min),*
	Label Left "\Z"+fontsizees+"\F'times'Distance (Å\M\F'times'"+"\Z"+fontsizees+")";DelayUpdate
	Label Top "\Z"+fontsizees+"\F'times'Tip Z-height (nm)"
	Label bottom "\Z"+fontsizees+"\F'times'Sample Bias\M\F'times'"+"\Z"+fontsizees+" (meV)"
	ModifyGraph lblMargin=lableoffset
	ModifyGraph fSize=6,tick=2
	///......................................................
	///From here this is advanced part to analysis SC gapsize
	///......................................................
	If (flag==1)


		variable numatoms
		variable lx //*************************[need adjust] this is the lattice constant along the line
		//lx = 3.8
		lx=length/FFTp
		print "converted lattice constance equal to "+num2str(lx)
		numatoms= round(length/lx)


		extrastsfrommap3dGuassian3(-3,-1,1,3,0) //*************************[need adjust] Fit the gap by GCB method
		print "statscorrelation(gapsizefit,$zname)" // Calculate the correlation coefficent
		print statscorrelation(gapsizefit,$zname)

		dowindow/F graph1
		findpeak/N/Q gapsizefit
		ashift=V_PeakLoc
		appendVline(ashift,lx,xend,numatoms,1) // Draw line on the linecut

		display $zname;append/R gapsizefit //simutannously display gap and height
		ModifyGraph rgb(gapsizefit)=(0,0,0)
		//Legend/C/N=text0/J/F=0/A=RB "\\s($zname)"+ zname+"\r\\s(gapsizefit) gapsizefit\r"
		TextBox/C/N=text1/F=0/B=1/A=LT "Pearson's Correlation\rR = "+num2str(statscorrelation(gapsizefit,$zname))
		Label Bottom "\Z"+fontsizees+"\F'times'Distance (Å\M\F'times'"+"\Z"+fontsizees+")";DelayUpdate
		Label Right "\Z"+fontsizees+"\F'times'Gap size (meV)"
		Label Left "\Z"+fontsizees+"\F'times'Tip Z-height (nm)"
		ModifyGraph fSize=6,tick=2
		ModifyGraph axRGB(left)=(65535,0,0),tlblRGB(left)=(65535,0,0),alblRGB(left)=(65535,0,0)
		ModifyGraph lblMargin=lableoffset

			Getaxis/Q RIGHT
			variable rrwlen1,rrwlen2
			rrwlen1=V_min
			rrwlen2=V_max

			Getaxis/Q Left
			variable lrwlen1,lrwlen2
			lrwlen1=V_min
			lrwlen2=V_max

			Getaxis/Q Bottom
			variable brwlen1,brwlen2
			brwlen1=V_min
			brwlen2=V_max



			variable rr
			String rawname
			rr=1
			do
				rawname="lines"+num2str(rr)
				append/VERT $rawname
				ModifyGraph rgb($rawname)=(0,0,65535),lstyle($rawname)=1,lsize($rawname)=0.2
				rr+=1
			while (rr<numatoms+1)
			SetAxis right rrwlen1,rrwlen2
			SetAxis left lrwlen1,lrwlen2
			SetAxis bottom brwlen1,brwlen2


		string destwave1
		destWave1="M_jointHistogram_origin"
		jointHistogram/BINS={10,10} $zname, gapsizefit //Joint Histogram
		duplicate/o M_jointHistogram $destwave1
		display;appendimage $destWave1
		print "jointHistogram/DEST="+destwave1+"/BINS={15,15} "+Zname+","+"gapsizefit"
		Modifygraph width=300,height=300
		Modifygraph width=0,height=0
		//Label Bottom "\Z"+fontsizees+"\F'times'Tip Z-height (nm)"
		//Label Left "\Z"+fontsizees+"\F'times'Gap size (meV)"
		//ModifyGraph fSize=6,tick=2
		//ModifyGraph lblMargin=lableoffset
		ModifyGraph noLabel=2,axThick=0


	else
	endif
	///......................................................

	///********************************Make curvature plot
	variable/g T_EDCT=5
	variable/g T_EDCW=5
	variable/g T_EDCF=.1
	variable/g t_EDCFi=.01
	variable/g T_MDCT=5
	variable/g T_MDCW=5
	variable/g T_MDCF=.1
	variable/g t_MDCFi=.01
	variable/g T_twoDF=.01
	variable/g T_twoDFi=.001
	variable/g T_twoDW=1
	variable/g T_2dUPdate=0
	string/g T_curv_data_STR

	string/g T_curv_data_STR
	string temp
	temp=“mapsts”
	T_curv_data_STR=temp
	EDCCurv()
	MDCcurv()
	twoDcurv()

	Curv_Panel()
	string ctrlName
	string/g t_curv_data_str
	string data=t_curv_data_str+"_curvh"
	idisp($data)
	append/VERT/T $zname
	wavestats/Q $zname
	SetAxis top V_max-3*(V_max-V_min),*
	modifygraph lsize=1
	ModifyGraph tick=2
	Label left "\Z"+fontsizees+"\F'times'Distance (Å\M\F'times'"+"\Z"+fontsizees+")";DelayUpdate
	Label bottom "\Z"+fontsizees+"\F'times'Sample Bias\M\F'times'"+"\Z"+fontsizees+" (meV)"
	Label top "\Z"+fontsizees+"\F'times'Tip Z-height (nm)"
	modifygraph width=250, height=450
	modifygraph width=0,height=0
	ModifyGraph fSize=6,tick=2
	ModifyGraph lblMargin=lableoffset


	///......................................................
	///From here this is advanced part to analysis SC gapsize
	///......................................................
	If (flag==1)
		appendVline(ashift,lx,xend,numatoms,1)
	else
	endif
	///......................................................


	///********************************************************Normalized correlation
	If (flag2==1 && flag == 1)
		Duplicate/o gapsizefit gapsizefit_ref
		Duplicate/o gapsizefit gapsizefit_norm
 		Smooth 200, gapsizefit_ref  //***************** Smooth number can be change
 		//Smooth 100, gapsizefit_ref
 		gapsizefit_norm = gapsizefit/gapsizefit_ref



 		String zname_ref
 		zname_ref = zname +"_ref"
 		string zname_norm
 		zname_norm = zname +"_norm"

 		Duplicate/o $zname $zname_norm

 		$zname_norm +=1
 		Duplicate/o $zname_norm $zname_ref
 		Duplicate/o $zname_norm Znamenormt

		Smooth 200, $zname_ref //***************** Smooth number can be change
 		//Smooth 100, $zname_ref
 		$zname_norm = Znamenormt / $zname_ref

 		print "statscorrelation(gapsizefit_norm,$zname_norm)" // Calculate the correlation coefficent
		print statscorrelation(gapsizefit_norm,$zname_norm)
 		display $zname_norm;append/R gapsizefit_norm //simutannously display the normalized gap and height
		ModifyGraph rgb(gapsizefit_norm)=(0,0,0)
		//Legend/C/N=text0/F=0/A=RB "\\s($zname_norm)"+zname_norm+"\r\\s(gapsizefit_norm) gapsizefit_norm"
		TextBox/C/N=text1/F=0/B=1/A=LT "Pearson's Correlation\rR = "+num2str(statscorrelation(gapsizefit_norm,$zname_norm))
		Label Bottom "\Z"+fontsizees+"\F'times'Distance (Å\M\F'times'"+"\Z"+fontsizees+")";DelayUpdate
		Label Right "\Z"+fontsizees+"\F'times'Normalized Gap (a.u.)"
		Label Left "\Z"+fontsizees+"\F'times'Normalized Z (a.u.)"
		ModifyGraph fSize=6,tick=2
		ModifyGraph axRGB(left)=(65535,0,0),tlblRGB(left)=(65535,0,0),alblRGB(left)=(65535,0,0)
		ModifyGraph lblMargin=lableoffset

			Getaxis/Q RIGHT
			variable rrlen1,rrlen2
			rrlen1=V_min
			rrlen2=V_max

			Getaxis/Q Left
			variable lrlen1,lrlen2
			lrlen1=V_min
			lrlen2=V_max

			Getaxis/Q Bottom
			variable brlen1,brlen2
			brlen1=V_min
			brlen2=V_max

			variable nn
			String normname

			nn=1
			do
				normname="lines"+num2str(nn)
				append/VERT $normname
				ModifyGraph rgb($normname)=(0,0,65535),lstyle($normname)=1,lsize($normname)=0.2
				nn+=1
			while (nn<numatoms+1)
			SetAxis right rrlen1,rrlen2
			SetAxis left lrlen1,lrlen2
			SetAxis bottom brlen1,brlen2


		string destwave2
		destWave2="M_jointHistogram_norm"
		jointHistogram/BINS={10,10} $zname_norm, gapsizefit_norm //Joint Histogram of the normalized gap and height
		duplicate/o M_jointHistogram $destwave2
		display;appendimage $destWave2
		print "jointHistogram/DEST="+destwave2+"/BINS={15,15} "+Zname_norm+","+"gapsizefit_norm"
		Modifygraph width=300,height=300
		Modifygraph width=0,height=0
		//Label Bottom "\Z"+fontsizees+"\F'times'Tip Z-height (nm)"
		//Label Left "\Z"+fontsizees+"\F'times'Gap size (meV)"
		//ModifyGraph fSize=6,tick=2
		//ModifyGraph lblMargin=lableoffset
		ModifyGraph noLabel=2,axThick=0
	else
	endif
	Print ""
	Print "AutoNanislinecut("+num2str(FFTp)+","+num2str(partial1)+","+num2str(partial2)+","+AorB+","+num2str(flag)+","+num2str(flag2)+","+num2str(flag3)+")"


	/////////////////////////////////////////////////////////////
 	/////////////////////////////////////////////////////////////
 	/////////////////////////////////////////////////////////////
 	//FFT part to extract the phase difference
 	/////////////////////////////////////////////////////////////
 	/////////////////////////////////////////////////////////////
 	/////////////////////////////////////////////////////////////
 	If (flag3==1 && flag == 1)

 		variable pointt //*********** this is the P value of the interesting FFT peak
 		pointt = FFTp  //******************* change this for different dataset
 		/////////////////////////////////////////////////////////

 		FFT/OUT=3/DEST=M_FFT_Amplitude  gapsizefit;
 		duplicate/o M_FFT_Amplitude FFT_Amp_gapsizefit
 		FFT_Amp_gapsizefit[0] = nan

 		variable xmarker
 		xmarker = dimoffset(FFT_Amp_gapsizefit,0)+dimdelta(FFT_Amp_gapsizefit,0)*pointt

 		make/N=1/o marker_gapA
 		Setscale/p x,xmarker,1,"",marker_gapA
 		marker_gapA = FFT_Amp_gapsizefit[pointt]

 		If (flag2==1)
 			FFT/OUT=3/DEST=M_FFT_Amplitude  gapsizefit_norm;
 			duplicate/o M_FFT_Amplitude FFT_Amp_gapsizefit_norm
			FFT_Amp_gapsizefit_norm[0] = nan

			make/N=1/o marker_gapNA
 			Setscale/p x,xmarker,1,"",marker_gapNA
 			marker_gapNA = FFT_Amp_gapsizefit_norm[pointt]

		else
		endif

		display FFT_Amp_gapsizefit; append marker_gapA
		ModifyGraph mode(marker_gapA)=3,marker(marker_gapA)=0,msize(marker_gapA)=5
		ModifyGraph lblMargin=lableoffset

		If (flag2==1)
			append/R FFT_Amp_gapsizefit_norm
			append/R marker_gapNA
			ModifyGraph mode(marker_gapNA)=3,marker(marker_gapNA)=0,msize(marker_gapNA)=5
			ModifyGraph lblMargin=lableoffset
		else
		endif

		Label Bottom "\Z"+fontsizees+"\F'times'1/L (Å\S\F'times'-1\M\F'times'"+"\Z"+fontsizees+")";DelayUpdate
		Label Left "\Z"+fontsizees+"\F'times'gap_amp (Raw)"
		ModifyGraph fSize=6,tick=2
		ModifyGraph lblMargin=lableoffset

		If (flag2==1)
			Label Right "\Z"+fontsizees+"\F'times'gap_amp (Norm)"
			ModifyGraph fSize=6,tick=2
			//Legend/C/N=text0/F=0
			ModifyGraph rgb(FFT_Amp_gapsizefit_norm)=(0,0,0)
			ModifyGraph rgb(marker_gapNA)=(0,0,0)
			ModifyGraph axRGB(left)=(65535,0,0),tlblRGB(left)=(65535,0,0),alblRGB(left)=(65535,0,0)
 			ModifyGraph lblMargin=lableoffset

 		else
 		endif
 		/////////////////////////////////////////////////////////////
		FFT/OUT=3/DEST=M_FFT_Amplitude  $zname;
		String FFTampzname
		FFTampzname = "FFT_Amp_"+zname
		duplicate/o M_FFT_Amplitude $FFTampzname
		$FFTampzname[0] = nan

		make/N=1/o marker_ZA
 		Setscale/p x,xmarker,1,"",marker_ZA
 		marker_ZA = $FFTampzname[pointt]



		If (flag2==1)
		FFT/OUT=3/DEST=M_FFT_Amplitude  $zname_norm;
		String FFTampzname_norm
		FFTampzname_norm = "FFT_Amp_"+zname_norm
		duplicate/o M_FFT_Amplitude $FFTampzname_norm
		$FFTampzname_norm[0] = nan

		make/N=1/o marker_ZNA
 		Setscale/p x,xmarker,1,"",marker_ZNA
 		marker_ZNA = $FFTampzname_norm[pointt]

		else
		endif

		display $FFTampzname; ; append marker_ZA
		ModifyGraph mode(marker_ZA)=3,marker(marker_ZA)=0,msize(marker_ZA)=5
		ModifyGraph lblMargin=lableoffset


		If (flag2==1)
			append/R $FFTampzname_norm
			append/R marker_ZNA
			ModifyGraph mode(marker_ZNA)=3,marker(marker_ZNA)=0,msize(marker_ZNA)=5
			ModifyGraph lblMargin=lableoffset

		else
		endif

		Label Bottom "\Z"+fontsizees+"\F'times'1/L (Å\S\F'times'-1\M\F'times'"+"\Z"+fontsizees+")";DelayUpdate
		Label Left "\Z"+fontsizees+"\F'times'Z_amp (Raw)"
		ModifyGraph fSize=6,tick=2
		ModifyGraph lblMargin=lableoffset

		If (flag2==1)
			Label Right "\Z"+fontsizees+"\F'times'Z_amp (Norm)"
			ModifyGraph fSize=6,tick=2
			//Legend/C/N=text0/F=0
			ModifyGraph rgb($FFTampzname_norm)=(0,0,0)
			ModifyGraph rgb(marker_ZNA)=(0,0,0)
			ModifyGraph axRGB(left)=(65535,0,0),tlblRGB(left)=(65535,0,0),alblRGB(left)=(65535,0,0)
			ModifyGraph lblMargin=lableoffset

		else
		endif
		/////////////////////////////////////////////////////////////
		FFT/OUT=5/DEST=M_FFT_Phase  gapsizefit;
 		duplicate/o M_FFT_Phase FFT_p_gapsizefit
 		FFT_p_gapsizefit[0] = nan

 		make/N=1/o marker_gapp
 		Setscale/p x,xmarker,1,"",marker_gapp
 		marker_gapp = FFT_p_gapsizefit[pointt]

 		If (flag2==1)
 			FFT/OUT=5/DEST=M_FFT_Phase  gapsizefit_norm;
 			duplicate/o M_FFT_Phase FFT_p_gapsizefit_norm
			FFT_p_gapsizefit_norm[0] = nan

			make/N=1/o marker_gapNp
 			Setscale/p x,xmarker,1,"",marker_gapNp
 			marker_gapNp = FFT_p_gapsizefit_norm[pointt]
		else
		endif


		display FFT_p_gapsizefit; append marker_gapp
		ModifyGraph mode(marker_gapp)=3,marker(marker_gapp)=0,msize(marker_gapp)=5
		ModifyGraph lblMargin=lableoffset

		If (flag2==1)
			append/R FFT_p_gapsizefit_norm
			append/R marker_gapNp
			ModifyGraph mode(marker_gapNp)=3,marker(marker_gapNp)=0,msize(marker_gapNp)=5
			ModifyGraph lblMargin=lableoffset

		else
		endif

		Label Bottom "\Z"+fontsizees+"\F'times'1/L (Å\S\F'times'-1\M\F'times'"+"\Z"+fontsizees+")";DelayUpdate
		Label Left "\Z"+fontsizees+"\F'times'gap_phs (Raw)"
		ModifyGraph fSize=6,tick=2
		ModifyGraph lblMargin=lableoffset

		If (flag2==1)
			Label Right "\Z"+fontsizees+"\F'times'gap_phs (Norm)"
			ModifyGraph fSize=6,tick=2
			//Legend/C/N=text0/F=0
			ModifyGraph rgb(FFT_p_gapsizefit_norm)=(0,0,0)
			ModifyGraph rgb(marker_gapNp)=(0,0,0)
			ModifyGraph axRGB(left)=(65535,0,0),tlblRGB(left)=(65535,0,0),alblRGB(left)=(65535,0,0)
			ModifyGraph lblMargin=lableoffset

		else
		endif

		/////////////////////////////////////////////////////////////
		FFT/OUT=5/DEST=M_FFT_Phase  $zname;
		String FFTpzname
		FFTpzname = "FFT_p_"+zname
		duplicate/o M_FFT_Phase $FFTpzname
		$FFTpzname[0] = nan

		make/N=1/o marker_Zp
 		Setscale/p x,xmarker,1,"",marker_Zp
 		marker_Zp = $FFTpzname[pointt]


		If (flag2==1)
			FFT/OUT=5/DEST=M_FFT_Phase  $zname_norm;
			String FFTpzname_norm
			FFTpzname_norm = "FFT_p_"+zname_norm
			duplicate/o M_FFT_Phase $FFTpzname_norm
			$FFTpzname_norm[0] = nan

			make/N=1/o marker_ZNp
 			Setscale/p x,xmarker,1,"",marker_ZNp
 			marker_ZNp = $FFTpzname_norm[pointt]
		else
		endif

		display $FFTpzname; append marker_Zp
		ModifyGraph mode(marker_Zp)=3,marker(marker_Zp)=0,msize(marker_Zp)=5
		ModifyGraph lblMargin=lableoffset

		If (flag2==1)
			append/R $FFTpzname_norm
			append/R marker_ZNp
			ModifyGraph mode(marker_ZNp)=3,marker(marker_ZNp)=0,msize(marker_ZNp)=5
			ModifyGraph lblMargin=lableoffset

		else
		endif

		Label Bottom "\Z"+fontsizees+"\F'times'1/L (Å\S\F'times'-1\M\F'times'"+"\Z"+fontsizees+")";DelayUpdate
		Label Left "\Z"+fontsizees+"\F'times'Z_phs (Raw)"
		ModifyGraph fSize=6,tick=2
		ModifyGraph lblMargin=lableoffset

		If (flag2==1)
			Label Right "\Z"+fontsizees+"\F'times'Z_phs (Norm)"
			ModifyGraph fSize=6,tick=2
			//Legend/C/N=text0/F=0
			ModifyGraph rgb($FFTpzname_norm)=(0,0,0)
			ModifyGraph rgb(marker_ZNp)=(0,0,0)
			ModifyGraph axRGB(left)=(65535,0,0),tlblRGB(left)=(65535,0,0),alblRGB(left)=(65535,0,0)
			ModifyGraph lblMargin=lableoffset

		else
		endif

		variable difphaseraw
		if (abs(marker_gapp[0]*180/pi-marker_Zp[0]*180/pi) < 180)
			difphaseraw = abs(marker_gapp[0]*180/pi-marker_Zp[0]*180/pi)
		else
			difphaseraw = 360 - abs(marker_gapp[0]*180/pi-marker_Zp[0]*180/pi)
		endif

		print ""
		print ""
		Print "//*********************************************************//"
		Print "//****************Phase Analysis Report********************//"
		Print "//*********************************************************//"
		Print "//**The feature peak position: P = "+num2str(pointt)+" **********************//"
		Print "//**The feature peak Value: x = "+num2str(xmarker)+" Å-1 ***************//"
		Print "//**************** 1st Raw Data ***************************//"
		Print "//** Z(phase) = "+num2str(marker_Zp[0]*180/pi)+" degree ****************************//"
		Print "//** Gap(phase) = "+num2str(marker_gapp[0]*180/pi)+" degree ***************************//"
		Print "//** difference = "+num2str(difphaseraw)+" degree ***************************//"

		display FFT_p_gapsizefit; append/R $FFTpzname
		Label Bottom "\Z"+fontsizees+"\F'times'1/L (Å\S\F'times'-1\M\F'times'"+"\Z"+fontsizees+")";DelayUpdate
		Label Left "\Z"+fontsizees+"\F'times'gap_phs (Raw)"
		Label Right "\Z"+fontsizees+"\F'times'Z_phs (Raw)"
		ModifyGraph fSize=6,tick=2
		ModifyGraph rgb(FFT_p_gapsizefit)=(0,0,0)
		ModifyGraph axRGB(right)=(65535,0,0),tlblRGB(right)=(65535,0,0),alblRGB(right)=(65535,0,0)
		append marker_gapp
		ModifyGraph rgb(marker_gapp)=(0,0,0)
		ModifyGraph mode(marker_gapp)=3,marker(marker_gapp)=0,msize(marker_gapp)=5
		append/R marker_Zp
		ModifyGraph mode(marker_Zp)=3,marker(marker_Zp)=0,msize(marker_Zp)=5
		TextBox/C/N=text0/A=RT "The feature peak position: P = "+num2str(pointt)+"\rThe feature peak Value: x = "+num2str(xmarker)+" Å-1\rd(phase)_raw = "+num2str(difphaseraw)+" degree"
		ModifyGraph lblMargin=lableoffset

		If (flag2==1)
			variable difphasenorm
			if (abs(marker_gapNp[0]*180/pi-marker_ZNp[0]*180/pi) < 180)
				difphasenorm = abs(marker_gapNp[0]*180/pi-marker_ZNp[0]*180/pi)
			else
				difphasenorm = 360 - abs(marker_gapNp[0]*180/pi-marker_ZNp[0]*180/pi)
			endif
			Print "//**************** 2nd Normalized Data ********************//"
			Print "//** Z(phase) = "+num2str(marker_ZNp[0]*180/pi)+" degree *****************************//"
			Print "//** Gap(phase) = "+num2str(marker_gapNp[0]*180/pi)+" degree ****************************//"
			Print "//** difference = "+num2str(difphasenorm)+" degree ***************************//"
			Print "//*********************************************************//"
			display FFT_p_gapsizefit_norm; append/R $FFTpzname_norm
			Label Bottom "\Z"+fontsizees+"\F'times'1/L (Å\S\F'times'-1\M\F'times'"+"\Z"+fontsizees+")";DelayUpdate
			Label Left "\Z"+fontsizees+"\F'times'gap_phs (Norm)"
			Label Right "\Z"+fontsizees+"\F'times'Z_phs (Norm)"
			ModifyGraph fSize=6,tick=2
			ModifyGraph rgb(FFT_p_gapsizefit_norm)=(0,0,0)
			ModifyGraph axRGB(right)=(65535,0,0),tlblRGB(right)=(65535,0,0),alblRGB(right)=(65535,0,0)
			append marker_gapNp
			ModifyGraph rgb(marker_gapNp)=(0,0,0)
			ModifyGraph mode(marker_gapNp)=3,marker(marker_gapNp)=0,msize(marker_gapNp)=5
			append/R marker_ZNp
			ModifyGraph mode(marker_ZNp)=3,marker(marker_ZNp)=0,msize(marker_ZNp)=5
			TextBox/C/N=text0/A=RT "The feature peak position: P = "+num2str(pointt)+"\rThe feature peak Value: x = "+num2str(xmarker)+" Å-1\rd(phase)_norm = "+num2str(difphasenorm)+" degree"
			ModifyGraph lblMargin=lableoffset

		else
		endif


		///////////////////////////////////do layout//////////////////////////////////////////

		if (flag2 == 1)
		•Preferences 1 //The preference is not incorporate in procedure,
					   // we "capture-preference" the window size and zoom setting for layout,
					   //but in order to use that we delibrately turn on the preference before plot layout,
					   //also we do not want the preference influenc other code, we turn it off at the end.
		•layout;LayoutPageAction size(-1)=(959, 540), margins(-1)=(0, 0, 0, 0)
		•AppendToLayout/T Graph0
		•ModifyLayout width(Graph0)=140,height(Graph0)=250
		•AppendToLayout/T Graph1
		•ModifyLayout left(Graph1)=144,top(Graph1)=0,width(Graph1)=140,height(Graph1)=250
		•ModifyLayout top(Graph1)=3
		•AppendToLayout/T mapsts_CurvH_plot
		•ModifyLayout width(mapsts_CurvH_plot)=140,height(mapsts_CurvH_plot)=250
		•ModifyLayout left(mapsts_CurvH_plot)=288,top(mapsts_CurvH_plot)=3
		•AppendToLayout/T Graph8
		•ModifyLayout left(Graph8)=432,width(Graph8)=238,height(Graph8)=125
		•AppendToLayout/T Graph7
		•ModifyLayout width(Graph7)=238,height(Graph7)=125
		•ModifyLayout left(Graph7)=670
		•AppendToLayout/T Graph10
		•ModifyLayout width(Graph10)=238,height(Graph10)=125
		•ModifyLayout left(Graph10)=432,top(Graph10)=128
		•AppendToLayout/T Graph9
		•ModifyLayout width(Graph9)=238,height(Graph9)=125
		•ModifyLayout left(Graph9)=670,top(Graph9)=128
		•AppendToLayout/T Graph3
		•ModifyLayout width(Graph3)=452,height(Graph3)=122
		•ModifyLayout top(Graph3)=245,height(Graph3)=144
		•AppendToLayout/T Graph5
		•ModifyLayout width(Graph5)=452,height(Graph5)=144
		•ModifyLayout top(Graph5)=378
		•AppendToLayout/T Graph4
		•ModifyLayout left(Graph4)=-30,top(Graph4)=352,width(Graph4)=100,height(Graph4)=72
		•AppendToLayout/T Graph6
		•ModifyLayout left(Graph6)=-30,top(Graph6)=490,width(Graph6)=100,height(Graph6)=72
		•AppendToLayout/T Graph11
		•ModifyLayout width(Graph11)=472,height(Graph11)=130
		•ModifyLayout left(Graph11)=454,top(Graph11)=256
		•AppendToLayout/T Graph12;
		•ModifyLayout width(Graph12)=472,height(Graph12)=130,left(Graph12)=454,top(Graph12)=367
		•ModifyLayout frame=0,trans=1
		// Label this layout with its data identifier and channel only.
		// Acquisition conditions are not known here.
		•TextBox/C/N=text0/A=RB/X=0.00/Y=4.00 "\\Z18"+tname+" / X"+AorB
		// Keep private source folders out of exported layouts.

		cktimesforAutol+=1
		else
		endif
		/////////////////////////////////////////////////////////////
	else
	endif
	Preferences 0
	If (flag2==1)
	SavePICT/O/P=home/E=-5/B=360
	Print ""
	Print "dowindow/F layout0; SavePICT/O/P=home/E=-5/B=360"
	dowindow/F graph1
	appendVline(ashift,lx,xend,numatoms,0)
	dowindow/F layout0
	else
	endif
	KP_NanonisCleanup()
end






//***************************************************************************************************************************************
//***************************************************************************************************************************************
//This procedure do autoloading and plot of the GridMap data from nanonis.
//It can automatically load data and read the dim value of the grid data.
//The Nanonis loading is handled by KP_LoadNanonisData, so this no longer requires the KM package.
//***************************************************************************************************************************************
//***************************************************************************************************************************************
Function ButtonProc_autoloadgrid(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_autoloadgrid","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "autoloadgrid()"
end

Proc autoloadgrid()
	RQL_Event("proc","autoloadgrid","",1) // RQL29
	GetFileFolderInfo/Q/Z=2
	if (V_Flag != 0)
	RQL_Event("cancel","autoloadgrid","picker returned without selection",1) // RQL29
		return
	endif
	String gridName = KP_ImportGridMaps(S_path)
	if (strlen(gridName) == 0)
		return
	endif
	SetDataFolder root:
	d3d(gridName,2)
End

Function/S KP_GridSafeStem(stem)
	String stem
	if (GrepString(stem, "^[A-Za-z][A-Za-z0-9_]*$"))
		return stem
	endif
	return CleanupName(stem, 0)
End

Static Function KP_GridNameBusy(stem)
	String stem
	String suffixes = "_G;_T;_I;_G_Z_map;_G_R_map;_G_Rho_map;_G_L_map;"
	// Opening the viewer creates waves too. For example, Zslice_demo_G
	// might already be the original cube of a file named Zslice_demo.
	String prefixes = "Zslice_;sgsg_;Zpp_;sts_;Hist_Zslice_;fit_Hist_Zslice_;c_Zslice_;"
	String names = ""
	Variable k
	for (k = 0; k < ItemsInList(suffixes); k += 1)
		names += stem + StringFromList(k, suffixes) + ";"
	endfor
	for (k = 0; k < ItemsInList(prefixes); k += 1)
		names += StringFromList(k, prefixes) + stem + "_G;"
	endfor
	String sliceName = "Zslice_" + stem + "_G"
	names += sliceName + "_FFT;" + sliceName + "_FFT_Modula;" + sliceName + "_FFT_sym;"
	String objectPath
	for (k = 0; k < ItemsInList(names); k += 1)
		objectPath = "root:" + StringFromList(k, names)
		if (Exists(objectPath) || DataFolderExists(objectPath))
			return 1
		endif
	endfor
	return 0
End

// Reuse the original stem for the first import. All seven results of each
// subsequent import share a fresh prefix, even after its raw folder is gone.
Function/S KP_ImportGridMaps(pathStr)
	String pathStr
	RQL_Event("call","KP_ImportGridMaps","pathStr="+RQL_S(pathStr),1) // RQL29
	if (strlen(pathStr) == 0 || CmpStr(ParseFilePath(4, pathStr, ":", 0, 0), "3ds"))
		Print "Auto GridMp requires a Nanonis .3ds grid."
	RQL_Event("reject","KP_ImportGridMaps","expected 3ds path" + ", " + "pathStr="+RQL_S(pathStr),1) // RQL29
		return ""
	endif
	Wave/WAVE/Z loaded = KP_LoadNanonisData(pathStr)
	if (!WaveExists(loaded))
	RQL_Event("reject","KP_ImportGridMaps","no waves returned" + ", " + "pathStr="+RQL_S(pathStr),1) // RQL29
		return ""
	endif
	String folderName = KP_GetLastLoadedNanonisFolder()
	String folderPath = "root:" + PossiblyQuoteName(folderName)
	DFREF sourceDF = $folderPath
	SVAR rawStem = sourceDF:KP_GridSourceStem
	Wave/Z sig = sourceDF:$(rawStem + "_LI_Demod_1_Y")
	Wave/Z height = sourceDF:$(rawStem + "_Z")
	Wave/Z current = sourceDF:$(rawStem + "_Current")
	if (!WaveExists(sig) || !WaveExists(height) || !WaveExists(current))
		Print "Auto GridMp needs Current and LI Demod 1 Y. Raw data retained in " + folderPath
	RQL_Event("reject","KP_ImportGridMaps","missing channel" + ", " + "pathStr="+RQL_S(pathStr),1) // RQL29
		return ""
	endif
	String baseStem = KP_GridSafeStem(folderName)
	String stem = baseStem
	Variable serial = 0
	do
		if (!KP_GridNameBusy(stem))
			break
		endif
		serial += 1
		stem = baseStem + "_" + num2istr(serial)
	while (1)
	DFREF prior = GetDataFolderDFR()
	SetDataFolder root:
	RQL_Event("state","KP_ImportGridMaps","folderPath="+RQL_S(folderPath) + ", " + "stem="+RQL_S(stem),1) // RQL29
	String/G s_p = pathStr
	Duplicate sig $(stem + "_G")/WAVE=outG
	Duplicate height $(stem + "_T")
	Duplicate current $(stem + "_I")/WAVE=outI
	Z_R_Rhomap(outG, outI, 2)
	SetDataFolder prior
	KillDataFolder/Z $folderPath
	KP_NanonisCleanup()
	return stem + "_G"
End
//******************************************************************
//******************************************************************
//******************************************************************
//** If the matrix is symmetric in energy, at loading automatically
//** calculate the Z map R map and ρ map, L map
Function ButtonProc_Z_R_Rhomapc(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Z_R_Rhomapc","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "Z_R_Rhomapc()"
end
Proc Z_R_Rhomapc(wg,wi,zn_consl)
	string wg = stringfromlist(0,getall3dwave())
	string wi = stringfromlist(1,getall3dwave())
	variable zn_consl = 2
	prompt wg,"Name of G matrix (3D)"
	prompt wi,"Name of I matrix (3D)"
	prompt zn_consl,"Index of Energy"
	RQL_Event("args","Z_R_Rhomapc","wg="+RQL_S(wg) + ", " + "wi="+RQL_S(wi) + ", " + "zn_consl="+RQL_N(zn_consl),1) // RQL29
	Z_R_Rhomap($wg,$wi,zn_consl)
end
// Use the physical bias axis, including the per-layer mV labels on
// Nanonis multi-segment grids. Do not infer zero from the middle index.
Static Function/WAVE KP_GridBiasAxis(w,dim)
	Wave w
	Variable dim
	Variable n = DimSize(w,dim)
	Make/FREE/D/N=(n) bias = DimOffset(w,dim) + p * DimDelta(w,dim)
	if (dim == 2 && DimOffset(w,dim) == 0 && DimDelta(w,dim) == 1 && !strlen(WaveUnits(w,dim)) && strlen(GetDimLabel(w,dim,0)))
		Make/FREE/D/N=(n) labels = str2num(GetDimLabel(w,dim,p))
		WaveStats/Q/M=1 labels
		if (V_npnts == n)
			SetScale d,0,0,"mV",labels
			return labels
		endif
	endif
	return bias
End

// A mirror must be a measured layer. Allow 0.001 of the smallest step
// for calibration round-off, without rounding a missing partner into range.
// A self-pair marks nominal zero. The input wave is never modified.
Static Function/WAVE KP_GridBiasPairs(bias)
	Wave bias
	Variable n = numpnts(bias), i, j, step, limit = Inf
	Make/FREE/D/N=(n) partner = -1
	if (n == 1)
		partner[0] = bias[0] == 0 ? 0 : -1
		return partner
	endif
	Variable direction = bias[n-1] > bias[0] ? 1 : -1
	for (i=1; i<n; i+=1)
		step = direction*(bias[i]-bias[i-1])
		if (numtype(step) || step <= 0)
			Print "Grid maps require a monotonic bias axis. No unique pairing."
			return partner
		endif
		limit = min(limit,step)
	endfor
	limit *= 1e-3
	i = 0
	j = n-1
	do
		Variable mismatch = direction*(bias[i]+bias[j])
		if (abs(mismatch) <= limit)
			partner[i] = j
			partner[j] = i
			i += 1
			j -= 1
		elseif (mismatch < 0)
			i += 1
		else
			j -= 1
		endif
	while (i <= j)
	return partner
End

Function Z_R_Rhomap(wg,wi,zn_consl)
	Wave wg,wi
	Variable zn_consl
	RQL_Event("call","Z_R_Rhomap","wg="+RQL_W(wg) + ", " + "wi="+RQL_W(wi) + ", " + "zn_consl="+RQL_N(zn_consl),1) // RQL29
	RQL_Input("Z_R_Rhomap",wg) // RQL29
	RQL_Input("Z_R_Rhomap",wi) // RQL29
	Variable zn = zn_consl, i, j, n, missing = 0, voltage
	if (numtype(zn) || zn < 0 || zn > 2 || zn != round(zn) || WaveDims(wg) != 3 || WaveDims(wi) != 3)
		Print "Grid maps require two 3D waves and a bias dimension of 0, 1 or 2."
	RQL_Event("reject","Z_R_Rhomap","Grid maps require two 3D waves and a bias dimension of 0, 1 or 2.",1) // RQL29
		return -1
	endif
	for (i=0; i<3; i+=1)
		if (DimSize(wg,i) != DimSize(wi,i))
			Print "Grid maps require matching channel dimensions."
	RQL_Event("reject","Z_R_Rhomap","Grid maps require matching channel dimensions.",1) // RQL29
			return -1
		endif
	endfor
	Variable/G zn_cons = zn
	Wave bias = KP_GridBiasAxis(wg,zn)
	Wave mirror = KP_GridBiasPairs(bias)
	n = numpnts(bias)
	String Zmap = NameOfWave(wg)+"_Z_map"
	String Rmap = NameOfWave(wg)+"_R_map"
	String Rhomap = NameOfWave(wg)+"_Rho_map"
	String Lmap = NameOfWave(wg)+"_L_map"
	Make/O/S/N=(DimSize(wg,0),DimSize(wg,1),DimSize(wg,2)) $Zmap/WAVE=Zmapw
	CopyScales wg,Zmapw
	SetScale d,0,0,"",Zmapw
	if (strlen(WaveUnits(bias,-1)))
		for (i=0; i<n; i+=1)
			SetDimLabel 2,i,$GetDimLabel(wg,2,i),Zmapw
		endfor
	endif
	Duplicate/O Zmapw,$Rmap/WAVE=Rmapw
	Duplicate/O Zmapw,$Rhomap/WAVE=Rhomapw
	Duplicate/O Zmapw,$Lmap/WAVE=Lmapw
	SetScale d,0,0,WaveUnits(wi,-1),Rhomapw
	if (strlen(WaveUnits(wi,-1)) && !CmpStr(WaveUnits(wg,-1),WaveUnits(wi,-1)))
		String vunit = WaveUnits(wg,zn)
		if (strlen(WaveUnits(bias,-1)))
			vunit = WaveUnits(bias,-1)
		endif
		SetScale d,0,0,vunit,Lmapw
	endif

	// L uses only this layer. At nominal zero the raw quotient is undefined.
	// Z and signed R use actual quotients, never extrapolated limits.
	for (i=0; i<n; i+=1)
		j = mirror[i]
		voltage = bias[i]
		if (j < 0)
			missing += 1
		endif
		if (zn == 0)
			if (j == i || voltage == 0 || numtype(voltage))
				Lmapw[i][][] = NaN
			else
				Lmapw[i][][] = numtype(wg[i][q][r]) || numtype(wi[i][q][r]) || wi[i][q][r] == 0 ? NaN : wg[i][q][r]/(wi[i][q][r]/voltage)
			endif
			if (j < 0)
				Zmapw[i][][] = NaN
				Rmapw[i][][] = NaN
				Rhomapw[i][][] = NaN
			else
				Zmapw[i][][] = numtype(wg[i][q][r]) || numtype(wg[j][q][r]) || wg[j][q][r] == 0 ? NaN : wg[i][q][r]/wg[j][q][r]
				Rmapw[i][][] = numtype(wi[i][q][r]) || numtype(wi[j][q][r]) || wi[j][q][r] == 0 ? NaN : wi[i][q][r]/wi[j][q][r]
				Rhomapw[i][][] = numtype(wi[i][q][r]) || numtype(wi[j][q][r]) ? NaN : wi[i][q][r]-wi[j][q][r]
			endif
		elseif (zn == 1)
			if (j == i || voltage == 0 || numtype(voltage))
				Lmapw[][i][] = NaN
			else
				Lmapw[][i][] = numtype(wg[p][i][r]) || numtype(wi[p][i][r]) || wi[p][i][r] == 0 ? NaN : wg[p][i][r]/(wi[p][i][r]/voltage)
			endif
			if (j < 0)
				Zmapw[][i][] = NaN
				Rmapw[][i][] = NaN
				Rhomapw[][i][] = NaN
			else
				Zmapw[][i][] = numtype(wg[p][i][r]) || numtype(wg[p][j][r]) || wg[p][j][r] == 0 ? NaN : wg[p][i][r]/wg[p][j][r]
				Rmapw[][i][] = numtype(wi[p][i][r]) || numtype(wi[p][j][r]) || wi[p][j][r] == 0 ? NaN : wi[p][i][r]/wi[p][j][r]
				Rhomapw[][i][] = numtype(wi[p][i][r]) || numtype(wi[p][j][r]) ? NaN : wi[p][i][r]-wi[p][j][r]
			endif
		else
			if (j == i || voltage == 0 || numtype(voltage))
				Lmapw[][][i] = NaN
			else
				Lmapw[][][i] = numtype(wg[p][q][i]) || numtype(wi[p][q][i]) || wi[p][q][i] == 0 ? NaN : wg[p][q][i]/(wi[p][q][i]/voltage)
			endif
			if (j < 0)
				Zmapw[][][i] = NaN
				Rmapw[][][i] = NaN
				Rhomapw[][][i] = NaN
			else
				Zmapw[][][i] = numtype(wg[p][q][i]) || numtype(wg[p][q][j]) || wg[p][q][j] == 0 ? NaN : wg[p][q][i]/wg[p][q][j]
				Rmapw[][][i] = numtype(wi[p][q][i]) || numtype(wi[p][q][j]) || wi[p][q][j] == 0 ? NaN : wi[p][q][i]/wi[p][q][j]
				Rhomapw[][][i] = numtype(wi[p][q][i]) || numtype(wi[p][q][j]) ? NaN : wi[p][q][i]-wi[p][q][j]
			endif
		endif
	endfor
	if (missing)
		Printf "Grid maps: %d of %d layers have no opposite bias. Z, R and rho are NaN there.\r",missing,n
	endif
	RQL_Event("summary","Z_R_Rhomap","layers="+RQL_N(n) + ", " + "missing="+RQL_N(missing),1) // RQL29
	RQL_Output("Z_R_Rhomap",Zmapw) // RQL29
	RQL_Output("Z_R_Rhomap",Rmapw) // RQL29
	RQL_Output("Z_R_Rhomap",Rhomapw) // RQL29
	RQL_Output("Z_R_Rhomap",Lmapw) // RQL29
	return 0
End
//***************************************************************************************************************************************
//***************************************************************************************************************************************


//***************************************************************************************************************************************
//***************************************************************************************************************************************
//***************************************************************************************************************************************
// Auto Gate map
//***************************************************************************************************************************************
//***************************************************************************************************************************************
//***************************************************************************************************************************************
//***************************************************************************************************************************************
Function ButtonProc_autogatemap(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_autogatemap","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "gatemapauto()"
end
Proc gatemapauto(x,y,gate, evenornot,Interpnum)
	variable x=0
    variable y=8//y=1: current// y=8: dI/dV
    Variable gate=3
    variable evenornot = 1
    variable Interpnum =300
	prompt x,"Column Number of x wave"
    prompt y,"Column Number of y wave"
    Prompt gate,"Column number for gate"
    prompt evenornot,"Gate even spacing?",popup"Yes;No"
    Prompt Interpnum,"If gate is not even spacing, how many points you want to interpolate"
	RQL_Event("args","gatemapauto","x="+RQL_N(x) + ", " + "y="+RQL_N(y) + ", " + "gate="+RQL_N(gate) + ", " + "evenornot="+RQL_N(evenornot) + ", " + "Interpnum="+RQL_N(Interpnum),1) // RQL29

    setDataFolder Root:
	Makegraphtable()
    LoadDataFromNewmkgate(x,y,gate)
    Initialize_Global_Variables()
	Variable rqN=DimSize(File_Name,0)-1
	if (!RQS_SameLength("sts",rqN) || !RQS_SameLength("gate_",rqN))
		Abort "Each series must have equal lengths for stacking."
	endif
	if (rqN<2 || strlen(File_Name[0]) || !RQS_RangeOK("sts",1,rqN,1) || !RQS_RangeOK("gate_",1,rqN,1))
		Abort "Check the gate values and spectra for the files just loaded."
	endif
    linkstsmapgate("gate_",rqN,1)
    make/N=(rqN)/o gatewave
    gatewave[]=gatemat[0][p]
    rescalexmultiwhat("sts",rqN,1000)
    normrange("sts",rqN,dimoffset(sts1,0),dimoffset(sts1,0)+(dimsize(sts1,0)-1)*dimdelta(sts1,0))

    if(evenornot == 1)
    linkstsmap("sts",rqN,1)
    setscale/p y, gatewave[0],(gatewave[1]-gatewave[0]),"",mapsts
    modifygraph width=250, height=450
	modifygraph width=0, height=0
	modifygraph lsize=1
	ModifyGraph mirror=2
	ModifyGraph tick=2
	ModifyImage mapsts ctab= {*,*,VioletOrangeYellow,0}
	Label left "\Z20\F'times'Gate (V)";DelayUpdate
	Label bottom "\\Z20\F'times'Sample Bias\M\F'times'\Z20 (meV)"
    endif
    if(evenornot == 2)
    linkstsmapgl("sts",rqN,1)
    rescalemapasa1dcurve("mapsts","gatewave",Interpnum)
    modifygraph width=250, height=450
	modifygraph width=0, height=0
	modifygraph lsize=1
	ModifyGraph mirror=2
	ModifyGraph tick=2
	ModifyImage even_mapsts ctab= {*,*,VioletOrangeYellow,0}
	Label left "\Z20\F'times'Gate (V)";DelayUpdate
	Label bottom "\\Z20\F'times'Sample Bias\M\F'times'\Z20 (mV)"
    endif

    killwaves gatemat, gatewave
end
Proc LoadDataFromNewmkgate(x,y,gate)
	variable x=0
    variable y=5//y=1: current// y=8: dI/dV
    Variable gate=3 //
	RQL_Event("args","LoadDataFromNewmkgate","x="+RQL_N(x) + ", " + "y="+RQL_N(y) + ", " + "gate="+RQL_N(gate),1) // RQL29

    newpath /O tempPath
	String Pathname="tempPath"
	Variable  Loadn=ItemsInList(IndexedFile($PathName,-1,".dat"))
	//print IndexedFile($PathName,-1,".dat")
	Variable  DataNum
	String  savedDataFolder=getDataFolder(1)
	String 	Filename, FolderName
	String kstring
	Variable condition
	Variable n,m
	Variable index
	Variable firstnumfirst,firstnumlast,secondnumfirst,secondnumlast,i
	String datalist=IndexedFile($pathName, -1, ".dat")//For arrange data
	String objName
	if(wintype("Information_table")==0)
		DataNum=0
	endif
	if(winType("Information_table")==2)
		DataNum=Dimsize(File_Name,0)
	endif
		m=loadn-DataNum+1
		InSertPoints DataNum, m,File_Name
	string mat,matt,matg
	n=DataNum


	Do
		Filename = stringfromlist(n-1, sortlist(datalist,";",16))//For arrange data
		//Filename=IndexedFile($PathName,n-1,".dat")
		//print FileName
		File_Name[n]=FileName
		//LoadWave/F={5,14,0}/D/K=1/L={0,71,0,0,0}/O/A=load/P=$PATHName Filename
                     LoadWave/G/D/A=load/K=1/L={0,0,0,x,1}/o/P=$PATHName Filename
                     LoadWave/G/D/A=load/K=1/L={0,0,0,y,1}/o/P=$PATHName Filename
                     LoadWave/G/D/A=load/K=1/L={0,0,0,gate,1}/o/P=$PATHName Filename

		mat="sts"+num2str(n)
		matt="data"+num2str(n)
		matg="gate_"+num2str(n)
		Interpolate2/T=2/N=(dimsize(load0,0))/E=2/Y=$mat load0,load1
	       //Setscale/P x, dimoffset(load0,0),dimdelta(load0,0),"",load3
		//duplicate/o sts $mat
		duplicate/o $mat $matt
		duplicate/o	load2 $matg
        KillWaves  load0,load1,load2
		n+=1
	While(n<=Loadn)
	setDataFolder $savedDataFolder
End

Function linkstsmapgate(name,num,startnum)
	string name
	variable num
	variable startnum

	variable i,j
	string mat,mat0
	mat0=name+num2str(startnum)
	wave m=$mat0
	make/o/n=(dimsize(m,0),num) gatemat
	i=0
	do
		j=0
		do
			mat=name+num2str(i+startnum)
			wave n=$mat
			gatemat[j][i]=n[j]
			// Gate traces are input waves. Keep them available for every sample.
			j+=1
		while(j<dimsize(m,0))
		i+=1
	while(i<num)
	setscale/P x, dimoffset(m,0),dimdelta(m,0),"",gatemat
end

Function linkstsmapgl(name,num,startnum)
	string name
	variable num
	variable startnum

	variable i,j
	string mat,mat0
	mat0=name+num2str(1)
	wave m=$mat0
	make/o/n=(dimsize(m,0),num) mapsts
	i=0
	do
		j=0
		do
			mat=name+num2str(i+startnum)
			wave n=$mat
			mapsts[j][i]=n[j]
			j+=1
		while(j<dimsize(m,0))
		i+=1
	while(i<num)
	setscale/P x, dimoffset(m,0),dimdelta(m,0),""mapsts
end

//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
// Extract Topo after KP loads .sxm/.nsp.
// The data even number are bwd, and odd number are fwd
//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_autotopo(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_autotopo","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "ExtacttopoafterKM()"
end

Proc ExtacttopoafterKM()
	RQL_Event("proc","ExtacttopoafterKM","",1) // RQL29
	string foldern
	string fwd,bwd,fwddata,bwddata
	variable i,j,numc1,numc2

	if (itemsInList(DataFolderList("*",";", root:)) <= 1)
		getFileFolderInfo/Q
		if (!V_Flag)
			KP_LoadNanonisData(S_path)
		endif
	endif

	numc1 = itemsInList(wavelist("data*",";","",root:))
	if (numc1 == 0)
	else
		i=0
		do
			fwd=stringfromlist(0,wavelist("data*",";","",root:))
			killwaves $fwd
	//		msg=GetErrMessage(GetRTError(0),3);
	//		err=GetRTError(1)
			i+=1
		while (i<numc1)
	endif

	i=1
	do
		foldern = StringFromList(i, DataFolderList("*",";", root:))
		fwd = "root:"+foldern+":"+foldern+"_Z"
		bwd = "root:"+foldern+":"+foldern+"_Z_bwd"

		numc1 = itemsInList(wavelist("data*",";","",root:))+1
		numc2 = itemsInList(wavelist("data*",";","",root:))+2
		fwddata = "root:data"+num2str(numc1)
		bwddata = "root:data"+num2str(numc2)

		duplicate/o $fwd $fwddata
		duplicate/o $bwd $bwddata
		i+=1
	while(i< itemsInList(DataFolderList("*",";", root:)))


	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
		//	Print "Error in Demo: " + msg
		//	Print "Continuing execution"
		endif
end
