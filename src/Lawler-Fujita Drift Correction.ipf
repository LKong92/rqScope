#pragma TextEncoding = "UTF-8"
#pragma rtGlobals=3				// Use modern global access method and strict wave access
#pragma DefaultTab={3,20,4}		// Set default tab width in Igor Pro 9 and later
//************************************************************************************************************//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//*                                    Lawler-Fujita drift correction                                        *//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//*//////////////////////////////////////////////////////////////////////////////////////////////////////////*//
//************************************************************************************************************//
//** How to use?
//** (1) Display the Raw image "di(DATA_INPUT)"
//** (2) Click PrepFFT to call "ffc()", make a demonstrating FFT image
//** (3) Pick up the coordiante of Q_A and Q_b
//**     *Put cursor A & B, at left-bottom and right-top corner around the FFT peak in the 1st quandrant, click
//**     *GetA to call "gpac()", the procedure will save the cooridnate of Q_A by 2D Gaussian Fit. Repeat this
//**     *operation around Q_B, click GetB.
//** (4) Click LF button, to run the main procedure. The real space FFT is needed.
//************************************************************************************************************//

Function ButtonProc_LF(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_LF","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "LawlerFujita()"
End

Proc LawlerFujita(avedia,condA,condB,factor,sel)
//	variable avedia = dimsize($namefftraw,0)*dimdelta($namefftraw,0)/2
	variable avedia = dimsize($namefftraw,0)*abs(dimdelta($namefftraw,0))/2
	variable factor = 2
	variable condA = 1 //
	variable condB = 1 //
	variable sel = 2
	prompt avedia,"Gaussian W (real-space FWHM = W/pi)"
	prompt factor,"factor of the output, how many times the dimsize of original matrix"
	prompt condA, "the threshold for determine a jump for vector A, in portion of pi "
	Prompt condB, "the threshold for determine a jump for vector B, in portion of pi "
	prompt sel,"Which Q?",popup,"Global;Just Fitted"
	RQL_Event("args","LawlerFujita","avedia="+RQL_N(avedia) + ", " + "condA="+RQL_N(condA) + ", " + "condB="+RQL_N(condB) + ", " + "factor="+RQL_N(factor) + ", " + "sel="+RQL_N(sel),1) // RQL29

	String name = namefftraw  //	name,"Data name to manipulate"

	string fftdata = name+"_FFT_Modula_INTER"
	if (cmpstr(grabwinnonew(fftdata),"") == 0)
	else
		Dowindow/K $grabwinnonew(fftdata)
	endif
	if (cmpstr(grabwinnonew(name),"") == 0)
	else
		Dowindow/K $grabwinnonew(name)
	endif

	variable/G sel_t2dlkQglobal = sel

	//** Get Q1 & Q2
		variable qx1
		variable qy1
		variable qx2
		variable qy2
		variable tpi = 2*pi
		//prompt qx1,"lock-in q1 (x)"
		//prompt qy1,"lock-in q1 (y)"
		//prompt qx2,"lock-in q2 (x)"
		//prompt qy2,"lock-in q2 (y)"
		string cpicka
		string cpickb
		if (sel == 2)
			cpicka = name+"_QA"
			cpickb = name+"_QB"
		endif
		if (sel == 1)
			cpicka = "GlobalQA"
			cpickb = "GlobalQB"
		endif
		qx1 = $cpicka[0]*tpi
		qy1 = $cpicka[1]*tpi
		qx2 = $cpickb[0]*tpi
		qy2 = $cpickb[1]*tpi
		Print "*** QA = (2pi*"+num2str($cpicka[0])+",2pi*"+num2str($cpicka[1])+")"
		Print "*** QB = (2pi*"+num2str($cpickb[0])+",2pi*"+num2str($cpickb[1])+")"
		Print "*** Circle diameter W = "+num2str(avedia)+", Gaussian FWHM = "+num2str(avedia/pi)+" (axis units)"

	//string prefft = name+"_FFT_Modula_INTER"
	//Dowindow/B $grabwinnonew(prefft)

	//** Main Function
		LF(name,qx1,qy1,qx2,qy2,avedia,condA,condB,factor)

	//Dowindow/F $grabwinnonew(prefft)

	//** Draw figure of filtered partial FFT
		//string fftdata = name+"_FFT_Modula_INTER"
		//variable widthq=(2*sqrt(ln(2)))/avedia
		//String wn =grabwin(fftdata)
		//ModifyGraph/W=$grabwin(fftdata) width={Plan,1,bottom,left},height=0
		//SetDrawEnv/W=$grabwin(fftdata) xcoord= bottom,ycoord= left,linefgc= (0,0,0),dash= 0,linethick= 1.00,fillpat= 0,linefgc= (65535,65535,65535)
		//DrawOval/W=$grabwin(fftdata) -2*sqrt(ln(2))*widthq/2,-2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2

	//** Draw Data Input and draw Guassian window
		//di2lf($name)
		//Dowindow/F $grabwin2(name)
		//Label left "Raw Data"
		//variable xrange = abs((dimsize($name, 0))*dimdelta($name, 0))
		//variable xs = dimoffset($name, 0)+xrange -(Xrange*0.02+avedia)
		//variable yrange = abs((dimsize($name, 1))*dimdelta($name, 1))
		//variable ys = yrange*0.02
		//SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),dash= 7,linethick= 3.00,fillpat= 0;
		//DrawOval xs,dimoffset($name,1)+ys,xs+avedia,dimoffset($name,1)+ys+avedia

	//** tile window
		//tilewindows/WINS=WinList("*", ";","WIN:3")/R/w=(4,0,66,100)
		//tilewindows/WINS=WinList("*", ";","WIN:1")/R/A=(4,3)/w=(3,0,50,100)
		print "LawlerFujita("+num2str(avedia)+","+num2str(condA)+","+num2str(condB)+","+num2str(factor)+")"
		//Print ""
	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			Print "Error in Demo: " + msg
			Print "Continuing execution"
		endif
		string inforwaveLF = "inforwaveLF_"+name
//		make/o/N=4 $inforwaveLF
		Make/O/D/N=4 $inforwaveLF
		$inforwaveLF[0] = avedia
		$inforwaveLF[1] = factor
		$inforwaveLF[2] = condA
		$inforwaveLF[3] = condB
    Variable/G qax_LF=$cpicka[0],qay_LF=$cpicka[1]
    Variable/G qbx_LF=$cpickb[0],qby_LF=$cpickb[1]
		Dosubwindisplay(name,avedia)
    SetWindow LFInteractiveMultiWin userdata(rqC4Source)=GetWavesDataFolder($name,2)
    SetWindow LFInteractiveMultiWin userdata(rqC4Mode)=num2istr(sel)
		ConstLF()
end

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////** Main Function
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Function LF(name,qx1,qy1,qx2,qy2,avedia,condA,condB,factor)
	String name    // the data to be manipulated
	variable qx1   // The FFT value of the vector, conversion (1/a), the scaled value directly readed from igor FFT image.
	variable qy1
	variable qx2
	variable qy2
	variable avedia //Gaussian W (real-space FWHM = W/pi)
	variable condA //the threshold for determine a jump for vector A, in portion of pi
	variable condB //the threshold for determine a jump for vector B, in portion of pi
	variable factor
	RQL_Event("call","LF","name="+RQL_S(name) + ", " + "qx1="+RQL_N(qx1) + ", " + "qy1="+RQL_N(qy1) + ", " + "qx2="+RQL_N(qx2) + ", " + "qy2="+RQL_N(qy2) + ", " + "avedia="+RQL_N(avedia) + ", FWHM_real="+RQL_N(avedia/pi) + ", " + "condA="+RQL_N(condA) + ", " + "condB="+RQL_N(condB) + ", " + "factor="+RQL_N(factor),1) // RQL29

//	wave namew =  $name
//	RQL_Input("LF",namew) // RQL29
    Wave input4=$name
    RQL_Input("LF",input4) // RQL29
    Wave namew=rq4Clean(input4)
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

//		normdataFFTw*=(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
		MultiThread normdataFFTw*=(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
		string normdataiff = normdata+"_IFF"
		IFFT/DEST=$normdataiff  normdataFFTw
		wave normdataiffw =$normdataiff
		unpadding(name,normdataiffw)
		string afternorm = normdataiff+"_up"
		wave afternormw = $afternorm

	//** Q_A ********************************************
	string tphase1
	tphase1 = name+"_phi_A"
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
//			nameFFTfilter1cw=nameFFT1cw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			MultiThread nameFFTfilter1cw=nameFFT1cw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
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
//			nameFFTfilter1sw=nameFFT1sw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			MultiThread nameFFTfilter1sw=nameFFT1sw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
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

			//jump2pi(tphase1w)
			//jump2piY(tphase1w)
			//jump2piX(tphase1w)
			//**$$$$$$$$$$$$$$$$$$$$$ di2lf(tphase1w)
			//**$$$$$$$$$$$$$$$$$$$$$ TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "θ\BA"
//			cnfyj(tphase1w,condA*pi,2*pi)
    SetScale d,0,0,"rad",tphase1w
//			cnfyj(tphase1w,condA*pi,2*pi)
			cnfyj2D(tphase1w,condA*pi,2*pi,afterup1cw,afterup1sw,afternormw)


	//** Q_B ********************************************
	string tphase2
	tphase2 = name+"_phi_B"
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
//			nameFFTfilter2cw=nameFFT2cw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			MultiThread nameFFTfilter2cw=nameFFT2cw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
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
//			nameFFTfilter2sw=nameFFT2sw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			MultiThread nameFFTfilter2sw=nameFFT2sw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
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

			//jump2pi(tphase2w)
			//jump2piY(tphase2w)
			//jump2piX(tphase2w)
			//**$$$$$$$$$$$$$$$$$$$$$ di2lf(tphase2w)
			//**$$$$$$$$$$$$$$$$$$$$$ TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "θ\BB"
//			cnfyj(tphase2w,condB*pi,2*pi)
    SetScale d,0,0,"rad",tphase2w
//			cnfyj(tphase2w,condB*pi,2*pi)
			cnfyj2D(tphase2w,condB*pi,2*pi,afterup2cw,afterup2sw,afternormw)

	//****************************************************************************
		String tpc1,tpc2
		tpc1 = tphase1+"_corrected"
		tpc2 = tphase2+"_corrected"
		wave tpc1w = $tpc1
		wave tpc2w = $tpc2

	//** Calculate displacement field ********************************************
		String ux,uy,ox,oy,outputLF
		ux =  name+"_ux"
		uy =  name+"_uy"
		ox =  name+"_ox"
		oy =  name+"_oy"
		outputLF = "LF_"+name

		duplicate/o namew $ux
		duplicate/o namew $uy
		wave uxw = $ux
		wave uyw = $uy
		uxw = (qy2*tpc1w-qy1*tpc2w)/(qx1*qy2-qy1*qx2)
//		uyw = (-qx2*tpc1w+qx1*tpc2w)/(qx1*qy2-qy1*qx2) //these are displacement field
		uyw = (-qx2*tpc1w+qx1*tpc2w)/(qx1*qy2-qy1*qx2) //these are displacement field
    SetScale d,0,0,WaveUnits(namew,0),uxw
    SetScale d,0,0,WaveUnits(namew,1),uyw
    Wave jump4A=$("jc_"+tphase1),jump4B=$("jc_"+tphase2)
    CopyScales/P namew,jump4A,jump4B
    SetScale d,0,0,"rad",jump4A,jump4B

		//**$$$$$$$$$$$$$$$$$$$$$ di2lf(uxw)
		//**$$$$$$$$$$$$$$$$$$$$$ TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "u\S'\M\Bx"

		//**$$$$$$$$$$$$$$$$$$$$$ di2lf(uyw)
		//**$$$$$$$$$$$$$$$$$$$$$ TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "u\S'\M\By"


		duplicate/o namew $ox
		duplicate/o namew $oy
		wave oxw = $ox
		wave oyw = $oy
		Redimension/D oxw,oyw
		oxw[][]= dimoffset(namew,0)+dimdelta(namew,0)*p
		oyw[][]= dimoffset(namew,1)+dimdelta(namew,1)*q

		// u = observed - reference. Assign each measured value to r - u.
		oxw-=uxw
		oyw-=uyw

	//** Scatter Data interpolation ******************

		string zzlf="zz_"+name
		duplicate/o namew $zzlf
		wave zzlfw = $zzlf
		Redimension/N=(dimsize(zzlfw,0)*dimsize(zzlfw,1)) zzlfw

		string xxlf="xx_"+name
		duplicate/o oxw $xxlf
		wave xxlfw = $xxlf
		Redimension/N=(dimsize(xxlfw,0)*dimsize(xxlfw,1)) xxlfw

		string yylf="yy_"+name
		duplicate/o oyw $yylf
		wave yylfw = $yylf
		Redimension/N=(dimsize(yylfw,0)*dimsize(yylfw,1)) yylfw

				//string oneDtopo2 = "oneDtopo2"
				//wave oneDtopo2w = $oneDtopo2
				//p2dtopeak2(name);
				//string zzlf="zz_"+name
				//duplicate/o oneDtopo2w $zzlf;
				//wave zzlfw = $zzlf
				//p2dtopeak2(ox);
				//string xxlf="xx_"+name
				//duplicate/o oneDtopo2w $xxlf;
				//wave xxlfw = $xxlf
				//p2dtopeak2(oy);
				//string yylf="yy_"+name
				//duplicate/o oneDtopo2w $yylf;
				//wave yylfw = $yylf


		//** scatterinterp(xxlfw,yylfw,zzlfw,namew,factor)

		String gridNote = LFGridID(namew)+"\r"
		Note xxlfw,"rqScopeLFGrid=X,"+gridNote
		Note yylfw,"rqScopeLFGrid=Y,"+gridNote
		SetScale d,0,0,WaveUnits(namew,0),xxlfw
		SetScale d,0,0,WaveUnits(namew,1),yylfw
		Make/FREE/D/N=(dimsize(xxlfw,0),3) sampleTripletLF
		sampleTripletLF[][0]=xxlfw[p]
		sampleTripletLF[][1]=yylfw[p]
		sampleTripletLF[][2]=zzlfw[p]
		Wave corrected = LFGridPlane(namew,sampleTripletLF,round(factor*DimSize(namew,0)),round(factor*DimSize(namew,1)))
		Duplicate/O corrected $outputLF

		//** Plot
			wave outputLFw = $outputLF
	RQL_Output("LF",outputLFw) // RQL29
			//func_NaN0(outputLFw)
			//**$$$$$$$$$$$$$$$$$$$$$ di2lf(outputLFw)
			//TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "LF Correction"
			//**$$$$$$$$$$$$$$$$$$$$$ Label left "LF Correction"

			//edit xxlfw yylfw zzlfw
			//cktable(winname(0,2))
			//**$$$$$$$$$$$$$$$$$$$$$ di2lf(nameiff1cw)
			//**$$$$$$$$$$$$$$$$$$$$$ TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "Filtered FFT(real,Q\BA\M)"

		//killwaves
		killwaves zzlfw oxw oyw afterup2sw nameiff2sw nameFFTfilter2sw nameFFT2sw namec2sw afterup2cw nameiff2cw namec2cw nameFFT2cw nameFFTfilter2cw afternormw normdataiffw normdataFFTw normdataw namec1cw nameFFT1cw nameFFTfilter1cw afterup1cw namec1sw nameFFT1sw nameFFTfilter1sw nameiff1sw afterup1sw
end
///////////////////////////////////////////////////////////////////////////////////////////////

//////////////////////////////////////////////////////////////////////////////////////////
Function unpadding(name,winput)
	string name // name of the original image which contain the original dimsize before padding
	wave winput // the padded wave
	wave namew =$name
	string source = nameofwave(winput)
	string nn = source+"_up"
	make/o/N=(dimsize(namew,0),dimsize(namew,1)) $nn
	wave nnw = $nn

//	variable i,j
//	i=0
//	do
//		j=0
//		do
//			nnw[i][j] = winput[i][j]
//			j+=1
//		while (j<dimsize(namew,1))
//		i+=1
//	while (i<dimsize(namew,0))
	MultiThread nnw[][]=winput[p][q]
//	setscale/p x, dimoffset(namew,0),dimdelta(namew,0),"",nnw
//	setscale/p y, dimoffset(namew,1),dimdelta(namew,1),"",nnw
	setscale/p x, dimoffset(namew,0),dimdelta(namew,0),WaveUnits(namew,0),nnw
	setscale/p y, dimoffset(namew,1),dimdelta(namew,1),WaveUnits(namew,1),nnw
end
//////////////////////////////////////////////////////////////////////////////


//*****************************************************************************
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
//************************ Jump Remover Version 3 *****************************
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
//*****************************************************************************

///////////////////////////////////////////////////////////////////////////////
//****************************  Main Function  ********************************
///////////////////////////////////////////////////////////////////////////////
Function ButtonProc_cnfyjc(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_cnfyjc","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "cnfyjc()"
end

Proc cnfyjc(namew,add,cond)
	String namew = tpw()
	variable add = 2*pi
	variable cond = add/2
	Prompt namew,"Name of the wave to be manipulated"
	Prompt cond, "Threshold for dinstinguish a jump" // normally it is equal to add/2
	Prompt add, "the theoretical phase difference at the jump"
	RQL_Event("args","cnfyjc","namew="+RQL_S(namew) + ", " + "add="+RQL_N(add) + ", " + "cond="+RQL_N(cond),1) // RQL29
	cnfyj($namew,cond,add)
end

Function cnfyj(namew,cond,add)
	wave namew
	variable cond // pi, the jump height threshold to define a jump, usually it can be set as add/2
	variable add // 2pi, the theoretical phase difference at the jump

 //Make a matrix which contains the MDC jumps, but among the MDCs, the phase
 //     relationship is incorrect
	variable i,j
	i=0
	do
		findysjump(namew,cond,add,i)
		i+=1
	while (i< dimsize(namew,1))
	linkstsmapjr("jpy0_"+nameofwave(namew),namew)
	string jcm = "jc_"+nameofwave(namew)
	wave jcmw = $jcm // the 2D MDC jump matrix

 //Calculate the phase jump of the first EDC, use the value to scales MDCs
	findxsjump(namew,cond,add)
	string jx0 = "jpx0_"+nameofwave(namew)
	wave jx0w = $jx0 //the phase jump in the first EDC

 //Correct the phase difference between MDCs
	j=0
	do
		jcmw[,][j] += jx0w[j]
		j+=1
	while (j<dimsize(namew,1))

 // Remove the artifact that pi-pi = 10^-7
	minorbugremove(jcmw)

 //	Correct Namerw
	string namewr = nameofwave(namew)+"_Corrected"
	duplicate/o namew $namewr
	wave namewrw = $namewr
	namewrw+=jcmw
	//**$$$$$$$$$$$$$$$$$ dilf(namewrw)
	//**$$$$$$$$$$$$$$$$$ Label Left "Corrected θ\B"+nameofwave(namew)[9]
	//print "cnfyj("+nameofwave(namew)+","+num2str(cond/(pi))+"*pi,"+num2str(add)+")"

	string xs = "xs_"+nameofwave(namew)
	//wave xsw
	string ys = "ys_"+nameofwave(namew)
	//wave ysw =
	//string jc = "jc_"+nameofwave(namew)
	//wave jcw
	string jpxs = "jpxs_"+nameofwave(namew)
	//wave jpxsw
	string jpys = "jpys_"+nameofwave(namew)
	//wave jpysw
	string jpx0 = "jpx0_"+nameofwave(namew)
	killwaves $xs $ys $jpxs $jpys $jpx0
end
///////////////////////////////////////////////////////////////////////////////
//*****************************      MDCs      ********************************
///////////////////////////////////////////////////////////////////////////////
///Get phases of the Row [i], the intra-MDC phase relationship are correct, but
///inter-MDC phase is not correct, it will be corrected by EDC procedure later.
Function findysjump(namew,cond,add,i)
	wave namew
	variable cond // pi, the jump height threshold to define a jump, usually it can be set as add/2
	variable add // 2pi, the theoretical phase difference at the jump
	variable i

	string xs,jpxs
	xs = "ys_"+nameofwave(namew)
	jpxs = "jpys_"+nameofwave(namew)
	make/o/N=(dimsize(namew,0)) $xs
	make/o/N=(dimsize(namew,0)) $jpxs

 //Get the p position of where the jump happpens, Jump position wave **jpxsw**
	wave xsw = $xs
	wave jpxsw = $jpxs
	xsw[] = namew[p][i]  // the MDC[i]
	//display xsw
	jpxsw = nan
	jpxsw[0] = 0 // This is Jump position wave, the wave only have the P value where the jump appears
	variable j,dif
	variable tend
	Variable pfNext35=1
	j=0
	do
		dif = xsw[j+1]-xsw[j]
		if (dif > cond)
//			jpxsw[checkfirstNonnan(jpxsw)]= j+1
			jpxsw[pfNext35]= j+1
			pfNext35+=1
		endif
		if (dif < -cond)
//			jpxsw[checkfirstNonnan(jpxsw)]= -(j+1) // the sign indicates the jump is upstair or downstair, the absolute value indicate the position in P.
			jpxsw[pfNext35]= -(j+1) // the sign indicates the jump is upstair or downstair, the absolute value indicate the position in P.
			pfNext35+=1
		endif
		j+=1
	while (j < dimsize(namew,0)-1)
//	redimension/N=(checkfirstNonnan(jpxsw)) jpxsw //delete redundant data points which is nan
	redimension/N=(pfNext35) jpxsw //delete redundant data points which is nan

 //Check if the last point of the EDC is a phase jumpping point
	if (abs(jpxsw[dimsize(jpxsw,0)-1]) == dimsize(namew,0)-1)
		tend = 1 //if so, let tend = 1
	else
		tend = 0 //if not, let tend = 0, and add a point at the end of jpxsw, and let it equal to the last P of the EDC
		InsertPoints dimsize(jpxsw,0),1, jpxsw
		jpxsw[dimsize(jpxsw,0)-1] = dimsize(namew,0)-1
	endif

 //Make phase compensation wave	**jpx0w**
	string jpx0 = "jpy0_"+nameofwave(namew)+num2str(i)
	make/o/N=(dimsize(namew,0)) $jpx0
	wave jpx0w = $jpx0 //This is the compensation wave
	jpx0w = nan

	variable ic,ref

	//The jump location wave **jpxsw** divide compensation wave **jpx0w** to be several different sector, in each sector the compensation wave have same value

	//First Sector,
		ic = 0 //This is the first sector
		//To test if the value of first sector should have finite compensation
		//***********************
		if (namew[0][0] < -0.5)// may need to tune this parameter
		//***********************
			jpx0w[abs(jpxsw[ic]),abs(jpxsw[ic+1])-1] = add //If the condition hold, add initial compensation to the first sector.
			ref = jpx0w[abs(jpxsw[ic+1])-1] //ref is used for the next sector, value will be added or substracted by "add" from the ref, depends on downstair or upstair respectively.
		else
			jpx0w[abs(jpxsw[ic]),abs(jpxsw[ic+1])-1] = 0 //If not hold, initial compensation is zero.
			ref = jpx0w[abs(jpxsw[ic+1])-1]
		endif

	//Following Sector,
		ic = 1
		do
			//***************************************************** The last sector
			if (ic+1 > dimsize(jpxsw,0)-1)
				if (tend == 0) //The last point is not a jumpping position
					jpx0w[dimsize(namew,0)-1] = jpx0w[dimsize(namew,0)-2]
				endif
				if (tend == 1) //The last point is a jumpping position
					jpx0w[dimsize(namew,0)-1] = ref-sign(jpxsw[ic])*add
				endif
			//***************************************************** Other intermedia sectors
			else
				jpx0w[abs(jpxsw[ic]),abs(jpxsw[ic+1])-1] = ref-sign(jpxsw[ic])*add
				ref = jpx0w[abs(jpxsw[ic+1])-1]
			endif
			ic+=1
		while (ic < dimsize(jpxsw,0))
	//edit jpx0w
end
///////////////////////////////////////////////////////////////////////////////
//*****************************   link 2D Map   *******************************
///////////////////////////////////////////////////////////////////////////////
Function linkstsmapjr(name,wn)
	string name
	wave wn

	variable i
	string mat,jc
	//mat0=name+num2str(1)
	jc="jc_"+nameofwave(wn)
	//wave m=$mat0
	make/o/n=(dimsize(wn,0),dimsize(wn,1)) $jc
	wave jcw = $jc
	i=0
	do
		mat=name+num2str(i)
		wave n=$mat

		jcw[][i]= n[p]
		killwaves n
		i+=1
	while(i<dimsize(wn,1))
	setscale/P x, dimoffset(wn,0),dimdelta(wn,0),"",jcw
	setscale/P y, dimoffset(wn,1),dimdelta(wn,1),"",jcw
	//**$$$$$$$$$$$$$$$$$ dilf(jcw)
	//**$$$$$$$$$$$$$$$$$ Label Left "Compensation θ\B"+nameofwave(wn)[9]

end
Function minorbugremove(namew)
	wave namew
//	variable i,j
//	i=0
//		do
//		j=0
//		do
//			if (abs(namew[i][j]) < 10^-5)
//				namew[i][j] =0
//			endif
//			j+=1
//		while (j< dimsize(namew,1))
//		i+=1
//	while (i< dimsize(namew,0))
	MultiThread namew=abs(namew)<1e-5 ? 0 : namew
end

///////////////////////////////////////////////////////////////////////////////
//*****************************    First EDC    *******************************
///////////////////////////////////////////////////////////////////////////////
///check the phase of the first coloum, they are the start phase of each row
Function findxsjump (namew,cond,add)
	wave namew
	variable cond // pi, the jump height threshold to define a jump
	variable add // 2pi, the theoretical phase difference at the jump

	string xs,jpxs
	xs = "xs_"+nameofwave(namew)
	jpxs = "jpxs_"+nameofwave(namew)
	make/o/N=(dimsize(namew,1)) $xs
	make/o/N=(dimsize(namew,1)) $jpxs

 //Get the p position of where the jump happpens, Jump position wave **jpxsw**
	wave xsw = $xs
	wave jpxsw = $jpxs
	xsw[] = namew[0][p] // the EDC[0]
	//display xsw
	jpxsw = nan
	jpxsw[0] = 0 // This is Jump position wave, the wave only have the P value where the jump appears
	variable j,dif,tend
	j=0
	do
		dif = xsw[j+1]-xsw[j]
		if (dif > cond)
			jpxsw[checkfirstNonnan(jpxsw)]= j+1
		endif
		if (dif < -cond)
			jpxsw[checkfirstNonnan(jpxsw)]= -(j+1) // the sign indicates the jump is upstair or downstair, the absolute value indicate the position in P.
		endif
		j+=1
	while (j < dimsize(namew,1)-1)
	redimension/N=(checkfirstNonnan(jpxsw)) jpxsw  //delete redundant data points which is nan

 //Check if the last point of the EDC is a phase jumpping point
	if (abs(jpxsw[dimsize(jpxsw,0)-1]) == dimsize(namew,0)-1)
		tend = 1 //if so, let tend = 1
	else
		tend = 0 //if not, let tend = 0, and add a point at the end of jpxsw, and let it equal to the last P of the EDC
		InsertPoints dimsize(jpxsw,0),1, jpxsw
		jpxsw[dimsize(jpxsw,0)-1] = dimsize(namew,1)-1
	endif

 //Make phase compensation wave
	string jpx0 = "jpx0_"+nameofwave(namew)
	make/o/N=(dimsize(namew,1)) $jpx0
	wave jpx0w = $jpx0 //This is the compensation wave
	jpx0w = nan

	variable ic,ref

	//The jump location wave **jpxsw** divide compensation wave **jpx0w** to be several different sector, in each sector the compensation wave have same value


	//First Sector,
	    ic = 0  //This is the first sector
	    //To test if the value of first sector should have finite compensation
		//***********************
		if (namew[0][0] < -0.5)// may need to tune this parameter
		//***********************
			jpx0w[abs(jpxsw[ic]),abs(jpxsw[ic+1])-1] = add //If the condition hold, add initial compensation to the first sector.
			ref = jpx0w[abs(jpxsw[ic+1])-1] //ref is used for the next sector, value will be added or substracted by "add" from the ref, depends on downstair or upstair respectively.
		else
			jpx0w[abs(jpxsw[ic]),abs(jpxsw[ic+1])-1] = 0 //If not hold, initial compensation is zero.
			ref = jpx0w[abs(jpxsw[ic+1])-1]
		endif

	//Following Sector,
		ic = 1
		do
			//***************************************************** The last sector
			if (ic+1 > dimsize(jpxsw,0)-1)
				if (tend == 0) //The last point is not a jumpping position
					jpx0w[dimsize(namew,1)-1] = jpx0w[dimsize(namew,1)-2]
				endif
				if (tend == 1) //The last point is a jumpping position
					jpx0w[dimsize(namew,1)-1] = ref-sign(jpxsw[ic])*add
				endif
			//***************************************************** Other intermedia sectors
			else
				jpx0w[abs(jpxsw[ic]),abs(jpxsw[ic+1])-1] = ref-sign(jpxsw[ic])*add
				ref = jpx0w[abs(jpxsw[ic+1])-1]
			endif
		ic+=1
	while (ic < dimsize(jpxsw,0))

	//edit jpx0w
end
//#############################################################################
//************************ End Jump Remover Version 3 *************************
//#############################################################################





//*****************************************************************************
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
//************************ Jump Remover Version 2 *****************************
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
//*****************************************************************************

///////////////////////////////////////////////////////////////////////////////
//****************************  Main Function  ********************************
///////////////////////////////////////////////////////////////////////////////
Function jprm(namew,cond,jump)
	wave namew
	variable cond //=pi
	variable jump //=2*pi

	// Make initial wave
	variable k
	k=0
	string jumppoint,addvalue,addvaluem1
	do
		jumppoint="jp_"+nameofwave(namew)+num2str(k)
		addvalue="av_"+nameofwave(namew)+num2str(k)

		make/o/N=(dimsize(namew,0)) $jumppoint
		make/o/N=(dimsize(namew,0)) $addvalue

		wave jumppointw=$jumppoint
		wave addvaluew=$addvalue
		jumppointw = nan
		addvaluew = nan
		k+=1
	while (k<dimsize(namew,1))

	variable iv
	if (namew[0][0] < 0 )
		iv = 1
	else
		iv = 0
	endif

	print iv

	variable i,j,p_add
	j=0
	do
		jumppoint="jp_"+nameofwave(namew)+num2str(j)
		addvalue="av_"+nameofwave(namew)+num2str(j)
		addvaluem1="av_"+nameofwave(namew)+num2str(j-1)
		wave jumppointw=$jumppoint
		wave addvaluew=$addvalue

		jumppointw[0] = 0
		if (j == 0)
	 		addvaluew[0] = iv*jump
	 	endif

	 	if (j > 0)
	 		wave addvaluem1w=$addvaluem1
	 	 	addvaluew[0] = addvaluem1w[0]
	 		if (namew[0][j]-namew[0][j-1] > cond)
	 	 		addvaluew[0] = addvaluem1w[0]-jump
	 	 	endif
	 	 	if (namew[0][j]-namew[0][j-1] < -cond)
	 	 		addvaluew[0] = addvaluem1w[0]+jump
	 	 	endif
	 	endif

	 	i=1
	 	do
	 		if (namew[i][j] - namew[i-1][j] > cond )
	 			jumppointw[checkfirstNonnan(jumppointw)]=i
	 			p_add = checkfirstNonnan(addvaluew)-1
	 			addvaluew[checkfirstNonnan(addvaluew)]=addvaluew[p_add]-jump
	 			if (abs(addvaluew[checkfirstNonnan(addvaluew)-1]) < 10^-5)
	 				addvaluew[checkfirstNonnan(addvaluew)-1] = 0
	 			endif

	 		endif

	 		if (namew[i][j] - namew[i-1][j] < -cond )
	 			jumppointw[checkfirstNonnan(jumppointw)]=i
	 			p_add = checkfirstNonnan(addvaluew)-1
	 			addvaluew[checkfirstNonnan(addvaluew)]=addvaluew[p_add]+jump
	 			if (abs(addvaluew[checkfirstNonnan(addvaluew)-1]) < 10^-5)
	 				addvaluew[checkfirstNonnan(addvaluew)-1] = 0
	 			endif
	 		endif

			i+=1
		while(i < dimsize(namew,0))
		jumppointw[checkfirstNonnan(jumppointw)]=dimsize(namew,0)-1
		redimension/N=(checkfirstNonnan(jumppointw)) jumppointw
		redimension/N=(checkfirstNonnan(addvaluew)) addvaluew

		j+=1
	while(j < dimsize(namew,1))

	reorgjump(namew,cond,jump,"jp_"+nameofwave(namew),"av_"+nameofwave(namew))
end
Function reorgjump(namew,cond,jump,jumppoin,addvalu)
	wave namew
	variable cond //=pi
	variable jump //=2*pi
	string jumppoin
	string addvalu

	string jumppoint,addvalue
	variable j,ic,i
	j=0
	do
		jumppoint = jumppoin + num2str(j)
		addvalue = addvalu + num2str(j)
		wave jumppointw=$jumppoint
		wave addvaluew=$addvalue

		if(dimsize(jumppointw,0) > 2 )
			ic = 1
			do
				i = jumppointw[ic-1]
				do
					namew[i][j]+=addvaluew[ic-1]

					i+=1
				while (i< jumppointw[ic])
				ic+=1
			while(ic < dimsize(jumppointw,0))
		endif

		if(dimsize(jumppointw,0) == 2 )
			ic = 1
			do
				i = jumppointw[ic-1]
				do
					namew[i][j]+=addvaluew[ic-1]

					i+=1
				while (i< jumppointw[ic])
				ic+=1
			while(ic < dimsize(jumppointw,0))

			namew[jumppointw[1]][j]+=addvaluew[0]
		endif

		j+=1
	while(j<dimsize(namew,1))
end
//#############################################################################
//************************ End Jump Remover Version 2 *************************
//#############################################################################

///////////////////////////////////////////////////////////////////////////////////////////////
//Function scatterinterp(xxlfw,yylfw,zzlfw,namew,factor)
//	wave xxlfw
//	wave yylfw
//	wave zzlfw
//	wave namew
//	variable factor
//	String outputLF = nameofWave(namew)+"_LF"
//	Make/O/N=(dimsize(xxlfw,0),3) sampleTripletLF
//	sampleTripletLF[][0]=xxlfw[p]
//	sampleTripletLF[][1]=yylfw[p]
//	sampleTripletLF[][2]=zzlfw[p]
//	ImageInterpolate/RESL={(factor*dimsize(namew,0)),(factor*dimsize(namew,1))}/DEST=$outputLF voronoi sampleTripletLF
//end
///////////////////////////////////////////////////////////////////////////////////////////////

///////////////////////////////////////////////////////////////////////////////////////////////
//Function p2dtopeak2(name)
//	string name
//	wave n=$name
//	variable xxx
//	xxx=dimsize(n,0)*dimsize(n,1)
//	make/o/N=(xxx) oneDtopo2
//	variable i,j,k
//	variable a,b
//	i=0
//	k=0
//	do
//		j=0
//		do
//			oneDtopo2[k]=n[i][j]
//			j+=1
//			k+=1
//		while(j<dimsize(n,1))
//		i+=1
//	while(i<dimsize(n,0))
//end
//////////////////////////////////////////////////////////////////////////////

//*****************************************************************************
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
//************************ Jump Remover Version 1 *****************************
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
//*****************************************************************************

///////////////////////////////////////////////////////////////////////////////
//****************************  Main Function  ********************************
///////////////////////////////////////////////////////////////////////////////
Function jump2pi(namew)
	wave namew
	variable i,j
	i=0
	do
		j=0
		do
		if(namew[i][j] < 0)
			namew[i][j]+=2*pi
		endif

		if(namew[i][j] > 5.81)
			namew[i][j]-=2*pi
		endif


			j+=1
		while(j<dimsize(namew,1))
		i+=1
	while(i< dimsize(namew,0))
end
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////

Function jump2piY(namew)
	wave namew
	variable i,j
	i=1
	do
		j=1
		do
			if(namew[i][j] - namew[i][j-1] < pi) //|| namew[i][j] - namew[i-1][j] < pi)
				namew[i][j]+=2*pi
			endif


			if(namew[i][j] - namew[i][j-1] > pi) //|| namew[i][j] - namew[i-1][j] > pi)
				namew[i][j]-=2*pi
			endif

			j+=1
		while(j<dimsize(namew,1))
		i+=1
	while(i< dimsize(namew,0))

	j=1
	do
		if(namew[0][j]-namew[0][j-1] < pi) //|| namew[0][j]-namew[1][j] < pi)
			namew[0][j]+=2*pi
		endif

		if(namew[0][j]-namew[0][j-1] > pi) //|| namew[0][j]-namew[1][j] > pi)
			namew[0][j]-=2*pi
		endif
	j+=1
	while(j<dimsize(namew,1))


	i=1
	do
		if(namew[i][0]-namew[i-1][0] < pi) //|| namew[i][0]-namew[i][1] < pi)
			namew[i][0]+=2*pi
		endif

		if(namew[i][0]-namew[i-1][0] > pi) //|| namew[i][0]-namew[i][1] > pi)
			namew[i][0]-=2*pi
		endif
	i+=1
	while(j<dimsize(namew,0))

end

//////////////////////////////////////////////////////////////////////////////
Function jump2piX(namew)
	wave namew
	variable i,j
	i=1
	do
		j=1
		do
			if( namew[i][j] - namew[i-1][j] < pi)
				namew[i][j]+=2*pi
			endif


			if(namew[i][j] - namew[i-1][j] > pi)
				namew[i][j]-=2*pi
			endif

			j+=1
		while(j<dimsize(namew,1))
		i+=1
	while(i< dimsize(namew,0))

	j=1
	do
		if( namew[0][j]-namew[1][j] < pi)
			namew[0][j]+=2*pi
		endif

		if( namew[0][j]-namew[1][j] > pi)
			namew[0][j]-=2*pi
		endif
	j+=1
	while(j<dimsize(namew,1))


	i=1
	do
		if(namew[i][0]-namew[i-1][0] < pi) //|| namew[i][0]-namew[i][1] < pi)
			namew[i][0]+=2*pi
		endif

		if(namew[i][0]-namew[i-1][0] > pi) //|| namew[i][0]-namew[i][1] > pi)
			namew[i][0]-=2*pi
		endif
	i+=1
	while(j<dimsize(namew,0))

end


//#############################################################################
//************************ End Jump Remover Version 1 *************************
//#############################################################################
Function fflf(name)
	wave name
	func_NaN0(name)
	String FFTout
	FFTout = nameofWave(name) + "_FFT"
	FFT/out=1/WINF=Hanning/DEST=$FFTout cvtcmplx(name)
	Complextorealf1($FFTout,1)
	String FFToutm = FFTout+"_Modula"
	//di($FFToutm)
	twoDinterpolatexyflf(FFToutm,10*dimsize($FFTout,0),10*dimsize($FFTout,1))
end
Function twoDinterpolatexyflf(name,xpoint,ypoint)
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
	dilf($name2)
	color3slf($name2)
end

Function color3slf(name)
	wave name
	wavestats/Q name
	String namehist = nameofwave(name)+"_hist"
	Make/N=2000/O $namehist
	wave namehistw = $namehist
	Histogram/B={V_min,(V_max-V_min)/2000,2000} name,namehistw
	wavestats/Q namehistw


	K2 = V_maxloc;
	CurveFit/H="0010"/Q gauss namehistw /D
	string W_coef = "W_coef"
	wave W_coefw = $W_coef
	variable sigma = sqrt(2)*W_coefw[3]

	wavestats/Q name
	variable lc,lh
	if (W_coefw[2]-50*sigma >V_min)
		lc = W_coefw[2]-50*sigma
	else
		lc =V_min
	endif
	if (W_coefw[2]+50*sigma < V_max)
		lh = W_coefw[2]+50*sigma
	else
		lh =V_max
	endif

	ModifyImage $nameofwave(name) ctab= {lc,lh,VioletOrangeYellow,0}
	//PRINT num2str(W_coefw[2]-1.5*sigma)+" "+ num2str(W_coefw[2]+1.5*sigma)
	//print num2str(W_coefw[2])
	//display namehistw
end

/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
//   An interactive GUI to tune the Avedia for LF correction
//** you need to run LF normally before use this part
/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_ConstLF(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_ConstLF","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "ConstLF()"
End
// Each C4 result window owns the source it was opened on.
Function/S rqC4PanelName(host,enterFolder)
    String host
    Variable enterFolder
    String path4=GetUserData(host,"","rqC4Source")
    Wave/Z input4=$path4
    if (!WaveExists(input4))
        Abort "Reopen the C4 analysis on the source image."
    endif
    String folder4=GetWavesDataFolder(input4,1)
    if (enterFolder)
        SetDataFolder $folder4
    elseif (cmpstr(folder4,GetDataFolder(1)))
        Abort "Return to the source image folder before calling this C4 procedure."
    endif
    return NameOfWave(input4)
End
Proc ConstLF()
	RQL_Event("proc","ConstLF","",1) // RQL29
	string inforwaveLF = "inforwaveLF_"+namefftraw
	variable/G avedia_LF = $inforwaveLF[0]
	variable/G condA_LF	= $inforwaveLF[2]
    Variable/G condB_LF=condA_LF
    if (numpnts($inforwaveLF)>=4)
        condB_LF=$inforwaveLF[3]
    endif
	variable/G factor_LF = $inforwaveLF[1]
	string dowin = namefftraw
	string nn = "LFInteractiveMultiWin"
	//Dowindow/F $grabwin(dowin)
//	SetVariable setvar0 win = $nn, title="W",help={"W is the circle diameter. The real-space Gaussian FWHM is W/pi in axis units."},size={110,20},value=avedia_LF,proc=SetVarProc_ConstLF
//	SetVariable setvar1 win = $nn, title="Cond",size={80,20},value=condA_LF,proc=SetVarProc_ConstLF,limits={1,inf,0.1}
//	SetVariable setvar2 win = $nn, title="factor",size={80,20},value=factor_LF,proc=SetVarProc_ConstLF,limits={1,inf,1}

//	Button turnoffls3d title="BACK",size={45,18},valueColor=(0,0,0),fColor=(1,65535,33232),proc=ButtonProc_lsturnoff3d,pos={1000,1}
//	Button setvar3 title="Strain Analysis",proc=ButtonProc_Strainanalysisc,size={120,18},pos={878,1}

	//SetVariable setvar0 limits={0,dimsize($namefftraw,0)*dimdelta($namefftraw,0),dimsize($namefftraw,0)*dimdelta($namefftraw,0)/100}

//	variable increment1 =(dimsize($namefftraw,0))*dimdelta($namefftraw,0)/20
//	variable increment
//	if (increment1 < 1 && increment1 > 0.1)
//		increment=increment1+(round(increment1*10)-increment1*10)/10
//	endif
//	if(increment1<= 0.1)
//		increment = 0.1
//	endif
//	if (increment1 >=1)
//		increment = round(increment1)
//	endif
//	SetVariable setvar0 win = $nn, limits={0.01,inf,increment}
    Variable cw4=str2num(GetUserData(nn,"","rqC4Cell")),inc4=rq4Step($dowin)
//    SetVariable setvar0,win=$nn,pos={10,6},size={103,19},title="W",fsize=11,value=avedia_LF,proc=SetVarProc_ConstLF,limits={inc4/1000,inf,inc4}
    SetVariable setvar0,win=$nn,pos={14,9},size={103,19},title="W",fsize=11,value=avedia_LF,proc=SetVarProc_ConstLF,limits={inc4/1000,inf,inc4},help={"Gaussian diameter W. FWHM = W / pi. LF requires 1 / sigma << Q Bragg."}
//    SetVariable setvar1,win=$nn,pos={311,6},size={102,19},title="Cond A",fsize=11,value=condA_LF,proc=SetVarProc_ConstLF,limits={0.01,2,0.1}
    SetVariable setvar1,win=$nn,pos={2*cw4-346,9},size={102,19},title="Cond A",fsize=11,value=condA_LF,proc=SetVarProc_ConstLF,limits={0.01,2,0.1},help={"Phase jump threshold in units of pi."}
//    SetVariable setcondB,win=$nn,pos={425,6},size={102,19},title="Cond B",fsize=11,value=condB_LF,proc=SetVarProc_ConstLF,limits={0.01,2,0.1}
    SetVariable setcondB,win=$nn,pos={2*cw4-232,9},size={102,19},title="Cond B",fsize=11,value=condB_LF,proc=SetVarProc_ConstLF,limits={0.01,2,0.1},help={"Phase jump threshold in units of pi."}
//    SetVariable setvar2,win=$nn,pos={539,6},size={96,19},title="2D factor",fsize=11,value=factor_LF,proc=SetVarProc_ConstLF,limits={1,inf,1}
    SetVariable setvar2,win=$nn,pos={2*cw4-118,9},size={96,19},title="2D factor",fsize=11,value=factor_LF,proc=SetVarProc_ConstLF,limits={1,inf,1}
//    Button setvar3,win=$nn,title="Strain Analysis",proc=ButtonProc_Strainanalysisc,size={117,20},pos={cw4*4-208,5},fsize=11,fColor=(65535,59881,43690)
    Button setvar3,win=$nn,title="Strain Analysis",proc=ButtonProc_Strainanalysisc,size={117,20},pos={2*cw4-208,38},fsize=11,fColor=(65535,59881,43690)
//    Button turnoffls3d,win=$nn,title="BACK",size={61,20},fsize=11,fColor=(1,65535,33232),pos={cw4*4-76,5},proc=rq4Back
    Button turnoffls3d,win=$nn,title="BACK",size={61,20},fsize=11,fColor=(1,65535,33232),pos={2*cw4-76,38},proc=rq4Back
end
Function SetVarProc_ConstLF(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
    DFREF oldDF4=GetDataFolderDFR()
    String srcName4=rqC4PanelName("LFInteractiveMultiWin",1)
    try
	RQL_Event("control","SetVarProc_ConstLF","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	execute "LawlerFujita2()"
        AbortOnRTE
    catch
        Variable err4=GetRTError(1)
        SetDataFolder oldDF4
        Abort "C4 update failed. Check the image and Q selection."
    endtry
    SetDataFolder oldDF4
End
Proc LawlerFujita2()
	RQL_Event("proc","LawlerFujita2","",1) // RQL29
	variable avedia = avedia_LF
	variable condA = condA_LF //
//	variable condB = condA_LF //
	variable condB = condB_LF //
//	String name = namefftraw  //	name,"Data name to manipulate"
	String name = rqC4PanelName("LFInteractiveMultiWin",0)  //	name,"Data name to manipulate"
//	string inforwaveLF = "inforwaveLF_"+namefftraw
	string inforwaveLF = "inforwaveLF_"+name
	if (numpnts($inforwaveLF) == 3)
		Redimension/N=4 $inforwaveLF
	endif
	$inforwaveLF[0] = avedia_LF
	$inforwaveLF[1] = factor_LF
	$inforwaveLF[2] = condA_LF
//	$inforwaveLF[3] = condA_LF
	$inforwaveLF[3] = condB_LF

	variable factor = factor_LF
	//** Get Q1 & Q2
		variable qx1
		variable qy1
		variable qx2
		variable qy2
		variable tpi = 2*pi
//		string cpicka = name+"_QA"
//		string cpickb = name+"_QB"
//		qx1 = $cpicka[0]*tpi
//		qy1 = $cpicka[1]*tpi
//		qx2 = $cpickb[0]*tpi
//		qy2 = $cpickb[1]*tpi
        qx1=qax_LF*tpi
        qy1=qay_LF*tpi
        qx2=qbx_LF*tpi
        qy2=qby_LF*tpi


	//** Main Function
		LF(name,qx1,qy1,qx2,qy2,avedia,condA,condB,factor)

//		string nn
//		nn = grabwinchild(name)
//		variable xrange = abs((dimsize($name, 0))*dimdelta($name, 0))
//		variable xs = dimoffset($name, 0)+xrange -(Xrange*0.02+avedia)
//		variable yrange = abs((dimsize($name, 1))*dimdelta($name, 1))
		//variable ys = dimoffset(nnw, 1)+(yrange*0.02)
//		variable ys = yrange*0.02
//		drawAction/W=$nn delete
//		SetDrawEnv/W=$nn xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),dash= 7,linethick= 3.00,fillpat= 0;
		//DrawOval xs,ys,xs+avedia,ys+avedia
//		DrawOval/W=$nn xs,dimoffset($name,1)+ys,xs+avedia,dimoffset($name,1)+ys+avedia
//		if (WinType("LFInteractiveMultiWin")==1)
//			TextBox/W=LFInteractiveMultiWin/C/N=text13/F=0/A=LT/X=5/Y=96  "\\Z12W = "+num2str(avedia)+"    FWHM = W/pi = "+num2str(avedia/pi)
//		endif
    rq4LFOverlay(name,avedia,0)

	//string dowin = namefftraw+"_ux"
	//Dowindow/F $grabwin(dowin)
	//** tile window
		//tilewindows/WINS=WinList("*", ";","WIN:3")/R/w=(4,0,66,100)
		//tilewindows/WINS=WinList("*", ";","WIN:3")/R/w=(3,0,59,100)
		//print "LawlerFujita("+num2str(avedia)+","+num2str(condA)+","+num2str(condB)+","+num2str(factor)+")"
		//Print ""

	 //** Draw figure of filtered partial FFT
		//String FFTimage = name+"_FFT_Modula_INTER"
		//nn = grabwinchild(FFTimage)

		//variable widthq=(2*sqrt(ln(2)))/avedia
		//ModifyGraph/W=$grabwin(fftdata) width={Plan,1,bottom,left},height=0
			//DrawAction/W=$nn delete
			//SetDrawEnv/W=$nn xcoord= bottom,ycoord= left,linefgc= (0,0,0),dash= 0,linethick= 1.00,fillpat= 0,linefgc= (65535,0,0)
			//DrawOval/W=$nn -2*sqrt(ln(2))*widthq/2,-2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2
		//DrawAction delete
		//SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (0,0,0),dash= 0,linethick= 1.00,fillpat= 0,linefgc= (65535,0,0)
		//DrawOval -2*sqrt(ln(2))*widthq/2,-2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2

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
Function Dosubwindisplay(name,avedia)
	string name
	variable avedia
	string tphase1 = name+"_phi_A"
	String jc1="jc_"+tphase1
	string namewr1 = tphase1+"_Corrected"

	string tphase2 = name+"_phi_B"
	String jc2="jc_"+tphase2
	string namewr2 = tphase2+"_Corrected"

	string ux =  name+"_ux"
	string uy =  name+"_uy"

	string padded = name+"ifft1c"
	String FFTimage = name+"_FFT_Modula_INTER"
	string outputLF = "LF_"+name

//	Display/N=LFInteractiveMultiWin;modifygraph width=1000,height=800

//		Display/HOST=#/W=(0,0.05,0.25,0.38);appendimage $name;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $name ctab= {*,*,VioletOrangeYellow,0}//;AppendMatrixContour $ContourZwave;ModifyContour $ContourZwave autoLevels= {cts_ls, cte_ls, ctn_ls};ModifyGraph rgb=(65535,65535,65535)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.25,0.05,0.5,0.38);appendimage $outputLF;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $outputLF ctab= {*,*,VioletOrangeYellow,0}//;color3s_for3dmf($srcFFToutm,30);appendtograph q1nyw vs q1nxw;appendtograph q2nyw vs q2nxw;ModifyGraph mode=3,marker=8,rgb=(1,65535,33232),mrkThick=1,msize=4
//		setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.05,0.75,0.38);appendimage $ux;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $ux ctab= {*,*,VioletOrangeYellow,0}//;color3s_for3dm($Se_outputLs,3,$src);//;color3s_for3dm($nameftd,3);AppendMatrixContour $ContourZwave;ModifyContour $ContourZwave autoLevels= {0, 0.5, 1};ModifyGraph rgb=(65535,65535,65535)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.75,0.05,1,0.38);appendimage $uy;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $uy ctab= {*,*,VioletOrangeYellow,0}//;color3s_for3dm($SeFFToutm,30,$srcFFToutm);appendtograph q1nyw vs q1nxw;appendtograph q2nyw vs q2nxw;ModifyGraph mode=3,marker=8,rgb=(1,65535,33232),mrkThick=0.5,msize=4//;color3s_for3dm($nameftd,3);AppendMatrixContour $ContourZwave;ModifyContour $ContourZwave autoLevels= {0, 0.5, 1};ModifyGraph rgb=(65535,65535,65535)

//		setActiveSubwindow ##;Display/HOST=#/W=(0,0.35,0.25,0.68);appendimage $FFTimage;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dmf($FFTimage,300)//ModifyImage $FFTimage ctab= {*,*,VioletOrangeYellow,0}
//		setActiveSubwindow ##;Display/HOST=#/W=(0.25,0.35,0.5,0.68);appendimage $tphase1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $tphase1 ctab= {*,*,VioletOrangeYellow,0}
//		setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.35,0.75,0.68);appendimage $jc1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $jc1 ctab= {*,*,VioletOrangeYellow,0}
//		setActiveSubwindow ##;Display/HOST=#/W=(0.75,0.35,1,0.68);appendimage $namewr1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $namewr1 ctab= {*,*,VioletOrangeYellow,0}

//		setActiveSubwindow ##;Display/HOST=#/W=(0,0.66,0.25,1);appendimage $padded;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $padded ctab= {*,*,VioletOrangeYellow,0}
//		setActiveSubwindow ##;Display/HOST=#/W=(0.25,0.66,0.5,1);appendimage $tphase2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $tphase2 ctab= {*,*,VioletOrangeYellow,0}//color3s_for3dm($tphase2,3)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.66,0.75,1);appendimage $jc2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $jc2 ctab= {*,*,VioletOrangeYellow,0}//color3s_for3dm($jc2,3)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.75,0.66,1,1);appendimage $namewr2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $namewr2 ctab= {*,*,VioletOrangeYellow,0}//color3s_for3dm($namewr2,3)

//		setActiveSubwindow ##;modifygraph width=1050,height=800

		//** Draw window on FFT
//		variable widthq=(2*sqrt(ln(2)))/avedia
//		String wn = grabwinchild(FFTimage)
//		SetDrawEnv/W=$wn xcoord= bottom,ycoord= left,linefgc= (0,0,0),dash= 0,linethick= 1.00,fillpat= 0,linefgc= (65535,0,0)
//		DrawOval/W=$wn -2*sqrt(ln(2))*widthq/2,-2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2
//		string Fitq1x = name+"_getq1x"
//		string Fitq1y = name+"_getq1y"
//		appendtograph/W=$wn $Fitq1y vs $Fitq1x
//		string Fitq2x = name+"_getq2x"
//		string Fitq2y = name+"_getq2y"
//		appendtograph/W=$wn $Fitq2y vs $Fitq2x
//		ModifyGraph/W=$wn mode=3,marker=1,rgb=(0,0,65535), mrkThick=1


		//** Draw window on data
//		wn = grabwinchild(name)
//		variable xrange = abs((dimsize($name, 0))*dimdelta($name, 0))
//		variable xs = dimoffset($name, 0)+xrange -(Xrange*0.02+avedia)
//		variable yrange = abs((dimsize($name, 1))*dimdelta($name, 1))
		//variable ys = dimoffset(nnw, 1)+(yrange*0.02)
//		variable ys = yrange*0.02
//		SetDrawEnv/W=$wn xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),dash= 7,linethick= 3.00,fillpat= 0;
//		DrawOval/W=$wn xs,dimoffset($name,1)+ys,xs+avedia,dimoffset($name,1)+ys+avedia




//		TextBox/C/N=text0/F=0/A=LT/X=12/Y=4 "\Z16Raw Data"
//		TextBox/C/N=text1/F=0/A=LT/X=32/Y=4 "\Z16Lawler-Fujita Correction"
//		TextBox/C/N=text2/F=0/A=LT/X=64/Y=4 "\Z16u(x)"
//		TextBox/C/N=text3/F=0/A=LT/X=89.5/Y=4 "\Z16u(y)"

//		TextBox/C/N=text4/F=0/A=LT/X=14/Y=34 "\Z16FFT"
//		TextBox/C/N=text5/F=0/A=LT/X=39/Y=34 "\\Z16\\$WMTEX$ \\theta_{A} \\$/WMTEX$"
// 		TextBox/C/N=text6/F=0/A=LT/X=56.8/Y=34 "\\Z16\\$WMTEX$ \\theta_{A} \\$/WMTEX$ [jump compensation]"
//		TextBox/C/N=text7/F=0/A=LT/X=86/Y=34 "\\Z16Corrected \\$WMTEX$ \\theta_{A} \\$/WMTEX$"

//		TextBox/C/N=text8/F=0/A=LT/X=8/Y=64 "\Z16IFFT Before depad"
//		TextBox/C/N=text9/F=0/A=LT/X=39/Y=64 "\\Z16\\$WMTEX$ \\theta_{B} \\$/WMTEX$"
// 		TextBox/C/N=text10/F=0/A=LT/X=56.8/Y=64 "\\Z16\\$WMTEX$ \\theta_{B} \\$/WMTEX$ [jump compensation]"
//		TextBox/C/N=text11/F=0/A=LT/X=86/Y=64 "\\Z16Corrected \\$WMTEX$ \\theta_{B} \\$/WMTEX$"

//		TextBox/C/N=text12/F=0/A=MT/X=0/Y=0 name

//		TextBox/C/N=text13/F=0/A=LT/X=5/Y=96  "\\Z12W = "+num2str(avedia)+"    FWHM = W/pi = "+num2str(avedia/pi)
//		TextBox/C/N=text14/F=0/A=LT/X=65/Y=96   "\\Z16** Requirement for LF algorithm validity: \\$WMTEX$\frac{1}{\sigma} << Q_{Bragg} $/WMTEX$"
//		tilewindows/WINS=winname(0,1)/R/w=(3,0,83,85)/A=(1,1)
//    String host4="LFInteractiveMultiWin"
//    Variable cw4,pitch4,x04,y04
//    rq4Layout(4,3,cw4,pitch4,x04,y04)
//    DoWindow/K $host4
//    Display/N=LFInteractiveMultiWin/W=(x04,y04,x04+4*cw4,y04+70+3*pitch4) as "C4   Lawler-Fujita drift correction   /   "+name
//    ModifyGraph width=4*cw4,height=70+3*pitch4,margin(left)=-1,margin(right)=-1,margin(top)=-1,margin(bottom)=-1
//    SetWindow LFInteractiveMultiWin userdata(rqC4Cell)=num2istr(cw4)
//    SetWindow LFInteractiveMultiWin userdata(rqC4Pitch)=num2istr(pitch4)
//    rq4Tile(host4,0,$name,"Raw (r)",0,0,0,cw4,pitch4)
//    rq4Tile(host4,1,$outputLF,"LF corrected",1,0,0,cw4,pitch4)
//    rq4Tile(host4,2,$ux,"Displacement   X",2,0,6,cw4,pitch4)
//    rq4Tile(host4,3,$uy,"Displacement   Y",3,0,6,cw4,pitch4)
//    rq4Tile(host4,4,$FFTimage,"FFT   /   QA, QB",0,1,3,cw4,pitch4)
//    rq4Tile(host4,5,$tphase1,"Phase   QA  (rad)",1,1,1,cw4,pitch4)
//    rq4Tile(host4,6,$jc1,"Jump correction   QA  (rad)",2,1,7,cw4,pitch4)
//    rq4Tile(host4,7,$namewr1,"Unwrapped   QA  (rad)",3,1,7,cw4,pitch4)
//    rq4Tile(host4,8,$padded,"IFFT before cropping",0,2,8,cw4,pitch4)
//    rq4Tile(host4,9,$tphase2,"Phase   QB  (rad)",1,2,1,cw4,pitch4)
//    rq4Tile(host4,10,$jc2,"Jump correction   QB  (rad)",2,2,7,cw4,pitch4)
//    rq4Tile(host4,11,$namewr2,"Unwrapped   QB  (rad)",3,2,7,cw4,pitch4)
    String host4="LFInteractiveMultiWin"
    Variable cw4,pitch4,x04,y04
    rq4Layout(2,2,cw4,pitch4,x04,y04,ratio4=rq4Aspect($name))
    DoWindow/K $host4
    Display/N=LFInteractiveMultiWin/W=(x04,y04,x04+2*cw4,y04+80+2*pitch4) as "C4   Lawler-Fujita drift correction   /   "+name
    ModifyGraph width=2*cw4,height=80+2*pitch4,margin(left)=-1,margin(right)=-1,margin(top)=-1,margin(bottom)=-1
    SetWindow LFInteractiveMultiWin userdata(rqC4Cell)=num2istr(cw4)
    SetWindow LFInteractiveMultiWin userdata(rqC4Pitch)=num2istr(pitch4)
    SetWindow LFInteractiveMultiWin userdata(rqLInset)=num2istr(floor((cw4-62-ceil(rq4Aspect($name)*(pitch4-32)-1e-10))/2))
    rq4Tile(host4,0,$name,"Raw (r)",0,0,0,cw4,pitch4)
    rq4Tile(host4,1,$outputLF,"LF corrected",1,0,0,cw4,pitch4)
    rq4Tile(host4,2,$ux,"Displacement   X",0,1,6,cw4,pitch4)
    rq4Tile(host4,3,$uy,"Displacement   Y",1,1,6,cw4,pitch4)
    rq4Tile(host4,4,$FFTimage,"FFT   /   QA, QB",0,0,3,cw4,pitch4)
    rq4Tile(host4,5,$tphase1,"Phase   QA  (rad)",0,0,1,cw4,pitch4)
    rq4Tile(host4,6,$jc1,"Jump correction   QA  (rad)",0,1,7,cw4,pitch4)
    rq4Tile(host4,7,$namewr1,"Unwrapped   QA  (rad)",0,1,7,cw4,pitch4)
    rq4Tile(host4,8,$padded,"IFFT before cropping",0,0,8,cw4,pitch4)
    rq4Tile(host4,9,$tphase2,"Phase   QB  (rad)",1,0,1,cw4,pitch4)
    rq4Tile(host4,10,$jc2,"Jump correction   QB  (rad)",1,1,7,cw4,pitch4)
    rq4Tile(host4,11,$namewr2,"Unwrapped   QB  (rad)",1,1,7,cw4,pitch4)
    NVAR qax_LF,qay_LF,qbx_LF,qby_LF
    Make/O/D/N=2 rq4LFpx={qax_LF,qbx_LF},rq4LFpy={qay_LF,qby_LF}
    AppendToGraph/W=LFInteractiveMultiWin#G4 rq4LFpy vs rq4LFpx
    ModifyGraph/W=LFInteractiveMultiWin#G4 mode=3,marker=1,rgb=(0,36000,65535),mrkThick=2,msize=5
    rq4LFOverlay(name,avedia,1)
//    TitleBox lfRule,win=$host4,pos={14,38+3*pitch4},title="LF requires 1 / sigma << Q Bragg.",fsize=10,frame=0
    Button rqResult,win=$host4,pos={14,38},size={90,22},title="Results",fsize=12,proc=rq4LFPage
    Button rqPhase,win=$host4,pos={108,38},size={78,22},title="Phase",fsize=12,proc=rq4LFPage
    Button rqJumps,win=$host4,pos={190,38},size={78,22},title="Jumps",fsize=12,proc=rq4LFPage
    Button rqFFT,win=$host4,pos={272,38},size={69,22},title="FFT",fsize=12,proc=rq4LFPage
    Button rqPadded,win=$host4,pos={345,38},size={109,22},title="Padded IFFT",fsize=12,proc=rq4LFPage
    rq4LFPage("rqResult")
end
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                     The procedure for 2D lock-in technique
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_t2dlockin(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_t2dlockin","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "t2dlockin()"
End

Proc t2dlockin(avedia)
	variable avedia = dimsize($namefftraw,0)*dimdelta($namefftraw,0)/2
	prompt avedia,"Gaussian W (real-space FWHM = W/pi)"
	RQL_Event("args","t2dlockin","avedia="+RQL_N(avedia),1) // RQL29
	String name = namefftraw  //	name,"Data name to manipulate"
	variable/G
	//** Get Q1 & Q2
		variable qx1
		variable qy1
		variable qx2
		variable qy2
		variable tpi = 2*pi

		string cpicka = name+"_QA"
		string cpickb = name+"_QB"
		qx1 = $cpicka[0]*tpi
		qy1 = $cpicka[1]*tpi
		qx2 = $cpickb[0]*tpi
		qy2 = $cpickb[1]*tpi
		Print "*** QA = (2pi*"+num2str($cpicka[0])+",2pi*"+num2str($cpicka[1])+")"
		Print "*** QB = (2pi*"+num2str($cpickb[0])+",2pi*"+num2str($cpickb[1])+")"
		Print "*** Circle diameter W = "+num2str(avedia)+", Gaussian FWHM = "+num2str(avedia/pi)+" (axis units)"


	//** Main Function
		lockinp(name,qx1,qy1,qx2,qy2,avedia)
		//LF(name,qx1=qx1,qy1=qy1,qx2=qx2,qy2=qy2,avedia=avedia,condA=condA,condB=condB,factor=factor)

	//** Draw Data Input and draw Guassian window
		//dilf($name)
//		Dowindow/F $grabwin2(name)
//		modifyphasetopo()

		//TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "Raw Data"
//		Label left "Raw Data"
//		variable xrange = abs((dimsize($name, 0))*dimdelta($name, 0))
//		variable xs = dimoffset($name, 0)+xrange -(Xrange*0.02+avedia)
//		variable yrange = abs((dimsize($name, 1))*dimdelta($name, 1))
		//variable ys = dimoffset(nnw, 1)+(yrange*0.02)
//		variable ys = dimoffset($name, 1)+yrange*0.02
//		SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),dash= 7,linethick= 3.00,fillpat= 0;
//		DrawOval xs,ys,xs+avedia,ys+avedia

	//** tile window
		//tilewindows/WINS=WinList("*", ";","WIN:3")/R/w=(4,0,66,100)
//		tilewindows/WINS=WinList("*", ";","WIN:1")/R/w=(3,0,83,85)/A=(2,3)
//		print "t2dlockin("+num2str(avedia)+")"
//		Print ""



    //** Draw figure of filtered partial FFT
//		string fftdata = name+"_FFT_Modula_INTER"
//		variable widthq=(2*sqrt(ln(2)))/avedia
//		String wn =grabwin(fftdata)
//		Dowindow/F $wn
//		modifygraph width=250,height=250
//		tilewindows/WINS=grabwin(tpw())/R/w=(82.5,0,100,20)/A=(1,1)
		//color3s($fftdata,30)
//		TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "Filtered FFT(real,Q\BA\M)"
//		ModifyGraph noLabel=2,axThick=0
//		SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (0,0,0),dash= 0,linethick= 1.00,fillpat= 0,linefgc= (65535,65535,65535)
//		DrawOval -2*sqrt(ln(2))*widthq/2,-2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2
    rq4Solo($name,name+"_FFT_Modula_INTER",avedia,0)

	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
		if (err != 0)
			Print "Error in Demo: " + msg
			Print "Continuing execution"
		endif

	////////////////////////////////////////////////////////// waiting for modify later from adjust
		string inforwaveLF = "inforwavelockin_"+name
		make/o/N=3 $inforwaveLF
		$inforwaveLF[0] = avedia

		Const2dlockin()

end
end

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////** Main Function
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Function lockinp(name,qx1,qy1,qx2,qy2,avedia)
	String name    // the data to be manipulated
	variable qx1   // The FFT value of the vector, conversion (1/a), the scaled value directly readed from igor FFT image.
	variable qy1
	variable qx2
	variable qy2
	variable avedia //Gaussian W (real-space FWHM = W/pi)
	RQL_Event("call","lockinp","name="+RQL_S(name) + ", " + "qx1="+RQL_N(qx1) + ", " + "qy1="+RQL_N(qy1) + ", " + "qx2="+RQL_N(qx2) + ", " + "qy2="+RQL_N(qy2) + ", " + "avedia="+RQL_N(avedia) + ", FWHM_real="+RQL_N(avedia/pi),1) // RQL29


	wave namew =  $name
	RQL_Input("lockinp",namew) // RQL29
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




	//****Organized display
//		dilf(tphase1w)
//			TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "θ\BA"
			//cnfyj(tphase1w,condA*pi,2*pi)
//			modifyphase()
//		dilf(tphase2w)
//			TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "θ\BB"
			//cnfyj(tphase2w,condB*pi,2*pi)
//			modifyphase()
//		dilf(Fmatw)
//			TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "F\BA-B\M(r)"
			//cnfyj(tphase1w,condA*pi,2*pi)
//			modifyphasefr()
//		dilf(tamp1w)
//			TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "|A\BQ\BA\M|(r)"
			//cnfyj(tphase1w,condA*pi,2*pi)
//			modifyphasetopo()
//		dilf(tamp2w)
//			TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "|A\BQ\BB\M|(r)"
			//cnfyj(tphase1w,condA*pi,2*pi)
//			modifyphasetopo()
    SetScale d,0,0,"rad",tphase1w,tphase2w
    SetScale d,0,0,"",Fmatw
    rq4RefreshContrast(Fmatw)

end
///////////////////////////////////////////////////////////////////////////////////////////////

Function modifyphase()
	String wn =winname(0,1)
	ModifyGraph width=300,height=300
	ModifyGraph margin(right)=86;
	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$tpw()
	ModifyImage $tpw() ctab= {*,*,RainbowCycle,0}
	Dowindow/F $wn
	drawAction delete
	variable lenx = (dimsize($tpw(),0)-1)*dimdelta($tpw(),0)
	variable leny = (dimsize($tpw(),1)-1)*dimdelta($tpw(),1)
	Dowindow/F $wn
	variable x1,x2,lenbar1,lenbar
	x1 = dimoffset($tpw(),0)+0.75*lenx
	lenbar1 = round(0.2*lenx)
	if(lenbar1 > 10)
		lenbar = lenbar1+(round(lenbar1/10)-lenbar1/10)*10
	else
		lenbar = lenbar1
	endif
	X2 = 0.75*lenx+lenbar+dimoffset($tpw(),0)

	SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),linethick= 4.00
	DrawLine x1,0.06*leny+dimoffset($tpw(),1),x2,0.06*leny+dimoffset($tpw(),1)


	ModifyGraph noLabel=2
	ModifyGraph axThick=0
	ModifyImage $tpw() ctab= {-pi,pi,RainbowCycle,0}
	string textv =num2str(round(lenbar))+" nm"
	SetDrawEnv xcoord= bottom,ycoord= left,textrgb= (65535,65535,65535),fstyle= 1,fsize= 20,textxjust= 1,textyjust= 1
	DrawText 0.85*lenx+dimoffset($tpw(),0),0.105*leny+dimoffset($tpw(),1),textv
end

Function modifyphasetopo()
	String wn =winname(0,1)
	ModifyGraph width=300,height=300
	ModifyGraph margin(right)=86;
	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$tpw()
	ModifyImage $tpw() ctab= {*,*,VioletOrangeYellow,0}
	Dowindow/F $wn
	drawAction delete
	variable lenx = (dimsize($tpw(),0)-1)*dimdelta($tpw(),0)
	variable leny = (dimsize($tpw(),1)-1)*dimdelta($tpw(),1)
	Dowindow/F $wn
	variable x1,x2,lenbar1,lenbar
	x1 = dimoffset($tpw(),0)+0.75*lenx
	lenbar1 = round(0.2*lenx)
	if(lenbar1 > 10)
		lenbar = lenbar1+(round(lenbar1/10)-lenbar1/10)*10
	else
		lenbar = lenbar1
	endif
	X2 = 0.75*lenx+lenbar+dimoffset($tpw(),0)

	SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),linethick= 4.00
	DrawLine x1,0.06*leny+dimoffset($tpw(),1),x2,0.06*leny+dimoffset($tpw(),1)


	ModifyGraph noLabel=2
	ModifyGraph axThick=0

	string textv =num2str(round(lenbar))+" nm"
	SetDrawEnv xcoord= bottom,ycoord= left,textrgb= (65535,65535,65535),fstyle= 1,fsize= 20,textxjust= 1,textyjust= 1
	DrawText 0.85*lenx+dimoffset($tpw(),0),0.105*leny+dimoffset($tpw(),1),textv
	//color3s_for3d($tpw(),3)
end

Function modifyphasefr()
	String wn =winname(0,1)
	ModifyGraph width=300,height=300
	ModifyGraph margin(right)=86;
	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$tpw()
//	ModifyImage $tpw() ctab= {-1,1,:Packages:NewColortable:dvg_LKong3,0}
//	if (WaveExists(root:Packages:NewColortable:dvg_LKong3))
//	    ModifyImage $tpw() ctab={-1,1,root:Packages:NewColortable:dvg_LKong3,0}
//	else
//	    ModifyImage $tpw() ctab={-1,1,RedWhiteBlue256,1}
//	endif
	rq4ContrastStyle($tpw(),"")
	Dowindow/F $wn
	drawAction delete
	variable lenx = (dimsize($tpw(),0)-1)*dimdelta($tpw(),0)
	variable leny = (dimsize($tpw(),1)-1)*dimdelta($tpw(),1)
	Dowindow/F $wn
	variable x1,x2,lenbar1,lenbar
	x1 = 0.75*lenx+dimoffset($tpw(),0)
	lenbar1 = round(0.2*lenx)
	if(lenbar1 > 10)
		lenbar = lenbar1+(round(lenbar1/10)-lenbar1/10)*10
	else
		lenbar = lenbar1
	endif
	X2 = 0.75*lenx+lenbar+dimoffset($tpw(),0)

	SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (0,0,0),linethick= 4.00
	DrawLine x1,0.06*leny+dimoffset($tpw(),1),x2,0.06*leny+dimoffset($tpw(),1)


	ModifyGraph noLabel=2
	ModifyGraph axThick=0

	string textv =num2str(round(lenbar))+" nm"
	SetDrawEnv xcoord= bottom,ycoord= left,textrgb= (0,0,0),fstyle= 1,fsize= 20,textxjust= 1,textyjust= 1
	DrawText 0.85*lenx+dimoffset($tpw(),0),0.105*leny+dimoffset($tpw(),1),textv
end


//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
// Interactive tuning
//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////

////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//   continuely tuning 2D-lock-in avedia
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_Const2dlockin(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Const2dlockin","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "Const2dlockin()"
End
Proc Const2dlockin()
	RQL_Event("proc","Const2dlockin","",1) // RQL29
	string inforwaveLF = "inforwavelockin_"+namefftraw
	variable/G avelockin_cons =$inforwaveLF[0]
	//Dowindow/F $grabwin(namefftraw)
//	SetVariable setvaravedia win=$grabwin(namefftraw),title="W",help={"W is the circle diameter. The real-space Gaussian FWHM is W/pi in axis units."},size={100,20},value=avelockin_cons,proc=SetVarProc_Const2dlockin
	//SetVariable setvar5 pos={200,1}

//	variable increment1 =(dimsize($namefftraw,0))*dimdelta($namefftraw,0)/20
//	variable increment
//	if (increment1 < 1 && increment1 > 0.1)
//		increment=increment1+(round(increment1*10)-increment1*10)/10
//	endif
//	if(increment1<= 0.1)
//		increment = 0.1
//	endif
//	if (increment1 >=1)
//		increment = round(increment1)
//	endif
//	SetVariable setvaravedia win=$grabwin(namefftraw),limits={0,inf,increment}
    Variable stp4=rq4Step($namefftraw)
    SetVariable setvaravedia,win=C4LockIn,pos={14,7},title="W",fsize=11,size={111,20},value=avelockin_cons,limits={stp4/1000,inf,stp4},proc=SetVarProc_Const2dlockin
end
Function SetVarProc_Const2dlockin(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_Const2dlockin","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	execute "Const2dlockinc()"
End
Proc Const2dlockinc()
//	RQL_Event("proc","Const2dlockinc","",1) // RQL29
	//string allname=WaveList("*", ";","WIN:")
	//variable num = itemsInList(WaveList("*", ";","WIN:"))
	//string name
	//variable i
//	string name = namefftraw
	RQL_Event("proc","Const2dlockinc","",1) // RQL29
    String name=rqC4PanelName("C4LockIn",0)

	//** Get Q1 & Q2
		variable qx1
		variable qy1
		variable qx2
		variable qy2
		variable tpi = 2*pi

		string cpicka = name+"_QA"
		string cpickb = name+"_QB"
		qx1 = $cpicka[0]*tpi
		qy1 = $cpicka[1]*tpi
		qx2 = $cpickb[0]*tpi
		qy2 = $cpickb[1]*tpi

		lockinp2(name,qx1,qy1,qx2,qy2,avelockin_cons)

	//** Draw Data Input and draw Guassian window
//		variable avedia = avelockin_cons
//		DrawAction/W=$grabwin(name) delete
//		variable xrange = abs((dimsize($name, 0))*dimdelta($name, 0))
//		variable xs = dimoffset($name, 0)+xrange -(Xrange*0.02+avedia)
//		variable yrange = abs((dimsize($name, 1))*dimdelta($name, 1))
		//variable ys = dimoffset(nnw, 1)+(yrange*0.02)
//		variable ys = dimoffset($name, 1)+yrange*0.02
//		SetDrawEnv/W=$grabwin(name) xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),dash= 7,linethick= 3.00,fillpat= 0;
//		DrawOval/W=$grabwin(name) xs,ys,xs+avedia,ys+avedia

	 //** Draw figure of filtered partial FFT
//		string fftdata = name+"_FFT_Modula_INTER"
//		variable widthq=(2*sqrt(ln(2)))/avedia
//		String wn =grabwin(fftdata)
//		DrawAction/W=$grabwin(fftdata) delete
		//print grabwin(fftdata)
//		SetDrawEnv/W=$grabwin(fftdata) xcoord= bottom,ycoord= left,linefgc= (0,0,0),dash= 0,linethick= 1.00,fillpat= 0,linefgc= (65535,65535,65535)
//		DrawOval/W=$grabwin(fftdata) -2*sqrt(ln(2))*widthq/2,-2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2
    rq4SoloUpdate($name,avelockin_cons,0,0)



end
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
//   End of continuely tuning line thickness on the graph
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////
Function lockinp2(name,qx1,qy1,qx2,qy2,avedia)
	String name    // the data to be manipulated
	variable qx1   // The FFT value of the vector, conversion (1/a), the scaled value directly readed from igor FFT image.
	variable qy1
	variable qx2
	variable qy2
	variable avedia //Gaussian W (real-space FWHM = W/pi)
	RQL_Event("call","lockinp2","name="+RQL_S(name) + ", " + "qx1="+RQL_N(qx1) + ", " + "qy1="+RQL_N(qy1) + ", " + "qx2="+RQL_N(qx2) + ", " + "qy2="+RQL_N(qy2) + ", " + "avedia="+RQL_N(avedia) + ", FWHM_real="+RQL_N(avedia/pi),1) // RQL29


	wave namew =  $name
	RQL_Input("lockinp2",namew) // RQL29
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
//			wave Fmatw = $Fmat
//			Fmatw=(tamp1w - tamp2w)/(tamp2w+tamp1w)
			//tamp2w=sqrt((afterup2sw)^2+(afterup2cw)^2)
//end
			wave Fmatw = $Fmat
			Fmatw=(tamp1w - tamp2w)/(tamp2w+tamp1w)
    SetScale d,0,0,"rad",tphase1w,tphase2w
    SetScale d,0,0,"",Fmatw
    rq4RefreshContrast(Fmatw)
end
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


//*****************************************************************************
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
//************************ LF correction for 3D wave **************************
///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
//*****************************************************************************
Function ButtonProc_LFtc(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_LFtc","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "LFtc()"
End
Proc LFtc(ind1,ind2,ind3,scrwave,XX,YY)
	string ind1 ="Correct each layer of an X,Y,layer wave"
	string ind2 ="Regenerate XX and YY with LF 9.04.20"
	string ind3 ="Topo and stack must share X and Y axes"
	string scrwave = stringfromlist(0,getall3dwave())
	string XX
	string YY
	Prompt ind1,"Tip #1"
	Prompt ind2,"Tip #2"
	Prompt ind3,"Tip #3"
	prompt scrwave,"3D wave (X,Y,layer)"
	prompt XX,"LF XX wave"
	prompt YY,"LF YY wave"
	RQL_Event("args","LFtc","ind1="+RQL_S(ind1) + ", " + "ind2="+RQL_S(ind2) + ", " + "ind3="+RQL_S(ind3) + ", " + "scrwave="+RQL_S(scrwave) + ", " + "XX="+RQL_S(XX) + ", " + "YY="+RQL_S(YY),1) // RQL29
	LFt($scrwave,$XX,$YY)
end

Function LFt(scrwave,XX,YY)
	Wave scrwave
	Wave XX
	Wave YY
	RQL_Event("call","LFt","scrwave="+RQL_W(scrwave) + ", " + "XX="+RQL_W(XX) + ", " + "YY="+RQL_W(YY),1) // RQL29

	// The input is X,Y,layer. XX and YY are already corrected sample
	// coordinates from LF, flattened with X varying fastest.
	Variable nx = DimSize(scrwave,0), ny = DimSize(scrwave,1)
	if (WaveDims(scrwave) != 3 || WaveDims(XX) != 1 || WaveDims(YY) != 1 || numpnts(XX) != nx*ny || numpnts(YY) != nx*ny)
		Abort "LFt requires an X,Y,layer wave and two vectors of length Nx*Ny."
	endif
	String gridID = LFGridID(scrwave)
	String xID = StringByKey("rqScopeLFGrid",note(XX), "=", "\r")
	String yID = StringByKey("rqScopeLFGrid",note(YY), "=", "\r")
	if ((strlen(xID) || strlen(yID)) && (cmpstr(xID,"X,"+gridID) || cmpstr(yID,"Y,"+gridID)))
		Abort "LFt needs paired XX and YY on the same X,Y grid and units as the stack."
	endif
	Make/FREE/D/N=(nx*ny,3) triplets
	triplets[][0] = XX[p]
	triplets[][1] = YY[p]
	Duplicate/FREE scrwave corrected
	if (WaveType(scrwave) != 2 && WaveType(scrwave) != 4)
		Redimension/D corrected
	endif
	Variable layer
	for (layer=0; layer<DimSize(scrwave,2); layer+=1)
		triplets[][2] = scrwave[mod(p,nx)][floor(p/nx)][layer]
		Wave plane = LFGridPlane(scrwave,triplets,nx,ny)
		corrected[][][layer] = plane[p][q]
	endfor
	String final = "LF_"+NameOfWave(scrwave)
	Duplicate/O corrected $final
End

// New maps carry the calibration. Older hand-made vectors are still accepted.
Static Function/S LFGridID(src)
	Wave src
	String id
	sprintf id,"%d,%d,%.17g,%.17g,%.17g,%.17g,%s,%s",DimSize(src,0),DimSize(src,1),DimOffset(src,0),DimOffset(src,1),DimDelta(src,0),DimDelta(src,1),WaveUnits(src,0),WaveUnits(src,1)
	return id
End

// Use one length unit for both axes. Igor 9 Voronoi /S excludes its
// stop, so [0,n) gives exactly n samples, including the last input position.
Static Function/WAVE LFGridPlane(src,xyz,nx,ny)
	Wave src,xyz
	Variable nx,ny
	if (nx < 2 || ny < 2 || numtype(nx+ny) || DimSize(src,0)<2 || DimSize(src,1)<2)
		Abort "LF needs at least two samples per spatial axis."
	endif
	Variable x0=DimOffset(src,0), y0=DimOffset(src,1)
	Variable dx=DimDelta(src,0)*((DimSize(src,0)-1)/(nx-1))
	Variable dy=DimDelta(src,1)*((DimSize(src,1)-1)/(ny-1))
	if (dx == 0 || dy == 0 || numtype(x0+y0+dx+dy))
		Abort "LF requires finite, nonzero spatial increments."
	endif
	Variable scaleLength=max(abs(dx),abs(dy))
	Variable sx=abs(dx)/scaleLength, sy=abs(dy)/scaleLength
	Duplicate/FREE xyz pts
	pts[][0]=(xyz[p][0]-x0)*sign(dx)/scaleLength
	pts[][1]=(xyz[p][1]-y0)*sign(dy)/scaleLength
	Variable i,ix,iy
	for (i=0; i<DimSize(pts,0); i+=1)
		if (numtype(pts[i][0]) || numtype(pts[i][1]))
			Abort "LF sample coordinates must be finite."
		endif
	endfor
	String tmpName = UniqueName("rqLFtmp",1,0)
	//ImageInterpolate/FEQS=1/S={0,sx,(nx+1e-7)*sx,0,sy,(ny+1e-7)*sy}/DEST=$tmpName voronoi pts
	rqResample(src,xyz,tmpName,nx,ny,"LF")
	Wave interp=$tmpName
	Duplicate/FREE interp result
	Redimension/D result
	KillWaves interp
	if (DimSize(result,0)!=nx || DimSize(result,1)!=ny)
		Abort "Unexpected LF interpolation grid size."
	endif
	// Voronoi slightly perturbs a regular lattice. Keep exact on-grid
	// observations, including corners which may otherwise fall outside.
	for (i=0; i<DimSize(pts,0); i+=1)
		ix=round(pts[i][0]/sx)
		iy=round(pts[i][1]/sy)
		if (ix>=0 && ix<nx && iy>=0 && iy<ny && abs(xyz[i][0]-(x0+ix*dx))<1e-10*abs(dx) && abs(xyz[i][1]-(y0+iy*dy))<1e-10*abs(dy))
			result[ix][iy]=xyz[i][2]
		endif
	endfor
	SetScale/P x,x0,dx,WaveUnits(src,0),result
	SetScale/P y,y0,dy,WaveUnits(src,1),result
	SetScale d,0,0,WaveUnits(src,-1),result
	Note/K result,note(src)
	return result
End
Function func_nantonoise(matname)
	Wave matname
	Variable i,j
	i=0
	Do
		j=0
		Do
			if(mod(Round(matname[i][j]),1)!=0)
				matname[i][j]=0//gammaNoise(0.001)
			Endif
			j+=1
		While(j<dimsize(matname,1))
		i+=1
	While(i<dimsize(matname,0))
End

//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                     The procedure for New 2D lock-in and Filter together
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************
Function ButtonProc_t2dlockinandFilter(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_t2dlockinandFilter","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "t2dlockinandFilter()"
End
Proc t2dlockinandFilter(name,avedia,sel)
	String name = namefftraw
//	variable avedia = dimsize($namefftraw,0)*dimdelta($namefftraw,0)/2
	variable avedia = dimsize($namefftraw,0)*abs(dimdelta($namefftraw,0))/2
	variable sel = 2
	prompt name,"Matrix input; default is the matrix grabbed by \"Launch\""
	prompt avedia,"Gaussian W (real-space FWHM = W/pi)"
	prompt sel,"Which Q?",popup,"Global;Just Fitted"
	PauseUpdate
	RQL_Event("args","t2dlockinandFilter","name="+RQL_S(name) + ", " + "avedia="+RQL_N(avedia) + ", " + "sel="+RQL_N(sel),1) // RQL29

	variable/G sel_t2dlkQglobal = sel

	variable/G
	//** Get Q1 & Q2
		variable qx1
		variable qy1
		variable qx2
		variable qy2
		variable tpi = 2*pi

		string cpicka
		string cpickb
		if (sel == 2)
			cpicka = name+"_QA"
			cpickb = name+"_QB"
		endif
		if (sel == 1)
			cpicka = "GlobalQA"
			cpickb = "GlobalQB"
		endif

		qx1 = $cpicka[0]*tpi
		qy1 = $cpicka[1]*tpi
		qx2 = $cpickb[0]*tpi
		qy2 = $cpickb[1]*tpi
		Print "*** QA = (2pi*"+num2str($cpicka[0])+",2pi*"+num2str($cpicka[1])+")"
		Print "*** QB = (2pi*"+num2str($cpickb[0])+",2pi*"+num2str($cpickb[1])+")"

		variable qax,qay,qbx,qby
		qax = $cpicka[0]
		qay = $cpicka[1]
		qbx = $cpickb[0]
		qby = $cpickb[1]
		lockinpnew(name,qx1,qy1,qx2,qy2,avedia)
		FTnew($name,avedia,qax,qay,qbx,qby)
		Dowindow2dlockinandfilter(name,avedia,qax,qay,qbx,qby)
    SetWindow TwoDlockinInteractiveMultiWin userdata(rqC4Source)=GetWavesDataFolder($name,2)
    SetWindow TwoDlockinInteractiveMultiWin userdata(rqC4Mode)=num2istr(sel)

		variable/G avedia_lckiftd = avedia
		variable/G qax_lckiftd = qax
		variable/G qay_lckiftd = qay
		variable/G qbx_lckiftd = qbx
		variable/G qby_lckiftd = qby
		Const2dlockinftd()
	ResumeUpdate
	DoUpdate
end

Function Const2dlockinftd()
	variable/G avedia_lckiftd
	variable/G qax_lckiftd
	variable/G qay_lckiftd
	variable/G qbx_lckiftd
	variable/G qby_lckiftd
	string/G namefftraw
	string subw = "TwoDlockinInteractiveMultiWin"
//	SetVariable setvaravedia win=$subw,size={100,20},value=avedia_lckiftd,proc=SetVarProc_Const2dlockinftd,title="W",help={"W is the circle diameter. The real-space Gaussian FWHM is W/pi in axis units."},pos={52,40}
	//SetVariable setvar5 pos={200,1}
//	variable increment1 =(dimsize($namefftraw,0))*dimdelta($namefftraw,0)/20
//	variable increment
//	if (increment1 < 1 && increment1 > 0.1)
//		increment=increment1+(round(increment1*10)-increment1*10)/10
//	endif
//	if(increment1<= 0.1)
//		increment = 0.1
//	endif
//	if (increment1 >=1)
//		increment = round(increment1)
//	endif
//	SetVariable setvaravedia win=$subw,limits={0,inf,increment}

//	SetVariable setvarqax win=$subw,size={100,20},value=qax_lckiftd,proc=SetVarProc_Const2dlockinftd,limits={-inf,inf,qax_lckiftd/200},title="Q\\BA\\M(x)",pos={346,865}
//	SetVariable setvarqay win=$subw,size={100,20},value=qay_lckiftd,proc=SetVarProc_Const2dlockinftd,limits={-inf,inf,qax_lckiftd/200},title="Q\\BA\\M(y)",pos={456,786}
//	SetVariable setvarqbx win=$subw,size={100,20},value=qbx_lckiftd,proc=SetVarProc_Const2dlockinftd,limits={-inf,inf,qax_lckiftd/200},title="Q\\BB\\M(x)",pos={623,865}
//	SetVariable setvarqby win=$subw,size={100,20},value=qby_lckiftd,proc=SetVarProc_Const2dlockinftd,limits={-inf,inf,qax_lckiftd/200},title="Q\\BB\\M(y)",pos={745,786}
//	Button saveq title="Save Q",fsize=10,size={50,12},proc=ButtonProc__SQConst2dlockinftd,pos={750,865}
//	Button correctamp title="Correct Amp",fsize=10,size={100,12},proc=ButtonProc_Correct2Dlockinampcoutc,pos={750,2}
//	Button turnoffls3d title="BACK",size={45,18},valueColor=(0,0,0),fColor=(1,65535,33232),pos={855,1},proc=ButtonProc_lsturnoff3d

//	variable/G doLFcorrect = 0
//	SetVariable setLF win=$subw, value=doLFcorrect,limits={0,1,1},title="Do \rLF?",size={50,14},pos={812,856},proc=SetVarProc_Const2dlockinftd2
    String target4=rqC4PanelName(subw,0)
    Wave raw4=$target4
    Variable step4=rq4Step(raw4),incA=sqrt(qax_lckiftd^2+qay_lckiftd^2)/200,incB=sqrt(qbx_lckiftd^2+qby_lckiftd^2)/200
    Variable cw4=str2num(GetUserData(subw,"","rqC4Cell")),pitch4=str2num(GetUserData(subw,"","rqC4Pitch"))
//    Variable cy4=40+4*pitch4,fw4=floor(min(146,(cw4-28)/2))
    Variable mid4=rq4Inset(cw4,pitch4)+floor(min(pitch4-24,cw4-2*rq4Inset(cw4,pitch4))/2)
    Variable cy4=40+4*pitch4,fw4=min(142,mid4-13)
    Variable/G doLFcorrect=0
    SetVariable setvaravedia,win=$subw,pos={10,6},size={108,20},value=avedia_lckiftd,proc=SetVarProc_Const2dlockinftd,title="W",limits={step4/1000,inf,step4},fsize=11
    Button saveq,win=$subw,title="Save Q",size={74,20},fsize=11,proc=ButtonProc__SQConst2dlockinftd,pos={129,5}
    Button correctamp,win=$subw,title="Correct Amp",size={99,20},fsize=11,proc=ButtonProc_Correct2Dlockinampcoutc,pos={3*cw4-316,5}
    SetVariable setLF,win=$subw,value=doLFcorrect,limits={0,1,1},title="Do LF?",size={88,18},fsize=11,pos={3*cw4-198,6},proc=SetVarProc_Const2dlockinftd2
    Button turnoffls3d,win=$subw,title="BACK",size={61,20},fsize=11,fColor=(1,65535,33232),pos={3*cw4-76,5},proc=rq4Back
//    SetVariable setvarqax,win=$subw,pos={1.5*cw4-fw4-6,cy4},size={fw4,20},fsize=11,title="QAX",value=qax_lckiftd,limits={-inf,inf,incA},proc=SetVarProc_Const2dlockinftd
    SetVariable setvarqax,win=$subw,pos={cw4+mid4-fw4-6,cy4},size={fw4,20},fsize=11,title="QAX",value=qax_lckiftd,limits={-inf,inf,incA},proc=SetVarProc_Const2dlockinftd
//    SetVariable setvarqay,win=$subw,pos={1.5*cw4+6,cy4},size={fw4,20},fsize=11,title="QAY",value=qay_lckiftd,limits={-inf,inf,incA},proc=SetVarProc_Const2dlockinftd
    SetVariable setvarqay,win=$subw,pos={cw4+mid4+6,cy4},size={fw4,20},fsize=11,title="QAY",value=qay_lckiftd,limits={-inf,inf,incA},proc=SetVarProc_Const2dlockinftd
//    SetVariable setvarqbx,win=$subw,pos={2.5*cw4-fw4-6,cy4},size={fw4,20},fsize=11,title="QBX",value=qbx_lckiftd,limits={-inf,inf,incB},proc=SetVarProc_Const2dlockinftd
    SetVariable setvarqbx,win=$subw,pos={2*cw4+mid4-fw4-6,cy4},size={fw4,20},fsize=11,title="QBX",value=qbx_lckiftd,limits={-inf,inf,incB},proc=SetVarProc_Const2dlockinftd
//    SetVariable setvarqby,win=$subw,pos={2.5*cw4+6,cy4},size={fw4,20},fsize=11,title="QBY",value=qby_lckiftd,limits={-inf,inf,incB},proc=SetVarProc_Const2dlockinftd
    SetVariable setvarqby,win=$subw,pos={2*cw4+mid4+6,cy4},size={fw4,20},fsize=11,title="QBY",value=qby_lckiftd,limits={-inf,inf,incB},proc=SetVarProc_Const2dlockinftd
end
Function ButtonProc__SQConst2dlockinftd(ctrlName) : ButtonControl
	String ctrlName
    DFREF oldDF4=GetDataFolderDFR()
    String srcName4=rqC4PanelName("TwoDlockinInteractiveMultiWin",1)
    try
	RQL_Event("button","ButtonProc__SQConst2dlockinftd","ctrlName="+RQL_S(ctrlName),1) // RQL29
	variable/G qax_lckiftd
	variable/G qay_lckiftd
	variable/G qbx_lckiftd
	variable/G qby_lckiftd

	RQL_Event("state","ButtonProc__SQConst2dlockinftd","qax_lckiftd="+RQL_N(qax_lckiftd) + ", " + "qay_lckiftd="+RQL_N(qay_lckiftd) + ", " + "qbx_lckiftd="+RQL_N(qbx_lckiftd) + ", " + "qby_lckiftd="+RQL_N(qby_lckiftd),1) // RQL29
	make/n=(2)/o GlobalQA
	make/n=(2)/o GlobalQB
	GlobalQA[0] = qax_lckiftd
	GlobalQA[1] = qay_lckiftd
	GlobalQB[0] = qbx_lckiftd
	GlobalQB[1] = qby_lckiftd
        AbortOnRTE
    catch
        Variable err4=GetRTError(1)
        SetDataFolder oldDF4
        Abort "C4 update failed. Check the image and Q selection."
    endtry
    SetDataFolder oldDF4
end
Function SetVarProc_Const2dlockinftd(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
    DFREF oldDF4=GetDataFolderDFR()
    String srcName4=rqC4PanelName("TwoDlockinInteractiveMultiWin",1)
    try
	RQL_Event("control","SetVarProc_Const2dlockinftd","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	execute "Const2dlockincftd()"

	Variable/G doLFcorrect
	variable/G avedia_lckiftd

//	string/G namefftraw
//	string 	outputLF = "LF_"+namefftraw

//		variable qx1
//		variable qy1
//		variable qx2
//		variable qy2
//		variable tpi = 2*pi
//		string cpicka = namefftraw+"_QA"
//		string cpickb = namefftraw+"_QB"
//		wave cpickaw = $cpicka
//		wave cpickbw = $cpickb

//		qx1 = cpickaw[0]*tpi
//		qy1 = cpickaw[1]*tpi
//		qx2 = cpickbw[0]*tpi
//		qy2 = cpickbw[1]*tpi
    String outputLF="LF_"+srcName4
    NVAR qax_lckiftd,qay_lckiftd,qbx_lckiftd,qby_lckiftd


	if (doLFcorrect == 1)
//		LF(namefftraw,qx1,qy1,qx2,qy2,avedia_lckiftd,1,1,1)
        LF(srcName4,2*pi*qax_lckiftd,2*pi*qay_lckiftd,2*pi*qbx_lckiftd,2*pi*qby_lckiftd,avedia_lckiftd,1,1,1)
		//di($outputLF)
	else
	endif
    // Finish the existing LF update before refreshing the optional calibration.
    if (WinType("t2Dlockinampcorrection")==1)
        rq4AmpUpdate($srcName4,1)
    endif
        AbortOnRTE
    catch
        Variable err4=GetRTError(1)
        SetDataFolder oldDF4
        Abort "C4 update failed. Check the image and Q selection."
    endtry
    SetDataFolder oldDF4

End

Proc Const2dlockincftd()
	PauseUpdate
	RQL_Event("proc","Const2dlockincftd","",1) // RQL29
	variable/G avedia_lckiftd
	variable/G qax_lckiftd
	variable/G qay_lckiftd
	variable/G qbx_lckiftd
	variable/G qby_lckiftd
//	string name = namefftraw
	string name = rqC4PanelName("TwoDlockinInteractiveMultiWin",0)

//	lockinpnew(namefftraw,2*pi*qax_lckiftd,2*pi*qay_lckiftd,2*pi*qbx_lckiftd,2*pi*qby_lckiftd,avedia_lckiftd)
	lockinpnew(name,2*pi*qax_lckiftd,2*pi*qay_lckiftd,2*pi*qbx_lckiftd,2*pi*qby_lckiftd,avedia_lckiftd)
//	FTnew($namefftraw,avedia_lckiftd,qax_lckiftd,qay_lckiftd,qbx_lckiftd,qby_lckiftd)
	FTnew($name,avedia_lckiftd,qax_lckiftd,qay_lckiftd,qbx_lckiftd,qby_lckiftd)

	//string indi_qax = "indi_qax"
	//string indi_qay = "indi_qay"
	//string indi_qbx = "indi_qbx"
	//string indi_qby = "indi_qby"

	indi_qax[0] = qax_lckiftd
	indi_qay[0] = qay_lckiftd
	indi_qbx[0] = qbx_lckiftd
	indi_qby[0] = qby_lckiftd

    if (str2num(GetUserData("TwoDlockinInteractiveMultiWin","","rqC4Mode"))==2)
	string cpicka = name+"_QA"
	string cpickb = name+"_QB"
        if (WaveExists($cpicka) && WaveExists($cpickb))
	$cpicka[0] = qax_lckiftd
	$cpicka[1] = qay_lckiftd
	$cpickb[0] = qbx_lckiftd
	$cpickb[1] = qby_lckiftd
            rq4PeakText(name)
        endif

	string get1x = name + "_getq1x"
	string get1y = name + "_getq1y"
	string get2x = name + "_getq2x"
	string get2y = name + "_getq2y"
        if (WaveExists($get1x) && WaveExists($get1y) && WaveExists($get2x) && WaveExists($get2y))
	$get1x[0] = qax_lckiftd
	$get1y[0] = qay_lckiftd
	$get2x[0] = qbx_lckiftd
	$get2y[0] = qby_lckiftd
        endif
    endif


		variable avedia = avedia_lckiftd
		variable qax = qax_lckiftd
		variable qay = qay_lckiftd
		variable qbx = qbx_lckiftd
		variable qby = qby_lckiftd

		string subwinname = "TwoDlockinInteractiveMultiWin#G0"
//		DrawAction/W=$subwinname delete
		DrawAction/W=$subwinname getgroup=rqLckW,delete
		variable xrange = abs((dimsize($name, 0))*dimdelta($name, 0))
//		variable xs = dimoffset($name, 0)+xrange -(Xrange*0.02+avedia)
        variable xs=dimoffset($name,0)+min(0,(DimSize($name,0)-1)*DimDelta($name,0))+0.04*xrange
		variable yrange = abs((dimsize($name, 1))*dimdelta($name, 1))
//		variable ys = dimoffset($name, 1)+yrange*0.02
        variable ys=dimoffset($name,1)+min(0,(DimSize($name,1)-1)*DimDelta($name,1))+0.04*yrange
		SetDrawEnv/W=$subwinname gstart,gname=rqLckW
		SetDrawEnv/W=$subwinname xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),dash= 7,linethick= 3.00,fillpat= 0;
		DrawOval/W=$subwinname xs,ys,xs+avedia,ys+avedia
		SetDrawEnv/W=$subwinname gstop
		if (WinType("TwoDlockinInteractiveMultiWin")==1)
//			TextBox/W=TwoDlockinInteractiveMultiWin/C/N=text3/F=0/A=LT/X=5/Y=96  "\\Z12W = "+num2str(avedia)+"    FWHM = W/pi = "+num2str(avedia/pi)
            rq4Width("TwoDlockinInteractiveMultiWin",$name,avedia)
            rq4Center(qax,qay,qbx,qby)
		endif

		String wn2 ="TwoDlockinInteractiveMultiWin#G9"
		variable widtha = (2*sqrt(ln(2)))/avedia
		variable widthb = (2*sqrt(ln(2)))/avedia
//		DrawAction/W=$wn2 delete
        DrawAction/W=$wn2 getgroup=rqC4Rings,delete
        SetDrawEnv/W=$wn2 gstart,gname=rqC4Rings
		SetDrawEnv/W=$wn2 xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),dash= 7,linethick= 1.00,fillpat= 0;
		variable qax1,qay1,qax2,qay2,qamx1,qamy1,qamx2,qamy2
		variable qbx1,qby1,qbx2,qby2,qbmx1,qbmy1,qbmx2,qbmy2
		qax1 = qax-2*sqrt(ln(2))*widtha/2
		qay1 = qay-2*sqrt(ln(2))*widtha/2
		qax2 = qax+2*sqrt(ln(2))*widtha/2
		qay2 = qay+2*sqrt(ln(2))*widtha/2

		qamx1 = -qax-2*sqrt(ln(2))*widtha/2
		qamy1 = -qay-2*sqrt(ln(2))*widtha/2
		qamx2 = -qax+2*sqrt(ln(2))*widtha/2
		qamy2 = -qay+2*sqrt(ln(2))*widtha/2

		qbx1 = qbx-2*sqrt(ln(2))*widtha/2
		qby1 = qby-2*sqrt(ln(2))*widtha/2
		qbx2 = qbx+2*sqrt(ln(2))*widtha/2
		qby2 = qby+2*sqrt(ln(2))*widtha/2

		qbmx1 = -qbx-2*sqrt(ln(2))*widtha/2
		qbmy1 = -qby-2*sqrt(ln(2))*widtha/2
		qbmx2 = -qbx+2*sqrt(ln(2))*widtha/2
		qbmy2 = -qby+2*sqrt(ln(2))*widtha/2
		DrawOval/W=$wn2 qax1,qay1,qax2,qay2
		SetDrawEnv/W=$wn2 xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),dash= 7,linethick= 1.00,fillpat= 0;
		DrawOval/W=$wn2 qamx1,qamy1,qamx2,qamy2
		SetDrawEnv/W=$wn2 xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),dash= 7,linethick= 1.00,fillpat= 0;
		DrawOval/W=$wn2 qbx1,qby1,qbx2,qby2
		SetDrawEnv/W=$wn2 xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),dash= 7,linethick= 1.00,fillpat= 0;
//		DrawOval/W=$wn2 qbmx1,qbmy1,qbmx2,qbmy2
		DrawOval/W=$wn2 qbmx1,qbmy1,qbmx2,qbmy2
        SetDrawEnv/W=$wn2 gstop
	ResumeUpdate
	DoUpdate
end


Function Dowindow2dlockinandfilter(name,avedia,qax,qay,qbx,qby)
	string name
	variable avedia,qax,qay,qbx,qby

	string tphase2,tamp2
	tphase2 = name+"_phi_B"
	tamp2 = name+"_amp_B"

	string tphase1,tamp1
	tphase1 = name+"_phi_A"
	tamp1 = name+"_amp_A"

	String Fmat = name+"_Fr"

	string nn1 = name+"_ftdQAQB"
	string nn2 = name+"_ftdQA"
	string nn3 = name+"_ftdQB"
	string fftdata = name+"_FFT_Modula_INTER"

	string ffttemp1 = "ffttemp1"

//	Display/N=TwoDlockinInteractiveMultiWin;modifygraph width=900,height=900
//	tilewindows/WINS=winname(0,1)/R/A=(1,1)/w=(3,0,50,100)
//	Display/HOST=#/W=(0,0.05,0.33,0.33);appendimage $name;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "\Z16Raw(r)";modifyphasetoponew()//ModifyImage $name ctab= {*,*,VioletOrangeYellow,0}//;AppendMatrixContour $ContourZwave;ModifyContour $ContourZwave autoLevels= {cts_ls, cte_ls, ctn_ls};ModifyGraph rgb=(65535,65535,65535)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.31,0.05,0.64,0.33);appendimage $tamp1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "\Z16|A\BQ\BA\M\Z16|(r)";modifyphasetoponew()
//		setActiveSubwindow ##;Display/HOST=#/W=(0.63,0.05,0.96,0.33);appendimage $tamp2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "\Z16|A\BQ\BB\M\Z16|(r)";modifyphasetoponew()//ModifyImage $ux ctab= {*,*,VioletOrangeYellow,0}//;color3s_for3dm($Se_outputLs,3,$src);//;color3s_for3dm($nameftd,3);AppendMatrixContour $ContourZwave;ModifyContour $ContourZwave autoLevels= {0, 0.5, 1};ModifyGraph rgb=(65535,65535,65535)

//		setActiveSubwindow ##;Display/HOST=#/W=(0,0.3,0.33,0.58);appendimage $Fmat;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "\Z16F\BA-B\M\Z16(r)";modifyphasefrnew()
//		setActiveSubwindow ##;Display/HOST=#/W=(0.31,0.3,0.64,0.58);appendimage $tphase1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "\\Z16\\$WMTEX$ \theta_{(Q_{A})}(r) \\$/WMTEX$";modifyphasenew()//ModifyImage $tphase1 ctab= {*,*,VioletOrangeYellow,0}
//		setActiveSubwindow ##;Display/HOST=#/W=(0.63,0.3,0.96,0.58);appendimage $tphase2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "\\Z16\\$WMTEX$ \theta_{(Q_{B})}(r) \\$/WMTEX$";modifyphasenew()//ModifyImage $jc1 ctab= {*,*,VioletOrangeYellow,0}

//		setActiveSubwindow ##;Display/HOST=#/W=(0,0.55,0.33,0.83);appendimage $nn1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "\\Z16\\$WMTEX$ Raw_{(Q_{A},Q_{B})}(r) \\$/WMTEX$";modifyphasetoponew()//ModifyImage $padded ctab= {*,*,VioletOrangeYellow,0}
//		setActiveSubwindow ##;Display/HOST=#/W=(0.31,0.55,0.64,0.83);appendimage $nn2;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "\\Z16\\$WMTEX$ Raw_{(Q_{A})}(r) \\$/WMTEX$";modifyphasetoponew()//ModifyImage $tphase2 ctab= {*,*,VioletOrangeYellow,0}//color3s_for3dm($tphase2,3)
//		setActiveSubwindow ##;Display/HOST=#/W=(0.63,0.55,0.96,0.83);appendimage $nn3;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;TextBox/C/N=text0/F=0/X=0.00/Y=0.00 "\\Z16\\$WMTEX$ Raw_{(Q_{B})}(r) \\$/WMTEX$";modifyphasetoponew()//ModifyImage $jc2 ctab= {*,*,VioletOrangeYellow,0}//color3s_for3dm($jc2,3)

//		setActiveSubwindow ##;Display/HOST=#/W=(0,0.8,0.2,1);appendimage $fftdata;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dmf($fftdata,300)//ModifyImage $padded ctab= {*,*,VioletOrangeYellow,0}
//		setActiveSubwindow ##;Display/HOST=#/W=(0,0.8,0.2,1);appendimage $fftdata;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;color3s_for3dmf($fftdata,300,lckView=1)//ModifyImage $padded ctab= {*,*,VioletOrangeYellow,0}
//		setActiveSubwindow ##;Display/HOST=#/W=(0.2,0.8,0.4,1);appendimage $ffttemp1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $ffttemp1 ctab= {*,*,VioletOrangeYellow,1}//color3s_for3dmf($ffttemp1,300)//ModifyImage $padded ctab= {*,*,VioletOrangeYellow,0}

//		setActiveSubwindow ##;Display/HOST=#/W=(0.3,0.8,0.5,1);appendimage $ffttemp1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $ffttemp1 ctab= {*,*,VioletOrangeYellow,1}//ModifyImage $padded ctab= {*,*,VioletOrangeYellow,0}
//		SetAxis bottom qax-0.2*abs(sqrt(qax^2+qay^2)),qax+0.2*abs(sqrt(qax^2+qay^2))
//		SetAxis left qay-0.2*abs(sqrt(qax^2+qay^2)),qay+0.2*abs(sqrt(qax^2+qay^2))

//		setActiveSubwindow ##;Display/HOST=#/W=(0.6,0.8,0.8,1);appendimage $ffttemp1;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;ModifyImage $ffttemp1 ctab= {*,*,VioletOrangeYellow,1}
//		SetAxis bottom qbx-0.2*abs(sqrt(qbx^2+qby^2)),qbx+0.2*abs(sqrt(qbx^2+qby^2))
//		SetAxis left qby-0.2*abs(sqrt(qbx^2+qby^2)),qby+0.2*abs(sqrt(qbx^2+qby^2))
		//print qbx-0.2*abs(sqrt(qbx^2+qby^2)),qbx+0.2*abs(sqrt(qbx^2+qby^2)),qby-0.2*abs(sqrt(qbx^2+qby^2)),qby+0.2*abs(sqrt(qbx^2+qby^2))

//		setActiveSubwindow ##
    String host4="TwoDlockinInteractiveMultiWin"
    Variable cw4,pitch4,x04,y04
    rq4Layout(3,4,cw4,pitch4,x04,y04)
    DoWindow/K $host4
    Display/N=TwoDlockinInteractiveMultiWin/W=(x04,y04,x04+3*cw4,y04+70+4*pitch4) as "C4   2D Lock-in and IFFT Filter   /   "+name
    ModifyGraph width=3*cw4,height=70+4*pitch4,margin(left)=-1,margin(right)=-1,margin(top)=-1,margin(bottom)=-1
    SetWindow TwoDlockinInteractiveMultiWin userdata(rqC4Cell)=num2istr(cw4)
    SetWindow TwoDlockinInteractiveMultiWin userdata(rqC4Pitch)=num2istr(pitch4)
    // Reserve a shared height for the input FFT and the half-plane stored by Igor.
    Variable fullAR4=rq4Aspect($fftdata),halfAR4=rq4Aspect($ffttemp1)
    Variable fftHeight4=max(1,min(pitch4-24,floor((cw4-32)/(fullAR4+halfAR4))))
    Variable halfStart4=max(108,ceil(fullAR4*fftHeight4-1e-10)+14)
    rq4Tile(host4,0,$name,"Raw (r)",0,0,0,cw4,pitch4)
    rq4Tile(host4,1,$tamp1,"Amplitude   QA",1,0,0,cw4,pitch4)
    rq4Tile(host4,2,$tamp2,"Amplitude   QB",2,0,0,cw4,pitch4)
    rq4Tile(host4,3,$Fmat,"Contrast   (A - B) / (A + B)",0,1,2,cw4,pitch4)
    rq4Tile(host4,4,$tphase1,"Phase   QA  (rad)",1,1,1,cw4,pitch4)
    rq4Tile(host4,5,$tphase2,"Phase   QB  (rad)",2,1,1,cw4,pitch4)
    rq4Tile(host4,6,$nn1,"IFFT   A + B",0,2,0,cw4,pitch4)
    rq4Tile(host4,7,$nn2,"IFFT   QA",1,2,0,cw4,pitch4)
    rq4Tile(host4,8,$nn3,"IFFT   QB",2,2,0,cw4,pitch4)
    rq4Tile(host4,9,$fftdata,"FFT   /   ±QA, ±QB",0,3,3,cw4,pitch4,pairHeight4=fftHeight4)
    rq4Tile(host4,10,$ffttemp1,"Filtered FFT",0,3,4,cw4,pitch4,pairHeight4=fftHeight4,offset4=halfStart4)
    rq4Tile(host4,11,$fftdata,"QA   /   Input FFT",1,3,5,cw4,pitch4)
    rq4Tile(host4,12,$fftdata,"QB   /   Input FFT",2,3,5,cw4,pitch4)
    rq4Center(qax,qay,qbx,qby)
		String wn3 ="TwoDlockinInteractiveMultiWin#G11"
		String wn4 ="TwoDlockinInteractiveMultiWin#G12"

		make/N=1/o indi_qax,indi_qay,indi_qbx,indi_qby
		indi_qax = qax
		indi_qay = qay
		indi_qbx = qbx
		indi_qby = qby
		appendtograph/W=$wn3 indi_qay vs indi_qax;ModifyGraph/W=$wn3 mode=3,marker=1,msize=5,mrkThick=2
		appendtograph/W=$wn4 indi_qby vs indi_qbx;ModifyGraph/W=$wn4 mode=3,marker=1,msize=5,mrkThick=2



		//** Draw real space window on Raw data
		string subwinname = "TwoDlockinInteractiveMultiWin#G0"
		variable xrange = abs((dimsize($name, 0))*dimdelta($name, 0))
//		variable xs = dimoffset($name, 0)+xrange -(Xrange*0.02+avedia)
        variable xs=dimoffset($name,0)+min(0,(DimSize($name,0)-1)*DimDelta($name,0))+0.04*xrange
		variable yrange = abs((dimsize($name, 1))*dimdelta($name, 1))
//		variable ys = dimoffset($name, 1)+yrange*0.02
        variable ys=dimoffset($name,1)+min(0,(DimSize($name,1)-1)*DimDelta($name,1))+0.04*yrange
		SetDrawEnv/W=$subwinname gstart,gname=rqLckW
		SetDrawEnv/W=$subwinname xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),dash= 7,linethick= 3.00,fillpat= 0;
		DrawOval/W=$subwinname xs,ys,xs+avedia,ys+avedia
		SetDrawEnv/W=$subwinname gstop

		//** Draw FFT space window
		String wn2 ="TwoDlockinInteractiveMultiWin#G9"
		//variable widthq=(2*sqrt(ln(2)))/avedia
		//SetDrawEnv/W=$wn2 xcoord= bottom,ycoord= left,linefgc= (0,0,0),dash= 0,linethick= 1.00,fillpat= 0,linefgc= (65535,65535,65535)
		//DrawOval/W=$wn2 -2*sqrt(ln(2))*widthq/2,-2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2,+2*sqrt(ln(2))*widthq/2
		variable widtha = (2*sqrt(ln(2)))/avedia
		variable widthb = (2*sqrt(ln(2)))/avedia
//		SetDrawEnv/W=$wn2 xcoord= bottom,ycoord= left,linefgc= (0,0,65535),dash= 7,linethick= 1.00,fillpat= 0;
        SetDrawEnv/W=$wn2 gstart,gname=rqC4Rings
		SetDrawEnv/W=$wn2 xcoord= bottom,ycoord= left,linefgc= (0,0,65535),dash= 7,linethick= 1.00,fillpat= 0;
		variable qax1,qay1,qax2,qay2,qamx1,qamy1,qamx2,qamy2
		variable qbx1,qby1,qbx2,qby2,qbmx1,qbmy1,qbmx2,qbmy2
		qax1 = qax-2*sqrt(ln(2))*widtha/2
		qay1 = qay-2*sqrt(ln(2))*widtha/2
		qax2 = qax+2*sqrt(ln(2))*widtha/2
		qay2 = qay+2*sqrt(ln(2))*widtha/2

		qamx1 = -qax-2*sqrt(ln(2))*widtha/2
		qamy1 = -qay-2*sqrt(ln(2))*widtha/2
		qamx2 = -qax+2*sqrt(ln(2))*widtha/2
		qamy2 = -qay+2*sqrt(ln(2))*widtha/2

		qbx1 = qbx-2*sqrt(ln(2))*widtha/2
		qby1 = qby-2*sqrt(ln(2))*widtha/2
		qbx2 = qbx+2*sqrt(ln(2))*widtha/2
		qby2 = qby+2*sqrt(ln(2))*widtha/2

		qbmx1 = -qbx-2*sqrt(ln(2))*widtha/2
		qbmy1 = -qby-2*sqrt(ln(2))*widtha/2
		qbmx2 = -qbx+2*sqrt(ln(2))*widtha/2
		qbmy2 = -qby+2*sqrt(ln(2))*widtha/2
		DrawOval/W=$wn2 qax1,qay1,qax2,qay2
		SetDrawEnv/W=$wn2 xcoord= bottom,ycoord= left,linefgc= (0,0,65535),dash= 7,linethick= 1.00,fillpat= 0;
		DrawOval/W=$wn2 qamx1,qamy1,qamx2,qamy2
		SetDrawEnv/W=$wn2 xcoord= bottom,ycoord= left,linefgc= (0,0,65535),dash= 7,linethick= 1.00,fillpat= 0;
		DrawOval/W=$wn2 qbx1,qby1,qbx2,qby2
		SetDrawEnv/W=$wn2 xcoord= bottom,ycoord= left,linefgc= (0,0,65535),dash= 7,linethick= 1.00,fillpat= 0;
//		DrawOval/W=$wn2 qbmx1,qbmy1,qbmx2,qbmy2
		DrawOval/W=$wn2 qbmx1,qbmy1,qbmx2,qbmy2
        SetDrawEnv/W=$wn2 gstop

//		String wn ="TwoDlockinInteractiveMultiWin#G10"
//		TextBox/W=$wn/C/N=text0/F=0/X=0.00/Y=0.00 "Filtered FFT"
//		SetDrawEnv/W=$wn xcoord= bottom,ycoord= left;DelayUpdate
//		DrawText/W=$wn 1.2*qax,1.2*qay,"Q\\BA"
//		SetDrawEnv/W=$wn xcoord= bottom,ycoord= left;DelayUpdate
//		DrawText/W=$wn 1.2*qbx,1.2*qby,"Q\\BB"


//		TextBox/W=$"TwoDlockinInteractiveMultiWin"/C/N=text0/F=0/A=MT/X=0/Y=1 "2D Lock-in and IFFT Filter: "+name
//		TextBox/W=$"TwoDlockinInteractiveMultiWin"/C/N=text1/F=0/A=MT/X=-6/Y=80 "\Z12Q\BA\M\Z12 (Pad x3 FFT)"
//		TextBox/W=$"TwoDlockinInteractiveMultiWin"/C/N=text2/F=0/A=MT/X=25/Y=80 "\Z12Q\BB\M\Z12 (Pad x3 FFT)"
//		TextBox/W=$"TwoDlockinInteractiveMultiWin"/C/N=text3/F=0/A=LT/X=5/Y=96  "\\Z12W = "+num2str(avedia)+"    FWHM = W/pi = "+num2str(avedia/pi)
    rq4Width(host4,$name,avedia)
end

Function FTnew(name,avedia,qax,qay,qbx,qby)
	wave name
	variable avedia,qax,qay,qbx,qby
	RQL_Event("call","FTnew","name="+RQL_W(name) + ", " + "avedia="+RQL_N(avedia) + ", FWHM_real="+RQL_N(avedia/pi) + ", " + "qax="+RQL_N(qax) + ", " + "qay="+RQL_N(qay) + ", " + "qbx="+RQL_N(qbx) + ", " + "qby="+RQL_N(qby),1) // RQL29

	variable widtha = (2*sqrt(ln(2)))/avedia
	variable widthb = (2*sqrt(ln(2)))/avedia
	string namefft = nameofwave(name)+"_padFFT"
	String nameffti = namefft+"i"
	string npd=nameffti+"_up"

	//** Do Pad FFT (complex)
//		FFT/PAD={3*dimsize(name,0),3*dimsize(name,1)}/OUT=1/DEST=$namefft name;
    Wave fftInput4=rq4Clean(name)
    // Real FFT stores one half-plane. Address the conjugate when a negative peak is picked.
    if (qax*DimDelta(name,0)<0)
        qax=-qax
        qay=-qay
    endif
    if (qbx*DimDelta(name,0)<0)
        qbx=-qbx
        qby=-qby
    endif
		FFT/PAD={3*dimsize(name,0),3*dimsize(name,1)}/OUT=1/DEST=$namefft fftInput4;

	//** Apply filter and DO IFFT (real)
		Duplicate/C/o $namefft ffttemp1 //** QA & QB
		Duplicate/C/o $namefft ffttemp2 //** QA
		Duplicate/C/o $namefft ffttemp3 //** QB

		//FTD for both QA and QB
//			ffttemp1*=(sqrt(pi)*widtha)^(-1)*exp(-((x-qax)^2+(y-qay)^2)/(widtha^2))+(sqrt(pi)*widthb)^(-1)*exp(-((x-qbx)^2+(y-qby)^2)/(widthb^2))
			MultiThread ffttemp1*=(sqrt(pi)*widtha)^(-1)*exp(-((x-qax)^2+(y-qay)^2)/(widtha^2))+(sqrt(pi)*widthb)^(-1)*exp(-((x-qbx)^2+(y-qby)^2)/(widthb^2))
			IFFT/DEST=$nameffti  ffttemp1;
			unpadding(nameofwave(name),$nameffti)
			string nn1 = nameofwave(name)+"_ftdQAQB"
			duplicate/o $npd $nn1

		//FTD for both QA
//			ffttemp2*=(sqrt(pi)*widtha)^(-1)*exp(-((x-qax)^2+(y-qay)^2)/(widtha^2))//+(sqrt(pi)*widthb)^(-1)*exp(-((x-qbx)^2+(y-qby)^2)/(widthb^2))
			MultiThread ffttemp2*=(sqrt(pi)*widtha)^(-1)*exp(-((x-qax)^2+(y-qay)^2)/(widtha^2))//+(sqrt(pi)*widthb)^(-1)*exp(-((x-qbx)^2+(y-qby)^2)/(widthb^2))
			IFFT/DEST=$nameffti  ffttemp2;
			unpadding(nameofwave(name),$nameffti)
			string nn2 = nameofwave(name)+"_ftdQA"
			duplicate/o $npd $nn2

		//FTD for both QB
//			ffttemp3*=(sqrt(pi)*widthb)^(-1)*exp(-((x-qbx)^2+(y-qby)^2)/(widthb^2))
			MultiThread ffttemp3*=(sqrt(pi)*widthb)^(-1)*exp(-((x-qbx)^2+(y-qby)^2)/(widthb^2))
			IFFT/DEST=$nameffti  ffttemp3;
			unpadding(nameofwave(name),$nameffti)
			string nn3 = nameofwave(name)+"_ftdQB"
//			duplicate/o $npd $nn3
			duplicate/o $npd $nn3
    Wave combined4=$nn1,filtered4a=$nn2,filtered4b=$nn3
    SetScale d,0,0,WaveUnits(name,-1),combined4,filtered4a,filtered4b

	killwaves $npd ffttemp2 ffttemp3 $namefft

	//string inforwaveLF = "inforwavefilter_"+nameofwave(name)
	//make/o/N=1 $inforwaveLF
	//wave inforwaveLFw = $inforwaveLF
	//inforwaveLFw[0] = avedia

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

Function lockinpnew(name,qx1,qy1,qx2,qy2,avedia)
	String name    // the data to be manipulated
	variable qx1   // The FFT value of the vector, conversion (1/a), the scaled value directly readed from igor FFT image.
	variable qy1
	variable qx2
	variable qy2
	variable avedia //Gaussian W (real-space FWHM = W/pi)
	RQL_Event("call","lockinpnew","name="+RQL_S(name) + ", " + "qx1="+RQL_N(qx1) + ", " + "qy1="+RQL_N(qy1) + ", " + "qx2="+RQL_N(qx2) + ", " + "qy2="+RQL_N(qy2) + ", " + "avedia="+RQL_N(avedia) + ", FWHM_real="+RQL_N(avedia/pi),1) // RQL29


//	wave namew =  $name
//	RQL_Input("lockinpnew",namew) // RQL29
    Wave input4=$name
    RQL_Input("lockinpnew",input4) // RQL29
    Wave namew=rq4Clean(input4)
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

//		normdataFFTw*=(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
		MultiThread normdataFFTw*=(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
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
//			nameFFTfilter1cw=nameFFT1cw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			MultiThread nameFFTfilter1cw=nameFFT1cw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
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
//			nameFFTfilter1sw=nameFFT1sw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			MultiThread nameFFTfilter1sw=nameFFT1sw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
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
//			nameFFTfilter2cw=nameFFT2cw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			MultiThread nameFFTfilter2cw=nameFFT2cw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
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
//			nameFFTfilter2sw=nameFFT2sw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
			MultiThread nameFFTfilter2sw=nameFFT2sw*(sqrt(pi)*widthq)^(-1)*exp((-x^2-y^2)/(widthq^2))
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
//	RQL_Output("lockinpnew",tamp1w) // RQL29
    SetScale d,0,0,"rad",tphase1w,tphase2w
    SetScale d,0,0,"",Fmatw
    rq4RefreshContrast(Fmatw)
	RQL_Output("lockinpnew",tamp1w) // RQL29
	RQL_Output("lockinpnew",tamp2w) // RQL29
	RQL_Output("lockinpnew",tphase1w) // RQL29
	RQL_Output("lockinpnew",tphase2w) // RQL29
	RQL_Output("lockinpnew",Fmatw) // RQL29
end

Function modifyphasenew()
	String wn =winname(0,1)
	//ModifyGraph width=300,height=300
	//ModifyGraph margin(right)=86;
	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$tpw()
	ModifyImage $tpw() ctab= {*,*,RainbowCycle,0}
	Dowindow/F $wn
	drawAction delete
	variable lenx = (dimsize($tpw(),0)-1)*dimdelta($tpw(),0)
	variable leny = (dimsize($tpw(),1)-1)*dimdelta($tpw(),1)
	Dowindow/F $wn
	variable x1,x2,lenbar1,lenbar
	x1 = dimoffset($tpw(),0)+0.75*lenx
	lenbar1 = round(0.2*lenx)
	if(lenbar1 > 10)
		lenbar = lenbar1+(round(lenbar1/10)-lenbar1/10)*10
	else
		lenbar = lenbar1
	endif
	X2 = 0.75*lenx+lenbar+dimoffset($tpw(),0)

	SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),linethick= 4.00
	DrawLine x1,0.06*leny+dimoffset($tpw(),1),x2,0.06*leny+dimoffset($tpw(),1)


	ModifyGraph noLabel=2
	ModifyGraph axThick=0
	ModifyImage $tpw() ctab= {-pi,pi,RainbowCycle,0}
	string textv =num2str(round(lenbar))+" Å"
	SetDrawEnv xcoord= bottom,ycoord= left,textrgb= (65535,65535,65535),fstyle= 1,fsize= 15,textxjust= 1,textyjust= 1
	DrawText 0.85*lenx+dimoffset($tpw(),0),0.105*leny+dimoffset($tpw(),1),textv
end

Function modifyphasetoponew()
	String wn =winname(0,1)
	//ModifyGraph width=300,height=300
	//ModifyGraph margin(right)=86;
	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$tpw()
	ModifyImage $tpw() ctab= {*,*,VioletOrangeYellow,0}
	Dowindow/F $wn
	drawAction delete
	variable lenx = (dimsize($tpw(),0)-1)*dimdelta($tpw(),0)
	variable leny = (dimsize($tpw(),1)-1)*dimdelta($tpw(),1)
	Dowindow/F $wn
	variable x1,x2,lenbar1,lenbar
	x1 = dimoffset($tpw(),0)+0.75*lenx
	lenbar1 = round(0.2*lenx)
	if(lenbar1 > 10)
		lenbar = lenbar1+(round(lenbar1/10)-lenbar1/10)*10
	else
		lenbar = lenbar1
	endif
	X2 = 0.75*lenx+lenbar+dimoffset($tpw(),0)

	SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),linethick= 4.00
	DrawLine x1,0.06*leny+dimoffset($tpw(),1),x2,0.06*leny+dimoffset($tpw(),1)


	ModifyGraph noLabel=2
	ModifyGraph axThick=0

	string textv =num2str(round(lenbar))+" Å"
	SetDrawEnv xcoord= bottom,ycoord= left,textrgb= (65535,65535,65535),fstyle= 1,fsize= 15,textxjust= 1,textyjust= 1
	DrawText 0.85*lenx+dimoffset($tpw(),0),0.105*leny+dimoffset($tpw(),1),textv
	//color3s_for3d($tpw(),3)
end

Function modifyphasefrnew()
	String wn =winname(0,1)
	//ModifyGraph width=300,height=300
	//ModifyGraph margin(right)=86;
	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$tpw()
//	ModifyImage $tpw() ctab= {-1,1,:Packages:NewColortable:dvg_LKong3,0}
//	if (WaveExists(root:Packages:NewColortable:dvg_LKong3))
//	    ModifyImage $tpw() ctab={-1,1,root:Packages:NewColortable:dvg_LKong3,0}
//	else
//	    ModifyImage $tpw() ctab={-1,1,RedWhiteBlue256,1}
//	endif
	rq4ContrastStyle($tpw(),"")
	Dowindow/F $wn
	drawAction delete
	variable lenx = (dimsize($tpw(),0)-1)*dimdelta($tpw(),0)
	variable leny = (dimsize($tpw(),1)-1)*dimdelta($tpw(),1)
	Dowindow/F $wn
	variable x1,x2,lenbar1,lenbar
	x1 = 0.75*lenx+dimoffset($tpw(),0)
	lenbar1 = round(0.2*lenx)
	if(lenbar1 > 10)
		lenbar = lenbar1+(round(lenbar1/10)-lenbar1/10)*10
	else
		lenbar = lenbar1
	endif
	X2 = 0.75*lenx+lenbar+dimoffset($tpw(),0)

	SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (0,0,0),linethick= 4.00
	DrawLine x1,0.06*leny+dimoffset($tpw(),1),x2,0.06*leny+dimoffset($tpw(),1)


	ModifyGraph noLabel=2
	ModifyGraph axThick=0

	string textv =num2str(round(lenbar))+" Å"
	SetDrawEnv xcoord= bottom,ycoord= left,textrgb= (0,0,0),fstyle= 1,fsize= 15,textxjust= 1,textyjust= 1
	DrawText 0.85*lenx+dimoffset($tpw(),0),0.105*leny+dimoffset($tpw(),1),textv
end
////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////
//****** Moving window reference Convert 2D lock-in amp to be absolute *********
////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////
Function ButtonProc_Correct2Dlockinampcoutc(ctrlName) : ButtonControl
	String ctrlName
    DFREF oldDF4=GetDataFolderDFR()
    String srcName4=rqC4PanelName("TwoDlockinInteractiveMultiWin",1)
    try
	RQL_Event("button","ButtonProc_Correct2Dlockinampcoutc","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "Correct2Dlockinampcout()"
        AbortOnRTE
    catch
        Variable err4=GetRTError(1)
        SetDataFolder oldDF4
        Abort "C4 update failed. Check the image and Q selection."
    endtry
    SetDataFolder oldDF4
End

Proc Correct2Dlockinampcout()
	RQL_Event("proc","Correct2Dlockinampcout","",1) // RQL29
	string scr
	variable angle
	variable windowsize

//	scr = namefftraw
	scr = rqC4PanelName("TwoDlockinInteractiveMultiWin",0)

		//** Get Q1 & Q2
//		string cpicka
//		string cpickb
//		if (sel_t2dlkQglobal == 2)
//			cpicka = scr+"_QA"
//			cpickb = scr+"_QB"
//		endif
//		if (sel_t2dlkQglobal == 1)
//			cpicka = "GlobalQA"
//			cpickb = "GlobalQB"
//		endif

//		variable qax,qay,qbx,qby
//		qax = $cpicka[0]
//		qay = $cpicka[1]
//		qbx = $cpickb[0]
//		qby = $cpickb[1]
    Variable qax=qax_lckiftd,qay=qay_lckiftd
    if (numtype(qax+qay+qbx_lckiftd+qby_lckiftd) || qax^2+qay^2==0 || qbx_lckiftd^2+qby_lckiftd^2==0)
        Abort "Correct Amp requires two finite, nonzero Q vectors."
    endif

		angle = atan2(qay,qax)*180/pi
		windowsize = 1/(sqrt(qax^2+qay^2))
		//print angle, windowsize

//	Correct2Dlockinampc("","",scr,angle,windowsize)
	Correct2Dlockinampc("Lckin/Ftd","",scr,angle,windowsize)
end

Function ButtonProc_Correct2DlockinampcoutInd(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Correct2DlockinampcoutInd","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "Correct2Dlockinampc()"
End
Proc Correct2Dlockinampc(ind,ind2,scr,angle,windowsize)
	string ind = "Convert relative amplitude to absolute"
	String Ind2 = "Run 2D-lock-in before this Proc"
	string scr = namefftraw
	variable angle
	variable windowsize = 3.8
	prompt ind,"Indication"
	prompt ind2,"Indication"
	prompt scr,"Name of gap map"
	prompt angle,"angle of QA (°)"
	prompt windowsize,"window size (Usually it equal to lamda)"
	RQL_Event("args","Correct2Dlockinampc","ind="+RQL_S(ind) + ", " + "ind2="+RQL_S(ind2) + ", " + "scr="+RQL_S(scr) + ", " + "angle="+RQL_N(angle) + ", " + "windowsize="+RQL_N(windowsize),1) // RQL29

	string lockinphaseA = scr+"_amp_A"
	string lockinphaseB = scr+"_amp_B"

//	Correct2Dlockinamp($scr,angle,windowsize)
	if (cmpstr(ind,"Lckin/Ftd")==0)
		// The two peaks can be edited independently.
		rq4CalibratePair($scr,angle,windowsize,atan2(qby_lckiftd,qbx_lckiftd)*180/pi,1/sqrt(qbx_lckiftd^2+qby_lckiftd^2))
	else
		Correct2Dlockinamp($scr,angle,windowsize)
	endif

	string lockA = lockinphaseA+"_C"
	string lockB = lockinphaseB+"_C"

	string ABratio = scr+"_ABRatio"
	string ABratioabs = scr+"_ABRabs"


//	display/N=t2Dlockinampcorrection;modifygraph width=570,height=550*3/2
//	tilewindows/WINS=winname(0,1)/R/A=(1,1)/w=(62.5,0,100,100)
//	Display/HOST=#/W=(0,0.05*3/4,0.5,0.3*3/4)//;appendimage phasehalf;ModifyGraph mirror=2;ModifyImage phasehalf ctab= {-3.14,3.14,RainbowCycle,0};ModifyGraph width={Plan,1,bottom,left};ColorScale/C/N=text0/F=0/B=1/A=RC/X=-20.00/Y=0.00 image=phasehalf;ModifyGraph nticks=0,noLabel=1;ModifyGraph axThick=2,standoff=0;ColorScale/C/N=text0 frame=0.00//;Label bottom "\\Z16X          \t \t\t\t\t\t\t\t\tΓ\t\t\t\t\t\t\t\t\t          X"
//		string histn1 = "Hist_"+"ampabs_QA"
//		appendtograph $histn1
//		ModifyGraph rgb=(0,0,0)
//		ModifyGraph mode=5
//		Label left "\\Z15Probability (%)"
//		ModifyGraph mirror=2
//		ModifyGraph tick=2
//		ModifyGraph noLabel=0,axThick=2


//	setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.05*3/4,1,0.3*3/4)//;appendimage phasesingle;ModifyGraph mirror=2;ModifyImage phasesingle ctab= {-3.14,3.14,RainbowCycle,0};ModifyGraph width={Plan,1,bottom,left};ColorScale/C/N=text0/F=0/B=1/A=RC/X=-20.00/Y=0.00 image=phasesingle;ModifyGraph nticks=0,noLabel=1;ModifyGraph axThick=2,standoff=0;ColorScale/C/N=text0 frame=0.00//;Label bottom "\\Z16M          \t \t\t\t\t\t\t\t\tΓ\t\t\t\t\t\t\t\t\t          M"
//		string histn2 = "Hist_"+"ampabs_QB"
//		appendtograph $histn2
//		ModifyGraph rgb=(0,0,0)
//		ModifyGraph mode=5
//		Label left "\\Z15Probability (%)"
//		ModifyGraph mirror=2
//		ModifyGraph tick=2
//		ModifyGraph noLabel=0,axThick=2

//	setActiveSubwindow ##;Display/HOST=#/W=(0,0.3*3/4,0.5,0.55*3/4)//;appendimage amphalf;ModifyGraph mirror=2;ModifyImage amphalf ctab= {*,*,VioletOrangeYellow,0};ModifyGraph width={Plan,1,bottom,left};ColorScale/C/N=text0/F=0/B=1/A=RC/X=-22.5/Y=0.00 image=amphalf;ModifyGraph nticks=0,noLabel=1;ModifyGraph axThick=2,standoff=0;ColorScale/C/N=text0 frame=0.00//;Label bottom "\\Z16M          \t \t\t\t\t\t\t\t\tΓ\t\t\t\t\t\t\t\t\t          M"
//		string histn3 = "Hist_"+lockinphaseA
//		appendtograph $histn3
//		ModifyGraph rgb=(0,0,0)
//		ModifyGraph mode=5
//		Label left "\\Z15Probability (%)"
//		ModifyGraph mirror=2
//		ModifyGraph tick=2
//		ModifyGraph noLabel=0,axThick=2


//	setActiveSubwindow ##;Display/HOST=#/W=(0.5,0.3*3/4,1,0.55*3/4)//;appendimage ampsingle;ModifyGraph mirror=2;ModifyImage ampsingle ctab= {*,*,VioletOrangeYellow,0};ModifyGraph width={Plan,1,bottom,left};ColorScale/C/N=text0/F=0/B=1/A=RC/X=-22.5/Y=0.00 image=ampsingle;ModifyGraph nticks=0,noLabel=1;ModifyGraph axThick=2,standoff=0;ColorScale/C/N=text0 frame=0.00//;Label bottom "\\Z16M          \t \t\t\t\t\t\t\t\tΓ\t\t\t\t\t\t\t\t\t          M"
//		string histn4 = "Hist_"+lockinphaseB
//		appendtograph $histn4
//		ModifyGraph rgb=(0,0,0)
//		ModifyGraph mode=5
//		Label left "\\Z15Probability (%)"
//		ModifyGraph mirror=2
//		ModifyGraph tick=2
//		ModifyGraph noLabel=0,axThick=2



//	setActiveSubwindow ##;Display/HOST=#/W=(0,0.42,0.3,0.72);appendimage $lockA;ModifyGraph mirror=2;ModifyImage $lockA ctab= {*,*,VioletOrangeYellow,0};ModifyGraph width={Plan,1,bottom,left};modifyphasetoponew()//ColorScale/C/N=text0/F=0/B=1/A=RC/X=-20.00/Y=0.00 ctab= {*,*,VioletOrangeYellow,0};ModifyGraph nticks=0,noLabel=1;ModifyGraph axThick=2,standoff=0;ColorScale/C/N=text0 frame=0.00//;Label bottom "\\Z16X
//	setActiveSubwindow ##;Display/HOST=#/W=(0,0.42,0.3,0.72);appendimage $lockA;ModifyGraph mirror=2;ModifyImage $lockA ctab= {*,*,VioletOrangeYellow,0};ModifyGraph width={Plan,1,bottom,left};ModifyGraph noLabel=2,axThick=0
//	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$lockA
//	rq4Scale($scr,65535)
//	setActiveSubwindow ##;Display/HOST=#/W=(0.45,0.42,0.75,0.72);appendimage $lockB;ModifyGraph mirror=2;ModifyImage $lockB ctab= {*,*,VioletOrangeYellow,0};ModifyGraph width={Plan,1,bottom,left};modifyphasetoponew()//ColorScale/C/N=text0/F=0/B=1/A=RC/X=-20.00/Y=0.00 ctab= {*,*,VioletOrangeYellow,0};ModifyGraph nticks=0,noLabel=1;ModifyGraph axThick=2,standoff=0;ColorScale/C/N=text0 frame=0.00//;Label bottom "\\Z16X
//	setActiveSubwindow ##;Display/HOST=#/W=(0.45,0.42,0.75,0.72);appendimage $lockB;ModifyGraph mirror=2;ModifyImage $lockB ctab= {*,*,VioletOrangeYellow,0};ModifyGraph width={Plan,1,bottom,left};ModifyGraph noLabel=2,axThick=0
//	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$lockB
//	rq4Scale($scr,65535)

//	setActiveSubwindow ##;Display/HOST=#/W=(0,0.7,0.3,1);appendimage $ABratio;ModifyGraph mirror=2;ModifyGraph width={Plan,1,bottom,left};modifyphasenew();ModifyImage $ABratio ctab= {-1,1,root:Packages:NewColortable:dvg_seismic,1}//;ModifyImage $ABratio ctab= {*,*,VioletOrangeYellow,0};ColorScale/C/N=text0/F=0/B=1/A=RC/X=-20.00/Y=0.00 ctab= {*,*,VioletOrangeYellow,0};ModifyGraph nticks=0,noLabel=1;ModifyGraph axThick=2,standoff=0;ColorScale/C/N=text0 frame=0.00//;Label bottom "\\Z16X
//	setActiveSubwindow ##;Display/HOST=#/W=(0,0.7,0.3,1);appendimage $ABratio;ModifyGraph mirror=2;ModifyGraph width={Plan,1,bottom,left};modifyphasenew()
//	setActiveSubwindow ##;Display/HOST=#/W=(0,0.7,0.3,1);appendimage $ABratio;ModifyGraph mirror=2;ModifyGraph width={Plan,1,bottom,left};ModifyGraph noLabel=2,axThick=0
//	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$ABratio
//	rq4Scale($scr,65535)
//	if (WaveExists(root:Packages:NewColortable:dvg_LKong3))
//	    ModifyImage $ABratio ctab={-1,1,root:Packages:NewColortable:dvg_LKong3,0}
//	else
//	    ModifyImage $ABratio ctab={-1,1,RedWhiteBlue256,1}
//	endif
//	rq4ContrastStyle($ABratio,"")
//	setActiveSubwindow ##;Display/HOST=#/W=(0.45,0.7,0.75,1);appendimage $ABratioabs;ModifyGraph mirror=2;ModifyImage $ABratioabs ctab= {*,*,VioletOrangeYellow,0};ModifyGraph width={Plan,1,bottom,left};modifyphasetoponew()//ColorScale/C/N=text0/F=0/B=1/A=RC/X=-20.00/Y=0.00 ctab= {*,*,VioletOrangeYellow,0};ModifyGraph nticks=0,noLabel=1;ModifyGraph axThick=2,standoff=0;ColorScale/C/N=text0 frame=0.00//;Label bottom "\\Z16X
//	setActiveSubwindow ##;Display/HOST=#/W=(0.45,0.7,0.75,1);appendimage $ABratioabs;ModifyGraph mirror=2;ModifyImage $ABratioabs ctab= {*,*,VioletOrangeYellow,0};ModifyGraph width={Plan,1,bottom,left};ModifyGraph noLabel=2,axThick=0
//	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$ABratioabs
//	rq4Scale($scr,65535)



//	setActiveSubwindow ##;

//	TextBox/C/N=text0/F=0/A=LT/B=1/X=12/Y=2 "\\Z16\\$WMTEX$  |A_{Q_{A}}|\\$/WMTEX$ [Moving window]"
//	TextBox/C/N=text1/F=0/A=LT/B=1/X=62/Y=2 "\\Z16\\$WMTEX$  |A_{Q_{B}}|\\$/WMTEX$ [Moving window]"
//	TextBox/C/N=text2/F=0/A=LT/B=1/X=16/Y=20.8 "\\Z16\\$WMTEX$  |A_{Q_{A}}|\\$/WMTEX$ [2D lock-in]"
//	TextBox/C/N=text3/F=0/A=LT/B=1/X=66/Y=20.8 "\\Z16\\$WMTEX$  |A_{Q_{B}}|\\$/WMTEX$ [2D lock-in]"

//	TextBox/C/N=text4/F=0/A=LT/B=1/X=13/Y=41 "\\Z16\\$WMTEX$  |A_{Q_{A}}|(r)\\$/WMTEX$ [value Corrt.]"
//	TextBox/C/N=text5/F=0/A=LT/B=1/X=57.5/Y=41 "\\Z16\\$WMTEX$  |A_{Q_{B}}|(r)\\$/WMTEX$ [value Corrt.]"

//	TextBox/C/N=text6/F=0/A=LT/B=1/X=21/Y=67.5  "\\Z16\\$WMTEX$  \frac{|A_{Q_{A}}|-|A_{Q_{B}}|}{|A_{Q_{A}}|+|A_{Q_{B}}|}\\$/WMTEX$ "
//	TextBox/C/N=text7/F=0/A=LT/B=1/X=65.5/Y=67.5 "\\Z16\\$WMTEX$  |\frac{|A_{Q_{A}}|-|A_{Q_{B}}|}{|A_{Q_{A}}|+|A_{Q_{B}}|}| $/WMTEX$"

//	TextBox/C/N=text8/F=0/A=LT/B=1/X=31.00/Y=24.00 "\\$WMTEX$ C_{A_{Q_{A}}} \\$/WMTEX$ = "+num2str(A_convert)
//	TextBox/C/N=text9/F=0/A=LT/B=1/X=80.00/Y=24.00 "\\$WMTEX$ C_{A_{Q_{B}}} \\$/WMTEX$ = "+num2str(B_convert)
//	TextBox/C/N=text10/F=0/B=1/A=MB/X=0.00/Y=0.00 "\\Z18 Domain: Imbalance between \\$WMTEX$ |A_{Q_{A}}|,|A_{Q_{B}}| \\$/WMTEX$"

//	wavestats/Q $lockA
//	variable/G colormin_ampabs = V_min
//	variable/G colormax_ampabs = V_max
//	SetVariable setCmin size={100,20},value=colormin_ampabs,proc=SetVarProc_Const2dlockininampabs,limits={-inf,inf,(V_max-V_min)/50},title="C_Min",pos={240,556}
//	SetVariable setCmax size={100,20},value=colormax_ampabs,proc=SetVarProc_Const2dlockininampabs,limits={-inf,inf,(V_max-V_min)/50},title="C_Max",pos={240,572}
//	Button turnoffls3d title="BACK",size={45,18},valueColor=(0,0,0),fColor=(1,65535,33232),pos={520,1},proc=ButtonProc_lsturnoff3d
//	ckfig_child(winname(0,1))
    rq4AmpShow($scr,ind,angle,windowsize)
end

Function SetVarProc_Const2dlockininampabs(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_Const2dlockininampabs","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
//	variable/G colormin_ampabs
//	variable/G colormax_ampabs
//	string/G namefftraw

//	string lockA = namefftraw+"_amp_A_C"
//	string lockB = namefftraw+"_amp_B_C"
//	ModifyImage/W=t2Dlockinampcorrection#G4 $lockA ctab= {colormin_ampabs,colormax_ampabs,VioletOrangeYellow,0}
//	ModifyImage/W=t2Dlockinampcorrection#G5 $lockB ctab= {colormin_ampabs,colormax_ampabs,VioletOrangeYellow,0}
    DFREF old4=GetDataFolderDFR()
    String nm4=rqC4PanelName("t2Dlockinampcorrection",1)
    if (rq4AmpColor($nm4)==0)
        SetWindow t2Dlockinampcorrection userdata(rqRange)="manual"
    else
        rq4AmpButton("range4")
    endif
    SetDataFolder old4
End


Function Correct2Dlockinamp(scr,angle,windowsize)
	wave scr
	variable angle
	variable windowsize

	// Standalone dialog supplies a single direction and period.
	return rq4CalibratePair(scr,angle,windowsize,angle-90,windowsize)
End

Function rq4CalibratePair(scr,angle,windowsize,angleB,windowB)
	Wave scr
	Variable angle,windowsize,angleB,windowB
	String ampabs_LH = "ampabs_LH"

	//** QA
		variable angleA = angle
		getabsamp(scr,angleA,windowsize)
		wave ampabs_LHw = $ampabs_LH
		duplicate/o ampabs_LHw ampabs_QA
		variable QA_absamp_mean = mean(ampabs_QA)/2

	//** QB
//		variable angleB = angle-90
//		getabsamp(scr,angleB,windowsize)
		getabsamp(scr,angleB,windowB)
		wave ampabs_LHw = $ampabs_LH
		duplicate/o ampabs_LHw ampabs_QB
		variable QB_absamp_mean = mean(ampabs_QB)/2

	gethistgram_absamp("ampabs_QA")
	gethistgram_absamp("ampabs_QB")

	string lockinphaseA = nameofwave(scr)+"_amp_A"
	string lockinphaseB = nameofwave(scr)+"_amp_B"
	gethistgram_absamp(lockinphaseA)
	gethistgram_absamp(lockinphaseB)

	wave lockinphaseAw = $lockinphaseA
	wave lockinphaseBw = $lockinphaseB

	string lockA = lockinphaseA+"_C"
	string lockB = lockinphaseB+"_C"
//	variable/G A_convert = (QA_absamp_mean/mean(lockinphaseAw))
//	variable/G B_convert = (QB_absamp_mean/mean(lockinphaseBw))
	WaveStats/Q/M=1 lockinphaseAw
	Variable meanA4=V_avg
	WaveStats/Q/M=1 lockinphaseBw
	Variable meanB4=V_avg
	if (numtype(meanA4) || numtype(meanB4) || meanA4<=0 || meanB4<=0)
		Abort "Correct Amp needs a positive finite mean in both lock-in maps."
	endif
	Variable/G A_convert=QA_absamp_mean/meanA4
	Variable/G B_convert=QB_absamp_mean/meanB4

	duplicate/o lockinphaseAw $lockA
	duplicate/o lockinphaseBw $lockB
	wave lockAw = $lockA
	wave lockBw = $lockB

	//lockAw *= A_convert
	//lockBw *= B_convert

	variable ave_convert = (A_convert+B_convert)/2
	lockAw *= ave_convert
	lockBw *= ave_convert

	string ABratio = nameofwave(scr)+"_ABRatio"
	string ABratioabs = nameofwave(scr)+"_ABRabs"
	duplicate/o lockAw $ABratio
	duplicate/o lockAw $ABratioabs
	wave ABratiow = $ABratio
	wave ABratioabsw = $ABratioabs
	ABratiow = (lockAw - lockBw)/(lockAw + lockBw)
	ABratioabsw = abs(ABratiow)
	SetScale d,0,0,"",ABratiow,ABratioabsw
end


Function gethistgram_absamp(name)
	string name
	string histn = "Hist_"+name
	make/o/N=1000 $histn
	wavestats/Q $name
	variable Vmax = V_max
	Variable Vmin = V_min
//	variable mdian = median($name)
//	Histogram/B={(mdian-(Vmax-Vmin)/2),(V_max-V_min)/1000,1000} $name,$histn
//	duplicate/o $histn fithttemp
//	CurveFit/Q gauss, $histn/D=fithttemp
//	killwaves fithttemp
//	string W_coef="W_coef"
//	wave W_coefw = $W_coef
//	variable coverratio //(0,1]
//	coverratio = (2*5*W_coefw[3])/(Vmax-Vmin)
//	Histogram/B={(mdian-coverratio*(Vmax-Vmin)/2),coverratio*(V_max-V_min)/200,200} $name,$histn
	// These distributions need not be Gaussian. Show the entire finite range.
	if (V_npnts<1 || numtype(Vmax) || numtype(Vmin))
		Abort "Correct Amp found no finite amplitudes."
	endif
	Variable coverratio=1,span4=Vmax-Vmin
	if (span4==0)
		span4=max(abs(Vmax),1)*0.01
		Vmin-=span4/2
	endif
	Histogram/B={Vmin,span4*1.000001/200,200} $name,$histn

	wave histnw = $histn
	variable sumhis=sum($histn)
	histnw/=sumhis
	histnw*=100

	//dichis($histn)
	//CurveFit/Q gauss, $histn/D//=fithttemp
	//TextBox/C/N=text0 "X0 = "+num2str(W_coefw[2])+"\rσ = "+num2str(W_coefw[3]/sqrt(2))+"\rFWHM = "+num2str(2*sqrt(ln(2))*W_coefw[3])

	Return coverratio
end

////////////////////////////////////////////////////////////////////////
//** Moving window Procedure to extract correct amplitude
////////////////////////////////////////////////////////////////////////
Function getabsamp(scr,angle,windowsize)
	wave scr
	variable angle
	variable windowsize

	//** Make Temp 3D wave
		//(The reason owing to I adopt from a 3D wave procedure, and too lazy to reduce the dimension)
//		string temp3d = nameofWave(scr)+"_3dtemp"
//		make/N=(dimsize(scr,0),dimsize(scr,1),1)/o $temp3d
//		setscale/p x,dimoffset(scr,0),dimdelta(scr,0),"",$temp3d
//		setscale/p y,dimoffset(scr,1),dimdelta(scr,1),"",$temp3d
//		wave temp3dw = $temp3d
//		temp3dw[][][0] = scr[p][q]

		//%% temp3d == mat3dn_cons
		//%% angle == angle_3dplot
		//%% Zn_cons == 2

	//** Given angle, get X and Y offset range, limits={addY_3dplot_L,addY_3dplot_H,1}
//		duplicate/o findrangeforangle_LH(nameofwave(temp3dw),angle,2) absamp_rotateYlimits
//		variable addY_3dplot_H = absamp_rotateYlimits[1]
//		variable addY_3dplot_L = absamp_rotateYlimits[0]

		//duplicate/o findrangeforangle_LV(nameofwave(temp3dw),angle,2) absamp_rotateXlimits
		//variable addX_3dplot_H  =  absamp_rotateXlimits[1]
		//variable addX_3dplot_L  =  absamp_rotateXlimits[0]


	//** Quantity
//		variable winnum,i,j,dif
//		make/n=0/o ampabs_LH
		//make/n=0/o ampabs_LV

	//** For H linecut (The line along angle direction)
//		string linecutH_absamp="linecutH_absamp"
//		variable addY
//		addY = addY_3dplot_L
//		do
//			anglelinecutH_absamp(temp3d,angle,2,addY)
//			wave linecutH_absampw = $linecutH_absamp

//			winnum = round(windowsize/dimdelta(linecutH_absampw,1))

//			i=0
//			do
//				make/N=(winnum)/o windiwLH_absamp
				//windiwLH_absamp =0.23
				//** make window wave
//				j=0
//				do
//					if(i+j > dimsize(linecutH_absampw,1)-1)
//						windiwLH_absamp[j] = nan
//					else
//						windiwLH_absamp[j] = linecutH_absampw[0][i+j]
//					endif
//					j+=1
//				while (j<winnum)


//				wavestats/Q windiwLH_absamp
//				dif = abs(V_max-V_min)
//				InsertPoints dimsize(ampabs_LH,0),1, ampabs_LH
//				ampabs_LH[dimsize(ampabs_LH,0)-1] = dif

//				i+=1
//			while(i < dimsize(linecutH_absampw,1))//-winnum)
//			addY+=1
//		while(addY<addY_3dplot_H+1)
//		removezerop(ampabs_LH)
		//print  "The amplitude along LH direction is " +num2str(mean(ampabs_LH)/2)
		//print  "The amplitude along LH direction is " +num2str(meanexceptzero(ampabs_LH)/2)

//	killwaves temp3dw windiwLH_absamp absamp_rotateYlimits
	// Project the physical direction into pixel coordinates. Step along its
	// larger component so the transverse slope stays in [-1,1], even at 90 deg.
	Variable dx4=DimDelta(scr,0),dy4=DimDelta(scr,1)
	if (numtype(angle) || numtype(windowsize) || windowsize<=0 || !dx4 || !dy4)
		Abort "Correct Amp needs a valid Q, window size and pixel spacing."
	endif
	Variable vx4=cos(angle*pi/180)/dx4,vy4=sin(angle*pi/180)/dy4
	Variable swap4=abs(vy4)>abs(vx4)*(1+1e-12)
	Variable slope4=swap4 ? vx4/vy4 : vy4/vx4
	Variable nx4=DimSize(scr,swap4),ny4=DimSize(scr,1-swap4)
	Variable step4=sqrt(DimDelta(scr,swap4)^2+(slope4*DimDelta(scr,1-swap4))^2)
	Variable winnum=min(nx4,round(windowsize/step4))
	if (numtype(winnum) || winnum<2 || ny4<1)
		Abort "Correct Amp needs at least two samples per window. Check Q and the image resolution."
	endif

	// Each pixel starts at most one window. Preserve truncated edge windows
	// and the nonzero peak-to-peak estimator, dropping empty or invalid ranges.
	Make/FREE/D/N=(nx4) shift4
	shift4=round(slope4*(p-round(nx4/2)))
	WaveStats/Q/M=1 shift4
	Variable lo4=-V_max,hi4=ny4-1-V_min
	Make/FREE/N=(nx4) line4
	Make/O/N=(nx4*ny4) ampabs_LH
	Variable row4,i,j4,count4=0,dif
	for (row4=lo4;row4<=hi4;row4+=1)
		for (i=0;i<nx4;i+=1)
			j4=shift4[i]+row4
			if (j4<0 || j4>=ny4)
				line4[i]=NaN
			elseif (swap4)
				line4[i]=scr[j4][i]
			else
				line4[i]=scr[i][j4]
			endif
		endfor
		for (i=0;i<nx4-1;i+=1)
			if (numtype(line4[i]))
				continue
			endif
			WaveStats/Q/M=1/R=[i,min(i+winnum-1,nx4-1)] line4
			dif=V_max-V_min
			if (V_npnts>=2 && numtype(dif)==0 && dif>0)
				ampabs_LH[count4]=dif
				count4+=1
			endif
		endfor
	endfor
	Redimension/N=(count4) ampabs_LH
	if (count4==0)
		Abort "Correct Amp found no finite nonzero windows. Check the image, Q and window size."
	endif
end

Function meanexceptzero(name)
	wave name
	variable i,count,sumn,meann
	i=0
	count =0
	sumn=0
	do
		if (name[i] == 0)
		else
			sumn+=name[i]
			count+=1
		endif
		i+=1
	while (i<dimsize(name,0))
	meann = sumn/count
	return meann
end

Function removezerop(name)
	wave name
	variable i
	i=0

	make/n=0/o nametempremove0
	do
		if (name[i] == 0)
		else
			InsertPoints dimsize(nametempremove0,0),1, nametempremove0
			nametempremove0[dimsize(nametempremove0,0)-1] = name[i]

		endif
		i+=1
	while (i<dimsize(name,0))

	duplicate/o nametempremove0 $nameofwave(name)
	killwaves nametempremove0
end

Function anglelinecutH_absamp(mat,angle,Zn,addY)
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
		duplicate/o $linecutH linecutH_absamp
		killwaves $linecutH
end

Function anglelinecutV_absamp(mat,angle,Zn,addX)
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

		duplicate/o $linecutV linecutV_absamp
		killwaves $linecutV
end

Function SetVarProc_Const2dlockinftd2(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
    DFREF oldDF4=GetDataFolderDFR()
    String srcName4=rqC4PanelName("TwoDlockinInteractiveMultiWin",1)
    try
	RQL_Event("control","SetVarProc_Const2dlockinftd2","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29

	Variable/G doLFcorrect
	variable/G avedia_lckiftd

//	string/G namefftraw
//	string 	outputLF = "LF_"+namefftraw

//		variable qx1
//		variable qy1
//		variable qx2
//		variable qy2
//		variable tpi = 2*pi
//		string cpicka = namefftraw+"_QA"
//		string cpickb = namefftraw+"_QB"
//		wave cpickaw = $cpicka
//		wave cpickbw = $cpickb

//		qx1 = cpickaw[0]*tpi
//		qy1 = cpickaw[1]*tpi
//		qx2 = cpickbw[0]*tpi
//		qy2 = cpickbw[1]*tpi
    String outputLF="LF_"+srcName4
    NVAR qax_lckiftd,qay_lckiftd,qbx_lckiftd,qby_lckiftd


	if (doLFcorrect == 1)
//		LF(namefftraw,qx1,qy1,qx2,qy2,avedia_lckiftd,1,1,1)
        LF(srcName4,2*pi*qax_lckiftd,2*pi*qay_lckiftd,2*pi*qbx_lckiftd,2*pi*qby_lckiftd,avedia_lckiftd,1,1,1)
		di($outputLF)
//		modifygraph width=500,height=500
        rq4Plan($outputLF,500)
	endif
        AbortOnRTE
    catch
        Variable err4=GetRTError(1)
        SetDataFolder oldDF4
        Abort "C4 update failed. Check the image and Q selection."
    endtry
    SetDataFolder oldDF4
end

//******************************************************************************************************
//******************************************************************************************************
//## STRAIN ANALYSIS
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************
Function ButtonProc_Strainanalysisc(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Strainanalysisc","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "Strainanalysisc()"
end
Proc Strainanalysisc(uxt,uyt,order,mothername,selqmode)
	string uxt = namefftraw+"_ux"
	string uyt = namefftraw+"_uy"
	variable order = 2
	string mothername = namefftraw
	variable selqmode = 2
	prompt uxt,"name of the displacement matrix ux"
	prompt uyt,"name of the displacement matrix uy"
	prompt order,"Polynimal order for BKremove"
	prompt mothername,"name of the topography"
	prompt selqmode,"Which Q?",popup,"Global;Just Fitted"
	RQL_Event("args","Strainanalysisc","uxt="+RQL_S(uxt) + ", " + "uyt="+RQL_S(uyt) + ", " + "order="+RQL_N(order) + ", " + "mothername="+RQL_S(mothername) + ", " + "selqmode="+RQL_N(selqmode),1) // RQL29


		//** Get Q1
		variable qx1
		variable qy1

		string/G namefftraw
		string cpicka
		if (selqmode == 2) // just fitted when do lauch
			cpicka = namefftraw+"_QA"
		endif
		if (selqmode == 1) // Global Q saved
			cpicka = "GlobalQA"
		endif
		qx1 = $cpicka[0]*2*pi
		qy1 = $cpicka[1]*2*pi

	//** Lattice angle get
		//# Se-Se lattice on topo
			variable theta = atan2(qy1,qx1)*180/pi // extract from the QA [Launch the FFT engineering or Global saved value]
			variable/G theta_lattice = theta


	//prompt frame2ornot,"Calculate the 45˚ frame",popup,"No,Yes"

	Strainanalysis($uxt,$uyt,order,mothername,selqmode,1,theta)

	// Leveled raw displacement matrix
		string ulevelx = uxt + "_level"
		string ulevely = uyt + "_level"


	// Displacement matrix projected to Se-Se lattice
		string uthetax = ulevelx+"_theta"
		string uthetay = ulevely+"_theta"


	// Displacement matrix projected to Fe-Fe lattice
		string uthetax45 = ulevelx+"_theta45"
		string uthetay45 = ulevely+"_theta45"


	//** Strain matrix along Se-Se (x/y) or Fe-Fe (a/b)
		String elpxx, elpxy, elpyx, elpyy, elpaa, elpab, elpba, elpbb
		elpxx = mothername+"_elpson_xx"
		elpxy = mothername+"_elpson_xy"
		elpyx = mothername+"_elpson_yx"
		elpyy = mothername+"_elpson_yy"
		elpaa = mothername+"_elpson_aa"
		elpab = mothername+"_elpson_ab"
		elpba = mothername+"_elpson_ba"
		elpbb = mothername+"_elpson_bb"


		string xB1g,xA1g, aB1g, aA1g
		xB1g = mothername+"_x_B1g"
		xA1g = mothername+"_x_A1g"
		aB1g = mothername+"_a_B1g"
		aA1g = mothername+"_a_A1g"


	variable x1,x2,y1,y2
	x1=dimoffset($uxt,0)
	x2=dimoffset($uxt,0)+dimdelta($uxt,0)*(dimsize($uxt,0)-1)
	y1=dimoffset($uxt,1)
	y2=dimoffset($uxt,1)+dimdelta($uxt,1)*(dimsize($uxt,1)-1)


	//ColorScale/C/N=text0 notation=1,lblLatPos=-62,lblMargin=66,lblRot=90;ColorScale/C/N=text0 "(%)"

	Display/N=StrainanalysismultiWin;modifygraph width=1450,height=900

		//Row #1
		Display/HOST=#/W=(0,0.05,0.16,0.3)
		appendimage $elpxx;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$  \\epsilon_{xx} = \\partial[\\delta u_{x}(r)]/\\partial x\\$/WMTEX$"
		mdg_strain1(74,1)
		SetAxis bottom x1,x2;SetAxis left y1,y2
		ColorScale/C/N=text0 notation=1

		setActiveSubwindow ##;//Display/HOST=#/W=(0.25,0.05,0.5,0.38);
		Display/HOST=#/W=(0.16,0.05,0.32,0.3);
		appendimage $uthetax;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$ \\delta u_{x}(r) \\$/WMTEX$: Se-Se (\\$WMTEX$ x/y \\$/WMTEX$)"
		mdg_strain1(97,0)
		SetAxis bottom x1,x2;SetAxis left y1,y2

		setActiveSubwindow ##;//Display/HOST=#/W=(0.5,0.05,0.75,0.38);
		Display/HOST=#/W=(0.32,0.05,0.48,0.3);
		appendimage $uxt;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$ \\ u_{L_{X}}(r) \\$/WMTEX$: Image (\\$WMTEX$ L_{X}/L_{Y} \\$/WMTEX$)"
		mdg_strain1(105,0)
		SetAxis bottom x1,x2;SetAxis left y1,y2

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.48,0.05,0.64,0.3);
		appendimage $ulevelx;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$ \\ \\delta u_{L_{X}}(r) \\$/WMTEX$: Image (\\$WMTEX$ L_{X}/L_{Y} \\$/WMTEX$)"
		mdg_strain1(105,0)
		SetAxis bottom x1,x2;SetAxis left y1,y2


		setActiveSubwindow ##;
		Display/HOST=#/W=(0.64,0.05,0.8,0.3);
		appendimage $uthetax45;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$ \\delta u_{a}(r) \\$/WMTEX$: Fe-Fe (\\$WMTEX$ a/b \\$/WMTEX$)"
		mdg_strain1(97,0)
		SetAxis bottom x1,x2;SetAxis left y1,y2

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.8,0.05,0.96,0.3);
		appendimage $elpaa;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$  \\epsilon_{aa} = \\partial[\\delta u_{a}(r)]/\\partial a\\$/WMTEX$"
		mdg_strain1(74,1)
		SetAxis bottom x1,x2;SetAxis left y1,y2
		ColorScale/C/N=text0 notation=1


		//Row #2
		setActiveSubwindow ##;
		Display/HOST=#/W=(0,0.28,0.16,0.53)
		appendimage $elpyy;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$  \\epsilon_{yy} = \\partial[\\delta u_{y}(r)]/\\partial y\\$/WMTEX$"
		mdg_strain1(74,1)
		SetAxis bottom x1,x2;SetAxis left y1,y2
		ColorScale/C/N=text0 notation=1

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.16,0.28,0.32,0.53);
		appendimage $uthetay;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$ \\delta u_{y}(r) \\$/WMTEX$: Se-Se (\\$WMTEX$ x/y \\$/WMTEX$)"
		mdg_strain1(97,0)
		SetAxis bottom x1,x2;SetAxis left y1,y2

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.32,0.28,0.48,0.53);
		appendimage $uyt;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$ \\ u_{L_{Y}}(r) \\$/WMTEX$: Image (\\$WMTEX$ L_{X}/L_{Y} \\$/WMTEX$)"
		mdg_strain1(105,0)
		SetAxis bottom x1,x2;SetAxis left y1,y2


		setActiveSubwindow ##;
		Display/HOST=#/W=(0.48,0.28,0.64,0.53);
		appendimage $ulevely;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$ \\ \\delta u_{L_{Y}}(r) \\$/WMTEX$: Image (\\$WMTEX$ L_{X}/L_{Y} \\$/WMTEX$)"
		mdg_strain1(105,0)
		SetAxis bottom x1,x2;SetAxis left y1,y2

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.64,0.28,0.8,0.53);
		appendimage $uthetay45;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$ \\delta u_{b}(r) \\$/WMTEX$: Fe-Fe (\\$WMTEX$ a/b \\$/WMTEX$)"
		mdg_strain1(97,0)
		SetAxis bottom x1,x2;SetAxis left y1,y2

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.8,0.28,0.96,0.53);
		appendimage $elpbb;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$  \\epsilon_{bb} = \\partial[\\delta u_{b}(r)]/\\partial b\\$/WMTEX$"
		mdg_strain1(74,1)
		SetAxis bottom x1,x2;SetAxis left y1,y2
		ColorScale/C/N=text0 notation=1


		//Row #3
		setActiveSubwindow ##;
		Display/HOST=#/W=(0,0.51,0.16,0.76)
		appendimage $elpxy;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-13 "\\Z12\\$WMTEX$  \\epsilon_{xy} = \\frac{1}{2}\\left\{ \\frac{\\partial [\delta u_{x}(r)]}{\\partial y} + \\frac{\\partial [\delta u_{y}(r)]}{\\partial x}       \\right\} \\$/WMTEX$: \\$WMTEX$ B_{2g}^{Se} \\$/WMTEX$"
		mdg_strain1(21,1)
		SetAxis bottom x1,x2;SetAxis left y1,y2
		ColorScale/C/N=text0 notation=1

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.16,0.51,0.32,0.76);
		appendimage $xB1g;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$   U_{Se} =   \\frac{1}{2}(\\epsilon_{xx}-\\epsilon_{yy}) \\$/WMTEX$: \\$WMTEX$ B^{Se}_{1g} \\$/WMTEX$"
		mdg_strain1(24,1)
		SetAxis bottom x1,x2;SetAxis left y1,y2
		ColorScale/C/N=text0 notation=1

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.32,0.51,0.48,0.76);
		appendimage $xA1g;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$   C_{Se} =   \\frac{1}{2}(\\epsilon_{xx}+\\epsilon_{yy}) \\$/WMTEX$: \\$WMTEX$ A^{Se}_{1g} \\$/WMTEX$"
		mdg_strain1(19,1)
		SetAxis bottom x1,x2;SetAxis left y1,y2
		ColorScale/C/N=text0 notation=1

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.48,0.51,0.64,0.76);
		appendimage $aA1g;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$   C_{Fe} =   \\frac{1}{2}(\\epsilon_{aa}+\\epsilon_{bb}) \\$/WMTEX$: \\$WMTEX$ A^{Fe}_{1g} \\$/WMTEX$"
		mdg_strain1(19,1)
		SetAxis bottom x1,x2;SetAxis left y1,y2
		ColorScale/C/N=text0 notation=1

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.64,0.51,0.8,0.76);
		appendimage $aB1g;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$   U_{Fe} =   \\frac{1}{2}(\\epsilon_{aa}-\\epsilon_{bb}) \\$/WMTEX$: \\$WMTEX$ B^{Fe}_{1g} \\$/WMTEX$"
		mdg_strain1(21,1)
		SetAxis bottom x1,x2;SetAxis left y1,y2
		ColorScale/C/N=text0 notation=1

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.8,0.51,0.96,0.76);
		appendimage $elpab;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-13 "\\Z12\\$WMTEX$  \\epsilon_{ab} = \\frac{1}{2}\\left\{ \\frac{\\partial [\delta u_{a}(r)]}{\\partial b} + \\frac{\\partial [\delta u_{b}(r)]}{\\partial a}       \\right\} \\$/WMTEX$: \\$WMTEX$ B_{2g}^{Fe} \\$/WMTEX$"
		mdg_strain1(24,1)
		SetAxis bottom x1,x2;SetAxis left y1,y2
		ColorScale/C/N=text0 notation=1


		string dxy, dx2my2, dx2py2
		dxy = mothername+"_B2g_angle"
		dx2my2 = mothername+"_B1g_angle"
		dx2py2 = mothername+"_A1g_angle"
		make/n=90/o $dxy,$dx2my2,$dx2py2
		setscale/i x, 0.5-theta_lattice,89.5-theta_lattice,"",$dxy,$dx2my2,$dx2py2

		//Row #4
		setActiveSubwindow ##;
		Display/HOST=#/W=(0,0.74,0.32,0.99)
		appendtograph $dxy,$dx2my2,$dx2py2
		ModifyGraph manTick(bottom)={0,45,0,0},manMinor(bottom)={0,50}
		ModifyGraph grid(bottom)=2,gridHair(bottom)=1
		ModifyGraph mode=4,marker=8,msize=6,mrkThick=3,rgb($dxy)=(0,0,65535),rgb($dx2py2)=(0,0,0),mirror=2
		TextBox/C/N=text0/J/F=0/A=MT/X=0.00/Y=0.00 "\\Z12\r \\K(0,0,65535)\\$WMTEX$ \\left|\\epsilon(B_{2g})\\right|_{max}\\$/WMTEX$: \\$WMTEX$ d_{xy} \\$/WMTEX$";DelayUpdate
		AppendText/N=text0 " \\K(65535,0,0)\\$WMTEX$ \\left|\\epsilon(B_{1g})\\right|_{max}\\$/WMTEX$: \\$WMTEX$ d_{x^{2}-y^{2}} \\$/WMTEX$";DelayUpdate
		AppendText/N=text0 "\\K(0,0,0) \\$WMTEX$ \\left|\\epsilon(A_{1g})\\right|_{max}\\$/WMTEX$: \\$WMTEX$ s_{x^{2}+y^{2}} \\$/WMTEX$"
		Label bottom "\\Z12\\$WMTEX$ \\theta-\\theta_{Se-Se} \\$/WMTEX$ (º)"

		make/o/n=2 indicator_strainana
		variable t1,t2,t3,b1,b2,b3
		wavestats/Q $dxy
		t1 = V_max
		b1 = V_min
		wavestats/Q $dx2my2
		t2 = V_max
		b2 = V_min
		wavestats/Q $dx2py2
		t3 = V_max
		b3 = V_min
		variable t,b
		t = max(t1,t2,t3,b1,b2,b3)
		b = min(t1,t2,t3,b1,b2,b3)
		setscale/i x, t,b,"",indicator_strainana
		indicator_strainana = theta-theta
		Appendtograph/VERT indicator_strainana
		ModifyGraph lstyle(indicator_strainana)=9,lsize(indicator_strainana)=3,rgb(indicator_strainana)=(1,52428,26586)

		//setActiveSubwindow ##;
		//Display/HOST=#/W=(0.16,0.74,0.32,0.99);

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.32,0.74,0.48,0.99);
		TextBox/C/N=text0/F=0/A=MC/X=10.00/Y=0.00 "\\Z16\\$WMTEX$ A_{1g}^{Se} = A_{1g}^{Fe}   \\$/WMTEX$\r\r\\$WMTEX$ B_{1g}^{Se} = B_{2g}^{Fe}   \\$/WMTEX$\r";DelayUpdate
		AppendText "\\$WMTEX$ B_{2g}^{Se} = -B_{1g}^{Fe}   \\$/WMTEX$"


		//setActiveSubwindow ##;
		//Display/HOST=#/W=(0.48,0.74,0.64,0.99);

		setActiveSubwindow ##;
		Display/HOST=#/W=(0.64,0.74,0.8,0.99);
		appendimage $mothername;ModifyGraph width={Plan,1,bottom,left},noLabel=2,axThick=0;
		TextBox/C/N=text1/F=0/A=MT/X=0.00/Y=-10 "\\Z12\\$WMTEX$  T(r) \\$/WMTEX$"
		mdg_strain1(105,0)
		SetAxis bottom x1,x2;SetAxis left y1,y2
		ColorScale/C/N=text0 notation=1
		ModifyGraph mirror=2,nticks=0,axThick=3,noLabel=0
		Label left "\\Z14\\$WMTEX$ L_{Y} \\$/WMTEX$ (Image axis)"
		Label bottom "\\Z14\\$WMTEX$ L_{X} \\$/WMTEX$ (Image axis)"


		//setActiveSubwindow ##;
		//Display/HOST=#/W=(0.8,0.74,0.96,0.99);

		setActiveSubwindow ##;
		SetDrawEnv xcoord= axrel,ycoord= axrel,fillpat= 0,linethick= 3.00;DrawRect 0.346,0.041,0.508,0.497

		Drawarrow(0.89,0.9,theta_lattice,0.05)

		variable/G frame2ornot_strainana = 1
		variable/G order_strainaan = order
		variable/G selqmode_strainaan = selqmode
		variable/G theta_strainaan = theta_lattice
		initialcontrolforstrainan()
end

Function initialcontrolforstrainan()
	variable/G frame2ornot_strainana
	variable/G order_strainaan
	variable/G selqmode_strainaan
	variable/G theta_strainaan

	SetVariable setvar1 win=StrainanalysismultiWin,size={125,20},value=order_strainaan,proc=SetVarProc_Constsrain,limits={0,10,1},title="Order of Polynomial"
	SetVariable setvar2 win=StrainanalysismultiWin,size={100,20},value=frame2ornot_strainana,proc=SetVarProc_Constsrain,limits={0,1,1},title="Fe-Fe Frame?"
	popupmenu setvar3 win=StrainanalysismultiWin,size={100,20},proc=PopMenuProc_Constsrain,title="Q mode",value="Global;Just Fitted",mode=2
	SetVariable setvar4 win=StrainanalysismultiWin,size={100,20},value=theta_strainaan,proc=SetVarProc_Constsrain,limits={-45,145,2},title="θ(˚)"
	Button setvar5 win=StrainanalysismultiWin, title="Caculate ε(θ)",fSize=10,proc=ButtonProc_Strain_anglec,pos={340,860},size={100,20}
	Button setvar6 win=StrainanalysismultiWin, title="θ = θ(Se-Se)",fSize=10,proc=ButtonProc_StrainFTtheta,size={80,15},pos={390,16}
	Button turnoffls3d title="BACK",valueColor=(0,0,0),fColor=(1,65535,33232),proc=ButtonProc_lsturnoff3d,pos={1400,1},size={45,18}

	variable/G avedia_LF

	SetVariable setvar0 win = StrainanalysismultiWin, title="W",help={"W is the circle diameter. The real-space Gaussian FWHM is W/pi in axis units."},size={110,20},value=avedia_LF,proc=SetVarProc_ConstLFstrain,pos={775,680}


	SetVariable setvar1 pos={2,1}
	SetVariable setvar2 pos={137,1}
	PopupMenu setvar3 pos={247,1}
	SetVariable setvar4 pos={387,1}
end

Function SetVarProc_ConstLFstrain(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_ConstLFstrain","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	execute "LawlerFujita2()"
	setActiveSubwindow ##;
	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)

	string/G namefftraw
	variable/G order_strainaan
	variable/G selqmode_strainaan
	variable/G frame2ornot_strainana
	variable/G theta_strainaan

	string uxt = namefftraw+"_ux"
	string uyt = namefftraw+"_uy"
	drawAction/W=StrainanalysismultiWin delete
	SetDrawEnv xcoord= axrel,ycoord= axrel,fillpat= 0,linethick= 3.00;DrawRect 0.346,0.041,0.508,0.497
	Drawarrow(0.89,0.9,theta_strainaan,0.05)
	Strainanalysis($uxt,$uyt,order_strainaan,namefftraw,selqmode_strainaan,frame2ornot_strainana,theta_strainaan)

	mdg_strain2(74,1,0)
	mdg_strain2(97,0,1)
	mdg_strain2(105,0,2)
	mdg_strain2(105,0,3)

	mdg_strain2(74,1,6)
	mdg_strain2(97,0,7)
	mdg_strain2(105,0,8)
	mdg_strain2(105,0,9)

	mdg_strain2(21,1,12)
	mdg_strain2(24,1,13)
	mdg_strain2(19,1,14)

	If (frame2ornot_strainana == 0)
	else
		mdg_strain2(97,0,4)
		mdg_strain2(74,1,5)
		mdg_strain2(97,0,10)
		mdg_strain2(74,1,11)
		mdg_strain2(19,1,15)
		mdg_strain2(21,1,16)
		mdg_strain2(24,1,17)
	endif

	string ulevelx = uxt+"_level"
	string ulevely = uyt+"_level"
	string uthetax45 = ulevelx+"_theta45"
	string uthetay45 =ulevely+"_theta45"
	wave uthetax45w = $uthetax45
	wave uthetay45w = $uthetay45

	String elpaa, elpab, elpba, elpbb, aB1g, aA1g
	elpaa = namefftraw+"_elpson_aa"
	wave elpaaw = $elpaa
	elpab = namefftraw+"_elpson_ab"
	wave elpabw = $elpab
	elpba = namefftraw+"_elpson_ba"
	wave elpbaw = $elpba
	elpbb = namefftraw+"_elpson_bb"
	wave elpbbw = $elpbb
	aB1g = namefftraw+"_a_B1g"
	wave aB1gw = $aB1g
	aA1g = namefftraw+"_a_A1g"
	wave aA1gw = $aA1g
	if (frame2ornot_strainana == 0)
		elpaaw = nan
		elpabw = nan
		elpbaw = nan
		elpbbw = nan
		aB1gw = nan
		aA1gw = nan
		uthetax45w = nan
		uthetay45w = nan
	endif

	string dxy, dx2my2, dx2py2
		dxy = namefftraw+"_B2g_angle"
		dx2my2 = namefftraw+"_B1g_angle"
		dx2py2 = namefftraw+"_A1g_angle"
	make/o/n=2 indicator_strainana
		variable t1,t2,t3,b1,b2,b3
		wavestats/Q $dxy
		t1 = V_max
		b1 = V_min
		wavestats/Q $dx2my2
		t2 = V_max
		b2 = V_min
		wavestats/Q $dx2py2
		t3 = V_max
		b3 = V_min
		variable t,b
		t = max(t1,t2,t3,b1,b2,b3)
		b = min(t1,t2,t3,b1,b2,b3)
		setscale/i x, t,b,"",indicator_strainana
		variable/G theta_lattice
		indicator_strainana = theta_strainaan-theta_lattice
End

Function ButtonProc_StrainFTtheta(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_StrainFTtheta","ctrlName="+RQL_S(ctrlName),1) // RQL29

	variable/G frame2ornot_strainana
	variable/G order_strainaan
	variable/G selqmode_strainaan
	variable/G theta_strainaan
	variable/G theta_lattice
	RQL_Event("state","ButtonProc_StrainFTtheta","frame2ornot_strainana="+RQL_N(frame2ornot_strainana) + ", " + "order_strainaan="+RQL_N(order_strainaan) + ", " + "selqmode_strainaan="+RQL_N(selqmode_strainaan) + ", " + "theta_strainaan="+RQL_N(theta_strainaan) + ", " + "theta_lattice="+RQL_N(theta_lattice),1) // RQL29
	setActiveSubwindow ##;
	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
	theta_strainaan = theta_lattice
	string/G namefftraw

	RQL_Event("state","ButtonProc_StrainFTtheta","namefftraw="+RQL_S(namefftraw),1) // RQL29
	string uxt = namefftraw+"_ux"
	string uyt = namefftraw+"_uy"

	drawAction/W=StrainanalysismultiWin delete
	SetDrawEnv xcoord= axrel,ycoord= axrel,fillpat= 0,linethick= 3.00;DrawRect 0.346,0.041,0.508,0.497
	Drawarrow(0.89,0.9,theta_strainaan,0.05)
	Strainanalysis($uxt,$uyt,order_strainaan,namefftraw,selqmode_strainaan,frame2ornot_strainana,theta_strainaan)
	mdg_strain2(74,1,0)
	mdg_strain2(97,0,1)
	mdg_strain2(105,0,2)
	mdg_strain2(105,0,3)

	mdg_strain2(74,1,6)
	mdg_strain2(97,0,7)
	mdg_strain2(105,0,8)
	mdg_strain2(105,0,9)

	mdg_strain2(21,1,12)
	mdg_strain2(24,1,13)
	mdg_strain2(19,1,14)

	If (frame2ornot_strainana == 0)
	else
		mdg_strain2(97,0,4)
		mdg_strain2(74,1,5)
		mdg_strain2(97,0,10)
		mdg_strain2(74,1,11)
		mdg_strain2(19,1,15)
		mdg_strain2(21,1,16)
		mdg_strain2(24,1,17)
	endif

	string ulevelx = uxt+"_level"
	string ulevely = uyt+"_level"
	string uthetax45 = ulevelx+"_theta45"
	string uthetay45 =ulevely+"_theta45"
	wave uthetax45w = $uthetax45
	wave uthetay45w = $uthetay45

	String elpaa, elpab, elpba, elpbb, aB1g, aA1g
	elpaa = namefftraw+"_elpson_aa"
	wave elpaaw = $elpaa
	elpab = namefftraw+"_elpson_ab"
	wave elpabw = $elpab
	elpba = namefftraw+"_elpson_ba"
	wave elpbaw = $elpba
	elpbb = namefftraw+"_elpson_bb"
	wave elpbbw = $elpbb
	aB1g = namefftraw+"_a_B1g"
	wave aB1gw = $aB1g
	aA1g = namefftraw+"_a_A1g"
	wave aA1gw = $aA1g
	if (frame2ornot_strainana == 0)
		elpaaw = nan
		elpabw = nan
		elpbaw = nan
		elpbbw = nan
		aB1gw = nan
		aA1gw = nan
		uthetax45w = nan
		uthetay45w = nan
	endif

	string dxy, dx2my2, dx2py2
		dxy = namefftraw+"_B2g_angle"
		dx2my2 = namefftraw+"_B1g_angle"
		dx2py2 = namefftraw+"_A1g_angle"
	make/o/n=2 indicator_strainana
		variable t1,t2,t3,b1,b2,b3
		wavestats/Q $dxy
		t1 = V_max
		b1 = V_min
		wavestats/Q $dx2my2
		t2 = V_max
		b2 = V_min
		wavestats/Q $dx2py2
		t3 = V_max
		b3 = V_min
		variable t,b
		t = max(t1,t2,t3,b1,b2,b3)
		b = min(t1,t2,t3,b1,b2,b3)
		setscale/i x, t,b,"",indicator_strainana
		variable/G theta_lattice
	RQL_Event("state","ButtonProc_StrainFTtheta","theta_lattice="+RQL_N(theta_lattice),1) // RQL29
		indicator_strainana = theta_strainaan-theta_lattice
end

Function PopMenuProc_Constsrain(ctrlName,popNum,popStr) : PopupMenuControl
	String ctrlName
	Variable popNum
	String popStr
	RQL_Event("control","PopMenuProc_Constsrain","ctrlName="+RQL_S(ctrlName) + ", " + "popNum="+RQL_N(popNum) + ", " + "popStr="+RQL_S(popStr),1) // RQL29

	variable/G frame2ornot_strainana
	variable/G order_strainaan
	variable/G selqmode_strainaan
	variable/G theta_strainaan

	string/G namefftraw
	setActiveSubwindow ##;
	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
	selqmode_strainaan = popNum
	string uxt = namefftraw+"_ux"
	string uyt = namefftraw+"_uy"
	drawAction/W=StrainanalysismultiWin delete
	SetDrawEnv xcoord= axrel,ycoord= axrel,fillpat= 0,linethick= 3.00;DrawRect 0.346,0.041,0.508,0.497
	Drawarrow(0.89,0.9,theta_strainaan,0.05)
	Strainanalysis($uxt,$uyt,order_strainaan,namefftraw,selqmode_strainaan,frame2ornot_strainana,theta_strainaan)


	mdg_strain2(74,1,0)
	mdg_strain2(97,0,1)
	mdg_strain2(105,0,2)
	mdg_strain2(105,0,3)

	mdg_strain2(74,1,6)
	mdg_strain2(97,0,7)
	mdg_strain2(105,0,8)
	mdg_strain2(105,0,9)

	mdg_strain2(21,1,12)
	mdg_strain2(24,1,13)
	mdg_strain2(19,1,14)

	If (frame2ornot_strainana == 0)
	else
		mdg_strain2(97,0,4)
		mdg_strain2(74,1,5)
		mdg_strain2(97,0,10)
		mdg_strain2(74,1,11)
		mdg_strain2(19,1,15)
		mdg_strain2(21,1,16)
		mdg_strain2(24,1,17)
	endif

	string ulevelx = uxt+"_level"
	string ulevely = uyt+"_level"
	string uthetax45 = ulevelx+"_theta45"
	string uthetay45 =ulevely+"_theta45"
	wave uthetax45w = $uthetax45
	wave uthetay45w = $uthetay45

	String elpaa, elpab, elpba, elpbb, aB1g, aA1g
	elpaa = namefftraw+"_elpson_aa"
	wave elpaaw = $elpaa
	elpab = namefftraw+"_elpson_ab"
	wave elpabw = $elpab
	elpba = namefftraw+"_elpson_ba"
	wave elpbaw = $elpba
	elpbb = namefftraw+"_elpson_bb"
	wave elpbbw = $elpbb
	aB1g = namefftraw+"_a_B1g"
	wave aB1gw = $aB1g
	aA1g = namefftraw+"_a_A1g"
	wave aA1gw = $aA1g
	if (frame2ornot_strainana == 0)
		elpaaw = nan
		elpabw = nan
		elpbaw = nan
		elpbbw = nan
		aB1gw = nan
		aA1gw = nan
		uthetax45w = nan
		uthetay45w = nan
	endif

	string dxy, dx2my2, dx2py2
		dxy = namefftraw+"_B2g_angle"
		dx2my2 = namefftraw+"_B1g_angle"
		dx2py2 = namefftraw+"_A1g_angle"
	make/o/n=2 indicator_strainana
		variable t1,t2,t3,b1,b2,b3
		wavestats/Q $dxy
		t1 = V_max
		b1 = V_min
		wavestats/Q $dx2my2
		t2 = V_max
		b2 = V_min
		wavestats/Q $dx2py2
		t3 = V_max
		b3 = V_min
		variable t,b
		t = max(t1,t2,t3,b1,b2,b3)
		b = min(t1,t2,t3,b1,b2,b3)
		setscale/i x, t,b,"",indicator_strainana
		variable/G theta_lattice
		indicator_strainana = theta_strainaan-theta_lattice
end

Function SetVarProc_Constsrain(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_Constsrain","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
	string/G namefftraw
	variable/G order_strainaan
	variable/G selqmode_strainaan
	variable/G frame2ornot_strainana
	variable/G theta_strainaan
	setActiveSubwindow ##;
	//** Error message, no stop but Continuing execution
		String msg
		Variable err
		msg=GetErrMessage(GetRTError(0),3);
		err=GetRTError(1)
	string uxt = namefftraw+"_ux"
	string uyt = namefftraw+"_uy"
	drawAction/W=StrainanalysismultiWin delete
	SetDrawEnv xcoord= axrel,ycoord= axrel,fillpat= 0,linethick= 3.00;DrawRect 0.346,0.041,0.508,0.497
	Drawarrow(0.89,0.9,theta_strainaan,0.05)
	Strainanalysis($uxt,$uyt,order_strainaan,namefftraw,selqmode_strainaan,frame2ornot_strainana,theta_strainaan)

	mdg_strain2(74,1,0)
	mdg_strain2(97,0,1)
	mdg_strain2(105,0,2)
	mdg_strain2(105,0,3)

	mdg_strain2(74,1,6)
	mdg_strain2(97,0,7)
	mdg_strain2(105,0,8)
	mdg_strain2(105,0,9)

	mdg_strain2(21,1,12)
	mdg_strain2(24,1,13)
	mdg_strain2(19,1,14)

	If (frame2ornot_strainana == 0)
	else
		mdg_strain2(97,0,4)
		mdg_strain2(74,1,5)
		mdg_strain2(97,0,10)
		mdg_strain2(74,1,11)
		mdg_strain2(19,1,15)
		mdg_strain2(21,1,16)
		mdg_strain2(24,1,17)
	endif

	string ulevelx = uxt+"_level"
	string ulevely = uyt+"_level"
	string uthetax45 = ulevelx+"_theta45"
	string uthetay45 =ulevely+"_theta45"
	wave uthetax45w = $uthetax45
	wave uthetay45w = $uthetay45

	String elpaa, elpab, elpba, elpbb, aB1g, aA1g
	elpaa = namefftraw+"_elpson_aa"
	wave elpaaw = $elpaa
	elpab = namefftraw+"_elpson_ab"
	wave elpabw = $elpab
	elpba = namefftraw+"_elpson_ba"
	wave elpbaw = $elpba
	elpbb = namefftraw+"_elpson_bb"
	wave elpbbw = $elpbb
	aB1g = namefftraw+"_a_B1g"
	wave aB1gw = $aB1g
	aA1g = namefftraw+"_a_A1g"
	wave aA1gw = $aA1g
	if (frame2ornot_strainana == 0)
		elpaaw = nan
		elpabw = nan
		elpbaw = nan
		elpbbw = nan
		aB1gw = nan
		aA1gw = nan
		uthetax45w = nan
		uthetay45w = nan
	endif

	string dxy, dx2my2, dx2py2
		dxy = namefftraw+"_B2g_angle"
		dx2my2 = namefftraw+"_B1g_angle"
		dx2py2 = namefftraw+"_A1g_angle"
	make/o/n=2 indicator_strainana
		variable t1,t2,t3,b1,b2,b3
		wavestats/Q $dxy
		t1 = V_max
		b1 = V_min
		wavestats/Q $dx2my2
		t2 = V_max
		b2 = V_min
		wavestats/Q $dx2py2
		t3 = V_max
		b3 = V_min
		variable t,b
		t = max(t1,t2,t3,b1,b2,b3)
		b = min(t1,t2,t3,b1,b2,b3)
		setscale/i x, t,b,"",indicator_strainana
		variable/G theta_lattice
		indicator_strainana = theta_strainaan-theta_lattice

end

Function mdg_strain2(index,divornot,num)
	variable index
	variable divornot
	variable num //subwindow number

	String wn =winname(0,1)

	string subwinname = wn+"#G"+num2str(num)
	string name = stringfromlist(0,WaveList("*", ";","WIN:"+subwinname))

	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$name

	variable numnew = itemsInList(WaveList("*", ";", "", root:Packages:NewColortable:))
	string topgraphcolor_m2, topgraphcolor
	if(index < numnew)
		topgraphcolor_m2=stringfromList(index,WaveList("*", ";", "", root:Packages:NewColortable:))
		topgraphcolor = "root:Packages:NewColortable:"+topgraphcolor_m2
	else
		topgraphcolor_m2=stringfromList(index-numnew,CtabList())
		topgraphcolor = topgraphcolor_m2
	endif

	string toexecute
	variable vm
	if (divornot == 0)
		toexecute="Modifyimage/w="+subwinname+" "+name+" ctab= {*,*,"+topgraphcolor+",0}"
	else
		wavestats/Q $name
		//vm =max(abs(V_min),abs(V_max))
		vm = (abs(V_min)+abs(V_max))/2
		toexecute="Modifyimage/w="+subwinname+" "+name+" ctab= {"+num2str(-vm)+","+num2str(vm)+","+topgraphcolor+",0}"

	endif
	Execute toexecute
	//print toexecute
end

//******************************************************************************************************
//******************************************************************************************************
//## MAIN FUNCTION
//******************************************************************************************************
//******************************************************************************************************
Function Strainanalysis(ux,uy,order,mothername,selqmode,frame2ornot,theta)
	wave ux // bare displacement matrix Ux
	wave uy // bare displacement matrix Uy
	variable order //polynomial order to remove background
	string mothername //name of the topography
	variable selqmode //prompt sel,"Which Q?",popup,"Global;Just Fitted"
	variable frame2ornot // whether or not calculate the second frame, =1 yes; =0 No
	variable theta //angle of the lattice in topo \degree
	RQL_Event("call","Strainanalysis","ux="+RQL_W(ux) + ", " + "uy="+RQL_W(uy) + ", " + "order="+RQL_N(order) + ", " + "mothername="+RQL_S(mothername) + ", " + "selqmode="+RQL_N(selqmode) + ", " + "frame2ornot="+RQL_N(frame2ornot) + ", " + "theta="+RQL_N(theta),1) // RQL29
	RQL_Input("Strainanalysis",ux) // RQL29
	RQL_Input("Strainanalysis",uy) // RQL29
	//** leveled displacement image (input is the raw displacement matrix)
		umatrixsubbackground(ux,uy,order)
			string ulevelx = nameofwave(ux)+"_level"
			string ulevely = nameofwave(uy)+"_level"
			wave ulevelxw = $ulevelx
			wave ulevelyw = $ulevely


	variable theta45 = -45+theta
	//** Displacement matrix after project to axis at theta (input is leveled displacement matrix)
		//# Project to Se-Se
			projectstrainmatrix(ulevelxw,ulevelyw,theta)
				string uthetax = nameofwave(ulevelxw)+"_theta"
				string uthetay = nameofwave(ulevelyw)+"_theta"
				wave uthetaxw = $uthetax
				wave uthetayw = $uthetay

		//# Project to Fe-Fe
		if (frame2ornot ==1)

			projectstrainmatrix45(ulevelxw,ulevelyw,theta45)
				string uthetax45 = nameofwave(ulevelxw)+"_theta45"
				string uthetay45 = nameofwave(ulevelyw)+"_theta45"
				wave uthetax45w = $uthetax45
				wave uthetay45w = $uthetay45
		endif

	//** Rotation
		//# Rotate Se-Se lattice (x-axis) to image X-axis for ux/uy
			Newrotate_forstrain(nameofwave(uthetaxw),-theta)
				String output_ux = nameofwave(uthetaxw)+"_Rot"
				wave output_uxw = $output_ux
			Newrotate_forstrain(nameofwave(uthetayw),-theta)
				String output_uy = nameofwave(uthetayw)+"_Rot"
				wave output_uyw = $output_uy

		//# Rotate Fe-Fe lattice (a-axis) to image X-axis for ua/ub
		if (frame2ornot ==1)
			Newrotate_forstrain(nameofwave(uthetax45w),-theta45)
				String output_ua = nameofwave(uthetax45w)+"_Rot"
				wave output_uaw = $output_ua
			Newrotate_forstrain(nameofwave(uthetay45w),-theta45)
				String output_ub = nameofwave(uthetay45w)+"_Rot"
				wave output_ubw = $output_ub
		endif

	//** Calculate Strain
		//# derivative for ux matrix along x-axis and y-axis
			differentiatealongx(output_uxw)
				string elpsionxx = nameofwave(output_uxw)+"_epxx"
				string elpsionxy = nameofwave(output_uxw)+"_epxy"
				wave elpsionxxw = $elpsionxx
				wave elpsionxyw = $elpsionxy
		//# derivative for uy matrix along x-axis and y-axis
			differentiatealongy(output_uyw)
				string elpsionyx = nameofwave(output_uyw)+"_epyx"
				string elpsionyy = nameofwave(output_uyw)+"_epyy"
				wave elpsionyxw = $elpsionyx
				wave elpsionyyw = $elpsionyy

		if (frame2ornot ==1)
		//# derivative for ua matrix along a-axis and b-axis
			differentiatealonga(output_uaw)
				string elpsionaa = nameofwave(output_uaw)+"_epaa"
				string elpsionab = nameofwave(output_uaw)+"_epab"
				wave elpsionaaw = $elpsionaa
				wave elpsionabw = $elpsionab
		//# derivative for ub matrix along a-axis and b-axis
			differentiatealongb(output_ubw)
				string elpsionba = nameofwave(output_ubw)+"_epba"
				string elpsionbb = nameofwave(output_ubw)+"_epbb"
				wave elpsionbaw = $elpsionba
				wave elpsionbbw = $elpsionbb
		endif


	//** Rotate Back
		//# Rotate Se-Se lattice strain elpson_xx back
			Newrotate_forstrainback(nameofwave(elpsionxxw),theta)
				String output_elpsxx = nameofwave(elpsionxxw)+"_Rotback"
				wave output_elpsxxw = $output_elpsxx
				//output_elpsxxw *= 100
		//# Rotate Se-Se lattice strain elpson_xy back
			Newrotate_forstrainback(nameofwave(elpsionxyw),theta)
				String output_elpsxy = nameofwave(elpsionxyw)+"_Rotback"
				wave output_elpsxyw = $output_elpsxy
				//output_elpsxyw *= 100
		//# Rotate Se-Se lattice strain elpson_yx back
			Newrotate_forstrainback(nameofwave(elpsionyxw),theta)
				String output_elpsyx = nameofwave(elpsionyxw)+"_Rotback"
				wave output_elpsyxw = $output_elpsyx
				//output_elpsyxw *= 100
		//# Rotate Se-Se lattice strain elpson_yx back
			Newrotate_forstrainback(nameofwave(elpsionyyw),theta)
				String output_elpsyy = nameofwave(elpsionyyw)+"_Rotback"
				wave output_elpsyyw = $output_elpsyy
				//output_elpsyyw *= 100

		if (frame2ornot ==1)
		//# Rotate Fe-Fe lattice strain elpson_aa back
			Newrotate_forstrainback(nameofwave(elpsionaaw),theta45)
				String output_elpsaa = nameofwave(elpsionaaw)+"_Rotback"
				wave output_elpsaaw = $output_elpsaa
				//output_elpsaaw *= 100
		//# Rotate Fe-Fe lattice strain elpson_ab back
			Newrotate_forstrainback(nameofwave(elpsionabw),theta45)
				String output_elpsab = nameofwave(elpsionabw)+"_Rotback"
				wave output_elpsabw = $output_elpsab
				//output_elpsabw *= 100
		//# Rotate Fe-Fe lattice strain elpson_ba back
			Newrotate_forstrainback(nameofwave(elpsionbaw),theta45)
				String output_elpsba = nameofwave(elpsionbaw)+"_Rotback"
				wave output_elpsbaw = $output_elpsba
				//output_elpsbaw *= 100
		//# Rotate Fe-Fe lattice strain elpson_bb back
			Newrotate_forstrainback(nameofwave(elpsionbbw),theta45)
				String output_elpsbb = nameofwave(elpsionbbw)+"_Rotback"
				wave output_elpsbbw = $output_elpsbb
				//output_elpsbbw *= 100
		endif

	//** Rename and calculate strain matrix
		//# Rename the partial differential matrix
			String elpxx, elpxy, elpyx, elpyy, elpaa, elpab, elpba, elpbb
			elpxx = mothername+"_elpson_xx"
			elpxy = mothername+"_elpson_xy"
			elpyx = mothername+"_elpson_yx"
			elpyy = mothername+"_elpson_yy"
			elpaa = mothername+"_elpson_aa"
			elpab = mothername+"_elpson_ab"
			elpba = mothername+"_elpson_ba"
			elpbb = mothername+"_elpson_bb"
			duplicate/o output_elpsxxw $elpxx
			duplicate/o output_elpsxyw $elpxy
			duplicate/o output_elpsyxw $elpyx
			duplicate/o output_elpsyyw $elpyy
			wave elpxxw = $elpxx
			wave elpyyw = $elpyy

		if (frame2ornot ==1)
			duplicate/o output_elpsaaw $elpaa
			duplicate/o output_elpsabw $elpab
			duplicate/o output_elpsbaw $elpba
			duplicate/o output_elpsbbw $elpbb
			wave elpaaw = $elpaa
			wave elpbbw = $elpbb
		endif

		//# Calculate the shearing matrix (B2g mode)
			wave elpxyw = $elpxy
			elpxyw = 0.5*(output_elpsxyw+output_elpsyxw) // d_{xy}
			wave elpyxw = $elpyx
			elpyxw = 0.5*(output_elpsxyw+output_elpsyxw) // d_{yx}

		if (frame2ornot ==1)
			wave elpabw = $elpab
			elpabw = 0.5*(output_elpsabw+output_elpsbaw) //d_{ab}
			wave elpbaw = $elpba
			elpbaw = 0.5*(output_elpsbaw+output_elpsabw) //d_{ba}
		endif

		//# Calculate the A1g and B1g mode
			string xB1g,xA1g, aB1g, aA1g
			xB1g = mothername+"_x_B1g"
			xA1g = mothername+"_x_A1g"
			aB1g = mothername+"_a_B1g"
			aA1g = mothername+"_a_A1g"
			duplicate/o output_elpsxxw $xB1g
			duplicate/o output_elpsxxw $xA1g
			wave xB1gw = $xB1g
			xB1gw = 0.5*(elpxxw-elpyyw) //d_{x2-y2}
			wave xA1gw = $xA1g
			xA1gw = 0.5*(elpxxw+elpyyw) //d_{x2+y2}
	RQL_Output("Strainanalysis",xB1gw) // RQL29
	RQL_Output("Strainanalysis",xA1gw) // RQL29

		if (frame2ornot ==1)
			duplicate/o output_elpsaaw $aB1g
			duplicate/o output_elpsaaw $aA1g
			wave aB1gw = $aB1g
			aB1gw = 0.5*(elpaaw-elpbbw) //d_{a2-b2}
			wave aA1gw = $aA1g
			aA1gw = 0.5*(elpaaw+elpbbw) //d_{a2+b2}
		endif



	//** killwaves
		//# kill rotated projected displacement matrix: ux uy ua ub
		//# kill rotated strain matrix: εxx εxy εyx εyy εaa εab εba εbb
		//# kill final duplicated strain matrix: εxx εxy εyx εyy εaa εab εba εbb
			killwaves output_uxw output_uyw elpsionxxw elpsionxyw elpsionyxw elpsionyyw output_elpsxxw output_elpsxyw output_elpsyxw output_elpsyyw

		if (frame2ornot ==1)
			killwaves output_uaw output_ubw elpsionaaw elpsionabw elpsionbaw elpsionbbw output_elpsaaw output_elpsabw output_elpsbaw output_elpsbbw
		endif
End

//******************************************************************************************************
//******************************************************************************************************
//******************************************************************************************************

///////////////////////////////////////////////////////////////////
//** Kernel#01 ** Function for remove polynomial background
///////////////////////////////////////////////////////////////////
Function umatrixsubbackground(ux,uy,order)
	wave ux
	wave uy
	variable order // =2

	string ulevelx = nameofwave(ux)+"_level"
	string ulevely = nameofwave(uy)+"_level"

	duplicate/o ux $ulevelx
	duplicate/o uy $ulevely

	wave ulevelxw = $ulevelx
	wave ulevelyw = $ulevely

	if (order == 0)
		ulevelxw = ux
		ulevelyw = uy
	else
		string destfit = "levelfit_"+nameofWave(ux)
		duplicate/O ux $destfit
		wave destfitw = $destfit
		CurveFit/Q/W=0 poly2D order, ux/D = destfitw
		ulevelxw -= destfitw
		killwaves destfitw

		destfit = "levelfit_"+nameofWave(uy)
		duplicate/O uy $destfit
		wave destfitw = $destfit
		CurveFit/Q/W=0 poly2D order, uy/D = destfitw
		ulevelyw -= destfitw
		killwaves destfitw
	endif
	//di(ulevelxw)
	//di(ulevelyw)
end

///////////////////////////////////////////////////////////////////
//** Kernel#02 ** Function for Project matrix to arbitary axis
///////////////////////////////////////////////////////////////////
Function projectstrainmatrix(ux,uy,theta)
	wave ux
	wave uy
	variable theta //degree

	string uthetax = nameofwave(ux)+"_theta"
	string uthetay = nameofwave(uy)+"_theta"

	duplicate/o ux $uthetax,$uthetay

	wave uthetaxw = $uthetax
	wave uthetayw = $uthetay

	variable i,j
	i=0
	do
		j=0
		do
			uthetaxw[i][j] = ux[i][j]*cos(theta*pi/180)+uy[i][j]*cos((90-theta)*pi/180)
			uthetayw[i][j] = ux[i][j]*cos((theta+90)*pi/180)+uy[i][j]*cos(theta*pi/180)
			j+=1
		while (j<dimsize(ux,1))
		i+=1
	while (i<dimsize(ux,0))
	//di(uthetaxw)
	//di(uthetayw)
end

///////////////////////////////////////////////////////////////////
//** Kernel#03 ** Function for Project matrix to arbitary axis +45
///////////////////////////////////////////////////////////////////
Function projectstrainmatrix45(ux,uy,theta)
	wave ux
	wave uy
	variable theta //degree

	string uthetax = nameofwave(ux)+"_theta45"
	string uthetay = nameofwave(uy)+"_theta45"

	duplicate/o ux $uthetax,$uthetay

	wave uthetaxw = $uthetax
	wave uthetayw = $uthetay

	variable i,j
	i=0
	do
		j=0
		do
			uthetaxw[i][j] = ux[i][j]*cos(theta*pi/180)+uy[i][j]*cos((90-theta)*pi/180)
			uthetayw[i][j] = ux[i][j]*cos((theta+90)*pi/180)+uy[i][j]*cos(theta*pi/180)
			j+=1
		while (j<dimsize(ux,1))
		i+=1
	while (i<dimsize(ux,0))
	//di(uthetaxw)
	//di(uthetayw)
end


///////////////////////////////////////////////////////////////////
//** Kernel#04 ** Function for Rotate the matrix
///////////////////////////////////////////////////////////////////
Function Newrotate_forstrain(name,theta1)
	String name
	variable theta1 // counter clock-wise degree

	wave namew=$name
	variable theta
	theta = theta1*pi/180

	make/o/N=(dimsize(namew,0),dimsize(namew,1)) xgrid
	make/o/N=(dimsize(namew,0),dimsize(namew,1)) ygrid
	setscale/p x,dimoffset(namew,0),dimdelta(namew,0),"",xgrid
	setscale/p y,dimoffset(namew,1),dimdelta(namew,1),"",xgrid
	setscale/p x,dimoffset(namew,0),dimdelta(namew,0),"",ygrid
	setscale/p y,dimoffset(namew,1),dimdelta(namew,1),"",ygrid

	ygrid =sin(theta)*x + cos(theta)*y
	xgrid =cos(theta)*x - sin(theta)*y

	//** Scatter Data interpolation ******************
		string zzlf="zz_"+name
		duplicate/o namew $zzlf
		wave zzlfw = $zzlf
		Redimension/N=(dimsize(zzlfw,0)*dimsize(zzlfw,1)) zzlfw

		string xxlf="xx_"+name
		duplicate/o xgrid $xxlf
		wave xxlfw = $xxlf
		Redimension/N=(dimsize(xxlfw,0)*dimsize(xxlfw,1)) xxlfw

		string yylf="yy_"+name
		duplicate/o ygrid $yylf
		wave yylfw = $yylf
		Redimension/N=(dimsize(yylfw,0)*dimsize(yylfw,1)) yylfw

		//define the dimsize of the interpolated data. // this is valid only the theta1 within [-90,90]
		variable newsizex=round(dimsize(namew,0)*cos(abs(theta))+dimsize(namew,1)*sin(abs(theta)))
		variable newsizey=round(dimsize(namew,0)*sin(abs(theta))+dimsize(namew,1)*cos(abs(theta)))

			String outputLF = name+"_Rot"
			Make/O/N=(dimsize(xxlfw,0),3) sampleTripletRT
			sampleTripletRT[][0]=xxlfw[p]
			sampleTripletRT[][1]=yylfw[p]
			sampleTripletRT[][2]=zzlfw[p]
			//ImageInterpolate/RESL={newsizex,newsizey}/DEST=$outputLF voronoi sampleTripletRT
			rqResample(namew,sampleTripletRT,outputLF,newsizex,newsizey,"affine")

	killwaves $xxlf $yylf $zzlf xgrid ygrid

	//di($outputLF)
end


///////////////////////////////////////////////////////////////////
//** Kernel#05 ** Function for ux derivative
///////////////////////////////////////////////////////////////////
Function differentiatealongx(name)
	Wave name
	LFStrainDerivative(name, "_epxx", 0)
	LFStrainDerivative(name, "_epxy", 1)
End

///////////////////////////////////////////////////////////////////
//** Kernel#06 ** Function for uy derivative
///////////////////////////////////////////////////////////////////
Function differentiatealongy(name)
	Wave name
	LFStrainDerivative(name, "_epyx", 0)
	LFStrainDerivative(name, "_epyy", 1)
End

///////////////////////////////////////////////////////////////////
//** Kernel#07 ** Function for ua derivative
///////////////////////////////////////////////////////////////////
Function differentiatealonga(name)
	Wave name
	LFStrainDerivative(name, "_epaa", 0)
	LFStrainDerivative(name, "_epab", 1)
End

///////////////////////////////////////////////////////////////////
//** Kernel#08 ** Function for ub derivative
///////////////////////////////////////////////////////////////////
Function differentiatealongb(name)
	Wave name
	LFStrainDerivative(name, "_epba", 0)
	LFStrainDerivative(name, "_epbb", 1)
End

// Use a backward difference except at the start of each finite run.
Static Function LFStrainDerivative(src, epSuffix, axisIndex)
	Wave src
	String epSuffix
	Variable axisIndex

	String outName = NameOfWave(src) + epSuffix
	Duplicate/O src $outName
	Wave strainOut = $outName
	// Integer inputs need floating-point storage for fractions and NaN.
	if (WaveType(src) != 2 && WaveType(src) != 4)
		Redimension/D strainOut
	endif
	strainOut = NaN

	Variable axisSpacing = DimDelta(src, axisIndex)
	if (numtype(axisSpacing) != 0 || axisSpacing == 0)
		return 0
	endif

	Variable nx = DimSize(src, 0), ny = DimSize(src, 1)
	Variable stepI = 1 - axisIndex, stepJ = axisIndex
	Variable i, j, centerVal, prevVal, nextVal
	for (j = 0; j < ny; j += 1)
		for (i = 0; i < nx; i += 1)
			centerVal = src[i][j]
			if (numtype(centerVal) != 0)
				continue
			endif

			prevVal = NaN
			if (i >= stepI && j >= stepJ)
				prevVal = src[i-stepI][j-stepJ]
			endif
			if (numtype(prevVal) == 0)
				strainOut[i][j] = (centerVal - prevVal) / axisSpacing
			elseif (i + stepI < nx && j + stepJ < ny)
				nextVal = src[i+stepI][j+stepJ]
				if (numtype(nextVal) != 0)
					continue
				endif
				strainOut[i][j] = (nextVal - centerVal) / axisSpacing
			endif
			// Catch overflow even when storing a single-precision result.
			if (numtype(strainOut[i][j]) != 0)
				strainOut[i][j] = NaN
			endif
		endfor
	endfor
End

///////////////////////////////////////////////////////////////////
//** Kernel#09 ** Function for Rotate the matrix back
///////////////////////////////////////////////////////////////////
Function Newrotate_forstrainback(name,theta1)
	String name
	variable theta1 // counter clock-wise degree

	wave namew=$name
	variable theta
	theta = theta1*pi/180

	make/o/N=(dimsize(namew,0),dimsize(namew,1)) xgrid
	make/o/N=(dimsize(namew,0),dimsize(namew,1)) ygrid
	setscale/p x,dimoffset(namew,0),dimdelta(namew,0),"",xgrid
	setscale/p y,dimoffset(namew,1),dimdelta(namew,1),"",xgrid
	setscale/p x,dimoffset(namew,0),dimdelta(namew,0),"",ygrid
	setscale/p y,dimoffset(namew,1),dimdelta(namew,1),"",ygrid

	ygrid =sin(theta)*x + cos(theta)*y
	xgrid =cos(theta)*x - sin(theta)*y

	//** Scatter Data interpolation ******************
		string zzlf="zz_"+name
		duplicate/o namew $zzlf
		wave zzlfw = $zzlf
		Redimension/N=(dimsize(zzlfw,0)*dimsize(zzlfw,1)) zzlfw

		string xxlf="xx_"+name
		duplicate/o xgrid $xxlf
		wave xxlfw = $xxlf
		Redimension/N=(dimsize(xxlfw,0)*dimsize(xxlfw,1)) xxlfw

		string yylf="yy_"+name
		duplicate/o ygrid $yylf
		wave yylfw = $yylf
		Redimension/N=(dimsize(yylfw,0)*dimsize(yylfw,1)) yylfw

		//define the dimsize of the interpolated data. // this is valid only the theta1 within [-90,90]
		variable newsizex=round(dimsize(namew,0)*cos(abs(theta))+dimsize(namew,1)*sin(abs(theta)))
		variable newsizey=round(dimsize(namew,0)*sin(abs(theta))+dimsize(namew,1)*cos(abs(theta)))

			String outputLF = name+"_Rotback"
			Make/O/N=(dimsize(xxlfw,0),3) sampleTripletRT
			sampleTripletRT[][0]=xxlfw[p]
			sampleTripletRT[][1]=yylfw[p]
			sampleTripletRT[][2]=zzlfw[p]
			//ImageInterpolate/RESL={newsizex,newsizey}/DEST=$outputLF voronoi sampleTripletRT
			rqResample(namew,sampleTripletRT,outputLF,newsizex,newsizey,"affine")

	killwaves $xxlf $yylf $zzlf xgrid ygrid

	//di($outputLF)
end

///////////////////////////////////////////////////////////////////
//** Kernel#10 ** Color style
///////////////////////////////////////////////////////////////////
Function mdg_strain1(index,divornot)
	variable index
	variable divornot

	String wn =winname(0,1)
	ColorScale/C/N=text0/A=LC/X=101/Y=0/F=0 frame=0.00,image=$tpw()

	variable numnew = itemsInList(WaveList("*", ";", "", root:Packages:NewColortable:))
	string topgraphcolor_m2, topgraphcolor
	if(index < numnew)
		topgraphcolor_m2=stringfromList(index,WaveList("*", ";", "", root:Packages:NewColortable:))
		topgraphcolor = "root:Packages:NewColortable:"+topgraphcolor_m2
	else
		topgraphcolor_m2=stringfromList(index-numnew,CtabList())
		topgraphcolor = topgraphcolor_m2
	endif

	string toexecute
	variable vm
	if (divornot == 0)
		toexecute="Modifyimage $tpw() ctab= {*,*,"+topgraphcolor+",0}"
	else
		wavestats/Q $tpw()
		//vm =max(abs(V_min),abs(V_max))
		vm = (abs(V_min)+abs(V_max))/2
		toexecute="Modifyimage $tpw() ctab= {"+num2str(-vm)+","+num2str(vm)+","+topgraphcolor+",0}"
		///w=$grabwinchild(tpw())
	endif
	Execute toexecute
	//print toexecute

	//ModifyImage $tpw() ctab= {*,*,VioletOrangeYellow,0}
	Dowindow/F $wn
	drawAction delete
	variable lenx = (dimsize($tpw(),0)-1)*dimdelta($tpw(),0)
	variable leny = (dimsize($tpw(),1)-1)*dimdelta($tpw(),1)
	Dowindow/F $wn
	variable x1,x2,lenbar1,lenbar
	x1 = dimoffset($tpw(),0)+0.75*lenx
	lenbar1 = round(0.2*lenx)
	if(lenbar1 > 10)
		lenbar = lenbar1+(round(lenbar1/10)-lenbar1/10)*10
	else
		lenbar = lenbar1
	endif
	X2 = 0.75*lenx+lenbar+dimoffset($tpw(),0)

	SetDrawEnv xcoord= bottom,ycoord= left,linefgc= (65535,65535,65535),linethick= 4.00
	DrawLine x1,0.06*leny+dimoffset($tpw(),1),x2,0.06*leny+dimoffset($tpw(),1)


	ModifyGraph noLabel=2
	ModifyGraph axThick=0

	string textv =num2str(round(lenbar))+" Å"
	SetDrawEnv xcoord= bottom,ycoord= left,textrgb= (65535,65535,65535),fstyle= 1,fsize= 15,textxjust= 1,textyjust= 1
	DrawText 0.85*lenx+dimoffset($tpw(),0),0.105*leny+dimoffset($tpw(),1),textv
	//color3s_for3d($tpw(),3)

end
//******************************************************************************************************
//******************************************************************************************************

//******************************************************************************************************
//******************************************************************************************************
//## ANGULAR DEPENDENT FUNCTION
//******************************************************************************************************
//******************************************************************************************************
Function ButtonProc_Strain_anglec(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_Strain_anglec","ctrlName="+RQL_S(ctrlName),1) // RQL29

	variable/G frame2ornot_strainana
	variable/G order_strainaan
	variable/G selqmode_strainaan
	variable/G theta_strainaan

	string/G namefftraw

	RQL_Event("state","ButtonProc_Strain_anglec","frame2ornot_strainana="+RQL_N(frame2ornot_strainana) + ", " + "order_strainaan="+RQL_N(order_strainaan) + ", " + "selqmode_strainaan="+RQL_N(selqmode_strainaan) + ", " + "theta_strainaan="+RQL_N(theta_strainaan) + ", " + "namefftraw="+RQL_S(namefftraw),1) // RQL29
	string uxt = namefftraw+"_ux"
	string uyt = namefftraw+"_uy"

	Strain_angle($uxt,$uyt,order_strainaan,namefftraw,selqmode_strainaan)
	string dxy, dx2my2, dx2py2
		dxy = namefftraw+"_B2g_angle"
		dx2my2 = namefftraw+"_B1g_angle"
		dx2py2 = namefftraw+"_A1g_angle"
	make/o/n=2 indicator_strainana
		variable t1,t2,t3,b1,b2,b3
		wavestats/Q $dxy
		t1 = V_max
		b1 = V_min
		wavestats/Q $dx2my2
		t2 = V_max
		b2 = V_min
		wavestats/Q $dx2py2
		t3 = V_max
		b3 = V_min
		variable t,b
		t = max(t1,t2,t3,b1,b2,b3)
		b = min(t1,t2,t3,b1,b2,b3)
		setscale/i x, t,b,"",indicator_strainana
		variable/G theta_lattice
	RQL_Event("state","ButtonProc_Strain_anglec","theta_lattice="+RQL_N(theta_lattice),1) // RQL29
		indicator_strainana = theta_strainaan-theta_lattice
end



Function Strain_angle(ux,uy,order,mothername,selqmode)
	wave ux // bare displacement matrix Ux
	wave uy // bare displacement matrix Uy
	variable order //polynomial order to remove background
	string mothername //name of the topography
	variable selqmode //prompt sel,"Which Q?",popup,"Global;Just Fitted"
	RQL_Event("call","Strain_angle","ux="+RQL_W(ux) + ", " + "uy="+RQL_W(uy) + ", " + "order="+RQL_N(order) + ", " + "mothername="+RQL_S(mothername) + ", " + "selqmode="+RQL_N(selqmode),1) // RQL29
	RQL_Input("Strain_angle",ux) // RQL29
	RQL_Input("Strain_angle",uy) // RQL29
	//** leveled displacement image (input is the raw displacement matrix)
		umatrixsubbackground_c(ux,uy,order)
			string ulevelx = nameofwave(ux)+"_level_c"
			string ulevely = nameofwave(uy)+"_level_c"
			wave ulevelxw = $ulevelx
			wave ulevelyw = $ulevely


	//** Get Q1
		variable qx1
		variable qy1

		string/G namefftraw
		string cpicka
		if (selqmode == 2) // just fitted when do lauch
			cpicka = namefftraw+"_QA"
		endif
		if (selqmode == 1) // Global Q saved
			cpicka = "GlobalQA"
		endif
		wave cpickaw = $cpicka
		qx1 = cpickaw[0]*2*pi
		qy1 = cpickaw[1]*2*pi

	//** Lattice angle get
		//# Se-Se lattice on topo
		variable theta0 = atan2(qy1,qx1)*180/pi // extract from the QA [Launch the FFT engineering or Global saved value]

	string dxy, dx2my2, dx2py2
	dxy = mothername+"_B2g_angle"
	dx2my2 = mothername+"_B1g_angle"
	dx2py2 = mothername+"_A1g_angle"
	make/n=90/o $dxy,$dx2my2,$dx2py2
	wave dxyw =$dxy
	wave dx2my2w =$dx2my2
	wave dx2py2w =$dx2py2
	setscale/i x, 0.5-theta0,89.5-theta0,"",dxyw, dx2my2w, dx2py2w

	variable vv
	variable theta,i

	//variable/G theta_lattice
	//** Lattice angle get
		//# Se-Se lattice on topo
		theta = 0.5
		i=0
		do
			Print i,"/",(90)-1
		//** Displacement matrix after project to axis at theta (input is leveled displacement matrix)
		//# Project to Se-Se
			projectstrainmatrix_c(ulevelxw,ulevelyw,theta)
				string uthetax = nameofwave(ulevelxw)+"_theta_c"
				string uthetay = nameofwave(ulevelyw)+"_theta_c"
				wave uthetaxw = $uthetax
				wave uthetayw = $uthetay

		//** Rotation
		//# Rotate Se-Se lattice (x-axis) to image X-axis for ux/uy
			Newrotate_forstrain_c(nameofwave(uthetaxw),-theta)
				String output_ux = nameofwave(uthetaxw)+"_Rot"
				wave output_uxw = $output_ux
			Newrotate_forstrain_c(nameofwave(uthetayw),-theta)
				String output_uy = nameofwave(uthetayw)+"_Rot"
				wave output_uyw = $output_uy

		//** Calculate Strain
		//# derivative for ux matrix along x-axis and y-axis
			differentiatealongx(output_uxw)
				string elpsionxx = nameofwave(output_uxw)+"_epxx"
				string elpsionxy = nameofwave(output_uxw)+"_epxy"
				wave elpsionxxw = $elpsionxx
				wave elpsionxyw = $elpsionxy
		//# derivative for uy matrix along x-axis and y-axis
			differentiatealongy(output_uyw)
				string elpsionyx = nameofwave(output_uyw)+"_epyx"
				string elpsionyy = nameofwave(output_uyw)+"_epyy"
				wave elpsionyxw = $elpsionyx
				wave elpsionyyw = $elpsionyy

		//** Rename and calculate strain matrix
		//# Calculate the shearing matrix (B2g mode)
			String elpxy
			elpxy = mothername+"_elpson_xy_c"
			duplicate/o elpsionxyw $elpxy

			wave elpxyw = $elpxy
			elpxyw = 0.5*(elpsionxyw+elpsionyxw) // d_{xy}

		//# Calculate the A1g and B1g mode
			string xB1g,xA1g, aB1g, aA1g
			xB1g = mothername+"_x_B1g_c"
			xA1g = mothername+"_x_A1g_c"
			duplicate/o elpsionxxw $xB1g
			duplicate/o elpsionxxw $xA1g

			wave xB1gw = $xB1g
			xB1gw = 0.5*(elpsionxxw-elpsionyyw) //d_{x2-y2}

			wave xA1gw = $xA1g
			xA1gw = 0.5*(elpsionxxw+elpsionyyw) //d_{x2+y2}


		//# Calculate V_max
			wavestats/Q elpxyw
			vv=max(abs(V_max),abs(V_min))
			dxyw[i] = vv
			//dxyw[i]=countaverage(elpxyw)
			//dxyw[i]=countaveragetop10(elpxyw)

			wavestats/Q xB1gw
			vv=max(abs(V_max),abs(V_min))
			dx2my2w[i] = vv
			//dx2my2w[i]=countaverage(xB1gw)
			//dx2my2w[i]=countaveragetop10(xB1gw)

			wavestats/Q xA1gw
			vv=max(abs(V_max),abs(V_min))
			dx2py2w[i] = vv
			//dx2py2w[i]=countaverage(xA1gw)
			//dx2py2w[i]=countaveragetop10(xA1gw)

			theta+=1
			i+=1
		while(i<90)


	//** killwaves
		//# kill rotated projected displacement matrix: ux uy ua ub
			killwaves output_uxw output_uyw
		//# kill rotated strain matrix: εxx εxy εyx εyy εaa εab εba εbb
			killwaves elpsionxxw elpsionxyw elpsionyxw elpsionyyw



	//display dxyw dx2my2w dx2py2w
	//ModifyGraph manTick(bottom)={0,45,0,0},manMinor(bottom)={0,50}
	//ModifyGraph grid(bottom)=2,gridHair(bottom)=1
	//ModifyGraph mode=4,marker=8,msize=6,mrkThick=3,rgb(ttt_B2g)=(0,0,65535),rgb(ttt_A1g)=(0,0,0)


	RQL_Output("Strain_angle",dx2py2w) // RQL29
End

Function Newrotate_forstrain_c(name,theta1)
	String name
	variable theta1 // counter clock-wise degree

	wave namew=$name
	variable theta
	theta = theta1*pi/180

	make/o/N=(dimsize(namew,0),dimsize(namew,1)) xgrid
	make/o/N=(dimsize(namew,0),dimsize(namew,1)) ygrid
	setscale/p x,dimoffset(namew,0),dimdelta(namew,0),"",xgrid
	setscale/p y,dimoffset(namew,1),dimdelta(namew,1),"",xgrid
	setscale/p x,dimoffset(namew,0),dimdelta(namew,0),"",ygrid
	setscale/p y,dimoffset(namew,1),dimdelta(namew,1),"",ygrid

	ygrid =sin(theta)*x + cos(theta)*y
	xgrid =cos(theta)*x - sin(theta)*y

	//** Scatter Data interpolation ******************
		string zzlf="zz_"+name
		duplicate/o namew $zzlf
		wave zzlfw = $zzlf
		Redimension/N=(dimsize(zzlfw,0)*dimsize(zzlfw,1)) zzlfw

		string xxlf="xx_"+name
		duplicate/o xgrid $xxlf
		wave xxlfw = $xxlf
		Redimension/N=(dimsize(xxlfw,0)*dimsize(xxlfw,1)) xxlfw

		string yylf="yy_"+name
		duplicate/o ygrid $yylf
		wave yylfw = $yylf
		Redimension/N=(dimsize(yylfw,0)*dimsize(yylfw,1)) yylfw

		//define the dimsize of the interpolated data. // this is valid only the theta1 within [-90,90]
		variable newsizex=round((dimsize(namew,0)*cos(abs(theta))+dimsize(namew,1)*sin(abs(theta))))
		variable newsizey=round((dimsize(namew,0)*sin(abs(theta))+dimsize(namew,1)*cos(abs(theta))))

			String outputLF = name+"_Rot"
			Make/O/N=(dimsize(xxlfw,0),3) sampleTripletRT
			sampleTripletRT[][0]=xxlfw[p]
			sampleTripletRT[][1]=yylfw[p]
			sampleTripletRT[][2]=zzlfw[p]
			//ImageInterpolate/RESL={newsizex,newsizey}/DEST=$outputLF voronoi sampleTripletRT
			rqResample(namew,sampleTripletRT,outputLF,newsizex,newsizey,"affine")

	killwaves $xxlf $yylf $zzlf xgrid ygrid

	//di($outputLF)
end

Function projectstrainmatrix_c(ux,uy,theta)
	wave ux
	wave uy
	variable theta //degree

	string uthetax = nameofwave(ux)+"_theta_c"
	string uthetay = nameofwave(uy)+"_theta_c"

	duplicate/o ux $uthetax,$uthetay

	wave uthetaxw = $uthetax
	wave uthetayw = $uthetay

	variable i,j
	i=0
	do
		j=0
		do
			uthetaxw[i][j] = ux[i][j]*cos(theta*pi/180)+uy[i][j]*cos((90-theta)*pi/180)
			uthetayw[i][j] = ux[i][j]*cos((theta+90)*pi/180)+uy[i][j]*cos(theta*pi/180)
			j+=1
		while (j<dimsize(ux,1))
		i+=1
	while (i<dimsize(ux,0))
	//di(uthetaxw)
	//di(uthetayw)
end

Function umatrixsubbackground_c(ux,uy,order)
	wave ux
	wave uy
	variable order // =2

	string ulevelx = nameofwave(ux)+"_level_c"
	string ulevely = nameofwave(uy)+"_level_c"

	duplicate/o ux $ulevelx
	duplicate/o uy $ulevely

	wave ulevelxw = $ulevelx
	wave ulevelyw = $ulevely

	if (order == 0)
		ulevelxw = ux
		ulevelyw = uy
	else
		string destfit = "levelfit_"+nameofWave(ux)
		duplicate/O ux $destfit
		wave destfitw = $destfit
		CurveFit/Q/W=0 poly2D order, ux/D = destfitw
		ulevelxw -= destfitw
		killwaves destfitw

		destfit = "levelfit_"+nameofWave(uy)
		duplicate/O uy $destfit
		wave destfitw = $destfit
		CurveFit/Q/W=0 poly2D order, uy/D = destfitw
		ulevelyw -= destfitw
		killwaves destfitw
	endif
	//di(ulevelxw)
	//di(ulevelyw)
end

Function countaverage(mat)
	wave mat
	variable value,count, ave
	value = 0
	count = 0
	variable i,j
	i=0
	do
		j=0
		do
			if(mod(Round(mat[i][j]),1)!=0)
			else
				value+=abs(mat[i][j])
				count+=1
			endif
			j+=1
		while (j<dimsize(mat,1))
		i+=1
	while (i<dimsize(mat,0))
	ave = value/count
	return ave
end

function countaveragetop10(mat)
	wave mat
	variable value,count, ave
	value = 0
	count = 0
	variable i,j
	wavestats/Q mat

	i=0
	do
		j=0
		do
			if(mat[i][j]> V_max*0.98)

				value+=abs(mat[i][j])
				count+=1
			endif
			j+=1
		while (j<dimsize(mat,1))
		i+=1
	while (i<dimsize(mat,0))
	ave = value/count
	return ave
end

// Inverse image resampling. The triplet rows retain the original grid order.
// The two sparse site selections have no inverse grid and use their own rule.
Function rqResample(src,xyz,dest,nx,ny,geometry)
	Wave src,xyz
	String dest,geometry
	Variable nx,ny
	Variable w=DimSize(src,0), h=DimSize(src,1)
	nx=floor(nx)
	ny=floor(ny)
	if (w<2 || h<2 || nx<2 || ny<2 || DimSize(xyz,0)!=w*h || DimSize(xyz,1)!=3)
		Abort "Resampling needs one coordinate pair per source pixel and two nondegenerate axes."
	endif
	if (cmpstr(geometry,"LF")==0)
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
		MultiThread lfOut[][]=rqResampleLF(plane,ux,uy,p*(w-1)/(nx-1),q*(h-1)/(ny-1),bx,by)
		return 0
	endif

	// Match Igor /RESL: the upper bound is excluded. Rotation and shear are
	// affine, so invert the two transformed basis vectors even at large angles.
	Make/FREE/D/N=(w*h) axisValues
	axisValues=xyz[p][0]
	WaveStats/Q axisValues
	Variable xmin=V_min, xstep=(V_max-V_min)/nx
	axisValues=xyz[p][1]
	WaveStats/Q axisValues
	Variable ymin=V_min, ystep=(V_max-V_min)/ny
	if (xstep<=0 || ystep<=0 || numtype(xstep+ystep))
		Abort "Degenerate coordinate range."
	endif
	Variable rowBias=cmpstr(geometry,"bias")==0
	Variable yFast=cmpstr(geometry,"affineYX")==0
	if (!rowBias && !yFast && cmpstr(geometry,"affine"))
		Abort "Unknown image geometry."
	endif
	Variable iEnd=yFast ? (w-1)*h : w-1
	Variable jEnd=yFast ? h-1 : (h-1)*w
	Variable ax=(xyz[iEnd][0]-xyz[0][0])/(w-1), ay=(xyz[iEnd][1]-xyz[0][1])/(w-1)
	Variable cx=(xyz[jEnd][0]-xyz[0][0])/(h-1), cy=(xyz[jEnd][1]-xyz[0][1])/(h-1)
	Variable det=ax*cy-ay*cx
	if (!rowBias && (det==0 || numtype(det)))
		Abort "Singular affine transform."
	endif
	if (rowBias && ny!=h)
		Abort "Bias correction requires one output row per Gate trace."
	endif
	Make/O/N=(nx,ny) $dest
	Wave out=$dest
	SetScale/P x,xmin,xstep,"",out
	SetScale/P y,ymin,ystep,"",out
	if (rowBias)
//		MultiThread out[][]=rqResampleBias(src,xyz,x,y)
		SetScale/P y,0,1,"",out
		MultiThread out[][]=rqResampleBias(src,xyz,x,q)
	else
		Variable ox=xyz[0][0], oy=xyz[0][1]
		MultiThread out[][]=rqResampleCubic(src,((x-ox)*cy-(y-oy)*cx)/det,((y-oy)*ax-(x-ox)*ay)/det)
	endif
	return 0
End

// Four simultaneous fixed-point updates. Only the displacement is interpolated here.
ThreadSafe Function rqResampleLF(z,ux,uy,col,row,bx,by)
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
	return rqResampleCubic(z,sx,sy)
End

//// Invert the linearly interpolated voltage endpoints of the bracketing traces.
// Bias correction uses only the voltage endpoints and samples of this Gate row.
ThreadSafe Function rqResampleBias(z,xyz,v,row)
	Wave z,xyz
	Variable v,row
//	Variable w=DimSize(z,0), j=min(floor(row),DimSize(z,1)-2), t=row-j
	Variable w=DimSize(z,0), j=row
	Variable a=xyz[j*w][0], b=xyz[(j+1)*w-1][0]
//	a+=t*(xyz[(j+1)*w][0]-a)
//	b+=t*(xyz[(j+2)*w-1][0]-b)
	if (a==b || numtype(a+b))
		return NaN
	endif
//	return rqResampleCubic(z,(v-a)*(w-1)/(b-a),row)
	Variable sx=(v-a)*(w-1)/(b-a)
	if (numtype(sx) || sx < -1e-10 || sx > w-1+1e-10)
		return NaN
	endif
	sx=limit(sx,0,w-1)
	Variable ix=min(floor(sx),w-2)
	return rqResampleKeys(z[max(ix-1,0)][j],z[ix][j],z[ix+1][j],z[min(ix+2,w-1)][j],sx-ix)
End

// Separable Keys convolution (a = -0.5). Zero-weight neighbours cannot mask a sample.
ThreadSafe Function rqResampleKeys(va,vb,vc,vd,t)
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

ThreadSafe Function rqResampleCubic(z,sx,sy)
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
	Variable v0=rqResampleKeys(z[xm][ym],z[ix][ym],z[ix+1][ym],z[xp][ym],fx)
	Variable v1=rqResampleKeys(z[xm][iy],z[ix][iy],z[ix+1][iy],z[xp][iy],fx)
	Variable v2=rqResampleKeys(z[xm][iy+1],z[ix][iy+1],z[ix+1][iy+1],z[xp][iy+1],fx)
	Variable v3=rqResampleKeys(z[xm][yp],z[ix][yp],z[ix+1][yp],z[xp][yp],fx)
	return rqResampleKeys(v0,v1,v2,v3,sy-iy)
End


// Geometry for the C4 windows. Account for Igor's title bar and the menu bar.
//Function rq4Layout(cols4,rows4,cw4,pitch4,x04,y04)
Function rq4Layout(cols4,rows4,cw4,pitch4,x04,y04,[ratio4])
    Variable ratio4
    Variable cols4,rows4,&cw4,&pitch4,&x04,&y04
    String info4=IgorInfo(0),s4
    Variable ii,n4=NumberByKey("NSCREENS",info4),unit4=72/ScreenResolution
    Variable cx4=0,cy4=0,xl4,yt4,xr4,yb4,sw4=1440,sh4=960
    x04=0
    y04=0
    if (WinType("FFTengineeringlaunchimage")==1)
        GetWindow FFTengineeringlaunchimage wsize
        cx4=(V_left+V_right)/2
        cy4=(V_top+V_bottom)/2
    endif
    for (ii=1;ii<=n4;ii+=1)
        s4=StringFromList(2,StringByKey("SCREEN"+num2istr(ii),info4),"=")
        xl4=str2num(StringFromList(0,s4,","))*unit4
        yt4=str2num(StringFromList(1,s4,","))*unit4
        xr4=str2num(StringFromList(2,s4,","))*unit4
        yb4=str2num(StringFromList(3,s4,","))*unit4
        if (xr4>xl4 && yb4>yt4 && (ii==1 || (cx4>=xl4 && cx4<xr4 && cy4>=yt4 && cy4<yb4)))
            x04=xl4
            y04=yt4
            sw4=xr4-xl4
            sh4=yb4-yt4
        endif
    endfor
    pitch4=floor(limit((sh4-153)/rows4,116,280))
    cw4=floor(min((sw4-90)/cols4,cols4==3 ? 1.6*pitch4+14 : pitch4+63))
    cw4=max(cw4,cols4==3 ? 257 : 215)
//    if (cols4==2 && !ParamIsDefault(ratio4))
    if (!ParamIsDefault(ratio4))
//        Variable side4=floor(min(458,min((sh4-186)/2-32,((sw4-60)/2-94)/ratio4)))
        Variable side4=floor(min(458,min((sh4-186)/2-32,((sw4-60)/cols4-94)/ratio4)))
        side4=max(48,side4)
        pitch4=side4+32
//        cw4=max(364,ceil(side4*ratio4-1e-10)+94)
        cw4=max(cols4==2 ? 364 : 274,ceil(side4*ratio4-1e-10)+94)
    endif
    x04+=round((sw4-cw4*cols4)/2)
    y04+=68
End

Function/S rq4Length(raw4,d4)
    Wave raw4
    Variable d4
    String u4=WaveUnits(raw4,0)
    if (!cmpstr(u4,"m") && abs(d4)<1e-6)
        d4*=1e9
        u4="nm"
    endif
    if (!strlen(u4) && abs(DimDelta(raw4,0))==1)
        u4="px"
    endif
    return num2str(d4)+" "+u4
End

Function rq4Scale(raw4,ink)
    Wave raw4
    Variable ink
    Variable dx4=abs((DimSize(raw4,0)-1)*DimDelta(raw4,0)),dy4=abs((DimSize(raw4,1)-1)*DimDelta(raw4,1))
    Variable a4=min(DimOffset(raw4,0),DimOffset(raw4,0)+DimDelta(raw4,0)*(DimSize(raw4,0)-1))
    Variable b4=min(DimOffset(raw4,1),DimOffset(raw4,1)+DimDelta(raw4,1)*(DimSize(raw4,1)-1))
    Variable unit4=10^floor(log(dx4*0.2)),length4=unit4*round(dx4*0.2/unit4)
    SetDrawEnv xcoord=bottom,ycoord=left,linethick=3,linefgc=(ink,ink,ink)
    DrawLine a4+0.96*dx4-length4,b4+0.06*dy4,a4+0.96*dx4,b4+0.06*dy4
    SetDrawEnv xcoord=bottom,ycoord=left,textrgb=(ink,ink,ink),fsize=11,fstyle=1,textxjust=1,textyjust=1
    DrawText a4+0.96*dx4-length4/2,b4+0.128*dy4,rq4Length(raw4,length4)
End

// Every row uses the same plot origins. Colour scales live in the right margin.
Function rq4Inset(cw4,pitch4)
    Variable cw4,pitch4
    return max(8,floor((cw4-(pitch4-24)-57)/2))
End

Function rq4Aspect(im4)
    Wave im4
    return abs(DimDelta(im4,0)*DimSize(im4,0)/(DimDelta(im4,1)*DimSize(im4,1)))
End

// Kind 0 topography, 1 wrapped phase, 2 contrast, 3 launch, 4 filtered, 5 peak, 6 displacement, 7 unwrapped phase, 8 padded.
//Function rq4Tile(host4,ix4,im4,title4,col4,row4,kind4,cw4,pitch4)
Function rq4Tile(host4,ix4,im4,title4,col4,row4,kind4,cw4,pitch4,[pairHeight4,offset4])
    Variable pairHeight4,offset4
    String host4,title4
    Wave im4
    Variable ix4,col4,row4,kind4,cw4,pitch4
    Variable isLF=!cmpstr(host4,"LFInteractiveMultiWin")
//    Variable wid4=(isLF ? 4 : 3)*cw4,ht4=70+pitch4*(isLF ? 3 : 4)
    Variable wid4=(isLF ? 2 : 3)*cw4,ht4=isLF ? 80+pitch4*2 : 70+pitch4*4
//    Variable left4=col4*cw4+8,top4=35+row4*pitch4,box4=cw4-16
//    Variable bar4=kind4<=2 || kind4==6 || kind4==7 ? 57 : 0
//    Variable ar4=abs(DimDelta(im4,0)*DimSize(im4,0)/(DimDelta(im4,1)*DimSize(im4,1)))
//    if (!isLF && ix4==9)
//        box4=floor(cw4*0.63)-11
//    elseif (!isLF && ix4==10)
//        left4+=floor(cw4*0.63)
//        box4=floor(cw4*0.37)-15
//    endif
//    if (kind4==5)
//        ar4=1
//    endif
//    Variable h4=max(1,floor(min(pitch4-24,(box4-bar4)/ar4)+1e-8)),w4=ceil(ar4*h4)+bar4
//    Variable xp4=left4+floor((box4-w4)/2),yp4=top4+16+floor((pitch4-24-h4)/2)
    Variable standalone4=!cmpstr(host4,"C4LockIn") || !cmpstr(host4,"C4Filter")
    if (standalone4)
        wid4=(!cmpstr(host4,"C4Filter") ? 2 : 3)*cw4
        ht4=47+2*pitch4
    endif
    Variable inset4=rq4Inset(cw4,pitch4),top4=35+row4*pitch4
    Variable bar4=kind4<=2 || kind4==6 || kind4==7 ? 57 : 0
    Variable ar4=kind4==5 ? 1 : rq4Aspect(im4)
    Variable xp4=col4*cw4+inset4,yp4=top4+16
    Variable h4=max(1,floor(min(pitch4-24,(cw4-2*inset4-bar4)/ar4)+1e-8))
    if (!ParamIsDefault(pairHeight4))
        h4=pairHeight4
    endif
    if (!ParamIsDefault(offset4))
        xp4+=offset4
    endif
    if (isLF)
        // Keep real-space columns fixed independently of colour bars.
        bar4=bar4>0 ? 62 : 0
        h4=pitch4-32
        Variable start4=str2num(GetUserData(host4,"","rqLInset"))
        top4=72+row4*pitch4
        xp4=col4*cw4+start4
        yp4=top4+20
        if (kind4==3 || kind4==8)
            h4=max(1,floor(min(2*pitch4-32,(wid4-2*start4)/ar4)+1e-8))
            xp4=floor((wid4-ceil(ar4*h4-1e-10))/2)
            top4=72+floor((2*pitch4-32-h4)/2)
            yp4=top4+20
        endif
    endif
    if (standalone4)
        bar4=bar4>0 ? 62 : 0
        Variable gap4=str2num(GetUserData(host4,"","rqLInset"))
        h4=max(1,floor(min(pitch4-32,(cw4-2*gap4-bar4)/ar4)+1e-8))
        if (!ParamIsDefault(pairHeight4))
            h4=pairHeight4
        endif
        top4=39+row4*pitch4
        xp4=col4*cw4+gap4
        yp4=top4+20
    endif
    Variable w4=ceil(ar4*h4-1e-10)+bar4
    String tag4="G"+num2istr(ix4),caption4="cap"+tag4,img4=NameOfWave(im4)
//    TitleBox $caption4,win=$host4,pos={xp4,top4},title=title4,frame=0,fsize=11,fstyle=1
//    TitleBox $caption4,win=$host4,pos={xp4,top4},title=title4,frame=0,fsize=(isLF ? 13 : 11),fstyle=1
    TitleBox $caption4,win=$host4,pos={xp4,top4},title=title4,frame=0,fsize=(isLF || standalone4 ? 13 : 11),fstyle=1
    Display/HOST=$host4/N=$tag4/W=(xp4/wid4,yp4/ht4,(xp4+w4)/wid4,(yp4+h4)/ht4)
    AppendImage im4
    ModifyGraph noLabel=2,axThick=0,margin(left)=-1,margin(bottom)=-1,margin(top)=-1,margin(right)=max(-1,bar4-1)
    if (kind4!=5)
        rq4Plan(im4,h4)
    else
        ModifyGraph height=h4
    endif
    if (kind4==1)
        ModifyImage $img4 ctab={-pi,pi,RainbowCycle,0}
    elseif (kind4==2)
//        ModifyImage $img4 ctab={-1,1,:Packages:NewColortable:dvg_LKong3,0}
//        if (WaveExists(root:Packages:NewColortable:dvg_LKong3))
//            ModifyImage $img4 ctab={-1,1,root:Packages:NewColortable:dvg_LKong3,0}
//        else
//            ModifyImage $img4 ctab={-1,1,RedWhiteBlue256,1}
//        endif
        rq4ContrastStyle(im4,"")
    elseif (kind4==3 || kind4==5)
        if (kind4==3)
            color3s_for3dmf(im4,300,lckView=(!isLF))
        else
            ModifyImage $img4 ctab={*,*,VioletOrangeYellow,1}
        endif
    elseif (kind4==4)
        ModifyImage $img4 ctab={*,*,VioletOrangeYellow,1}
    else
        ModifyImage $img4 ctab={*,*,VioletOrangeYellow,0}
    endif
    if (bar4>0)
        ColorScale/C/N=legend4/A=LC/X=102/Y=0/F=0 frame=0,nticks=3,lowTrip=0.0001,fsize=9,width=7,image=$img4
//        rq4Scale(im4,kind4==2 ? 0 : 65535)
        rq4Scale(im4,(kind4==2 || kind4==6) ? 0 : 65535)
    endif
    SetActiveSubwindow ##
End

Function rq4Center(qa4,qb4,qc4,qd4)
    Variable qa4,qb4,qc4,qd4
    Variable k4,px4,py4,r4
    String host4
    for (k4=0;k4<2;k4+=1)
        host4="TwoDlockinInteractiveMultiWin#G"+num2istr(11+k4)
        px4=k4 ? qc4 : qa4
        py4=k4 ? qd4 : qb4
        r4=max(1e-12,0.2*sqrt(px4^2+py4^2))
        SetAxis/W=$host4 bottom px4-r4*(1+1e-12),px4+r4*(1+1e-12)
        SetAxis/W=$host4 left py4-r4,py4+r4
        ModifyGraph/W=$host4 width={Plan,1,bottom,left}
    endfor
End

Function rq4Step(raw4)
    Wave raw4
    Variable dt4=abs(DimDelta(raw4,0))*DimSize(raw4,0)/20
    Variable u4=10^min(0,floor(log(dt4)))
    return max(1,round(dt4/u4))*u4
End

Function rq4Width(host4,raw4,w4)
    String host4
    Wave raw4
    Variable w4
    Variable hx4=!cmpstr(host4,"LFInteractiveMultiWin") ? 128 : 224
    TitleBox rq4fwhm,win=$host4,pos={hx4,9},frame=0,fsize=11,title="FWHM = W / π = "+rq4Length(raw4,w4/pi)
End

Function rq4LFOverlay(rawName4,w4,fresh4)
    String rawName4
    Variable w4,fresh4
    Wave raw4=$rawName4
    String original4="LFInteractiveMultiWin#G0",fft4="LFInteractiveMultiWin#G4"
    Variable dx4=DimDelta(raw4,0),dy4=DimDelta(raw4,1),r4=2*ln(2)/w4
    Variable x04=DimOffset(raw4,0)+min(0,(DimSize(raw4,0)-1)*dx4)+abs(dx4)*DimSize(raw4,0)*0.04
    Variable y04=DimOffset(raw4,1)+min(0,(DimSize(raw4,1)-1)*dy4)+abs(dy4)*DimSize(raw4,1)*0.04
    if (!fresh4)
        DrawAction/W=$original4 getgroup=rq4LFW,delete
        DrawAction/W=$fft4 getgroup=rq4LFF,delete
    endif
    SetDrawEnv/W=$original4 gstart,gname=rq4LFW
    SetDrawEnv/W=$original4 xcoord=bottom,ycoord=left,linefgc=(65535,65535,65535),dash=7,linethick=2,fillpat=0
    DrawOval/W=$original4 x04,y04,x04+w4,y04+w4
    SetDrawEnv/W=$original4 gstop
    SetDrawEnv/W=$fft4 gstart,gname=rq4LFF
    SetDrawEnv/W=$fft4 xcoord=bottom,ycoord=left,linefgc=(0,48000,56000),linethick=1.5,fillpat=0
    DrawOval/W=$fft4 -r4,-r4,r4,r4
    SetDrawEnv/W=$fft4 gstop
    rq4JumpRange(6,$("jc_"+rawName4+"_phi_A"))
    rq4JumpRange(10,$("jc_"+rawName4+"_phi_B"))
    rq4SharedRanges(rawName4)
    rq4Width("LFInteractiveMultiWin",raw4,w4)
    JTRings2D(rawName4,"A",5)
    JTRings2D(rawName4,"B",9)
End

// A constant zero jump is a valid result. Keep it visible at the centre of a symmetric scale.
Function rq4JumpRange(n4,sample4)
    Variable n4
    Wave sample4
    String wn4="LFInteractiveMultiWin#G"+num2istr(n4)
    Variable lim4=max(2*pi,max(abs(WaveMin(sample4)),abs(WaveMax(sample4))))
    ModifyImage/W=$wn4 $NameOfWave(sample4) ctab={-lim4,lim4,Grays,0}
End

Function rq4Back(ctrlName) : ButtonControl
    String ctrlName
    String panel4=WinName(0,1)
//    if (!cmpstr(panel4,"TwoDlockinInteractiveMultiWin") || !cmpstr(panel4,"LFInteractiveMultiWin"))
    if (!cmpstr(panel4,"TwoDlockinInteractiveMultiWin") || !cmpstr(panel4,"LFInteractiveMultiWin") || !cmpstr(panel4,"C4LockIn") || !cmpstr(panel4,"C4Filter"))
        RQL_Event("button","rq4Back","window="+panel4,1)
        DoWindow/K $panel4
    endif
End

// Two linked pairs. Colour scale changes never write to the source or displacement data.
Function rq4SharedRanges(src4)
    String src4
    Wave base4=$src4,lf4=$("LF_"+src4),ux4=$(src4+"_ux"),uy4=$(src4+"_uy")
    Variable a4=min(WaveMin(base4),WaveMin(lf4)),b4=max(WaveMax(base4),WaveMax(lf4))
    if (numtype(a4+b4)==0 && b4>a4)
        ModifyImage/W=LFInteractiveMultiWin#G0 $NameOfWave(base4) ctab={a4,b4,VioletOrangeYellow,0}
        ModifyImage/W=LFInteractiveMultiWin#G1 $NameOfWave(lf4) ctab={a4,b4,VioletOrangeYellow,0}
    endif
    if (!cmpstr(WaveUnits(ux4,-1),WaveUnits(uy4,-1),1))
        Variable m4=max(max(abs(WaveMin(ux4)),abs(WaveMax(ux4))),max(abs(WaveMin(uy4)),abs(WaveMax(uy4))))
        if (numtype(m4)==0 && m4>0)
//            ModifyImage/W=LFInteractiveMultiWin#G2 $NameOfWave(ux4) ctab={-m4,m4,ColdWarm,0}
            ModifyImage/W=LFInteractiveMultiWin#G2 $NameOfWave(ux4) ctab={-m4,m4,RedWhiteBlue256,1}
//            ModifyImage/W=LFInteractiveMultiWin#G3 $NameOfWave(uy4) ctab={-m4,m4,ColdWarm,0}
            ModifyImage/W=LFInteractiveMultiWin#G3 $NameOfWave(uy4) ctab={-m4,m4,RedWhiteBlue256,1}
        endif
    endif
End

// Change only the visibility of existing Igor subwindows. No LF recalculation on tab changes.
Function rq4LFPage(ctrlName) : ButtonControl
    String ctrlName
    String host4="LFInteractiveMultiWin",sub4,cap4,key4
    String pages4="rqResult;rqPhase;rqJumps;rqFFT;rqPadded;"
    Variable page4=WhichListItem(ctrlName,pages4),i4,vis4
    if (page4<0 || WinType(host4)!=1)
        return 0
    endif
    String allowed4=StringFromList(page4,"0,1,2,3;5,9,7,11;5,9,6,10;4;8;")
    SetActiveSubwindow $host4
    for(i4=0;i4<12;i4+=1)
        sub4=host4+"#G"+num2istr(i4)
        cap4="capG"+num2istr(i4)
        vis4=WhichListItem(num2istr(i4),allowed4,",")>=0
        SetWindow $sub4 hide=(!vis4)
        TitleBox $cap4,win=$host4,disable=(!vis4)
    endfor
    for(i4=0;i4<5;i4+=1)
        key4=StringFromList(i4,pages4)
        if (i4==page4)
            Button $key4,win=$host4,fColor=(36352,54016,65535)
        else
            Button $key4,win=$host4,fColor=(60928,61952,63232)
        endif
    endfor
    SetWindow LFInteractiveMultiWin userdata(rqLFPage)=ctrlName
End


// Independent C4 displays for the original Lock-in and FFT Filter commands.
Function rq4Solo(src4,ff4,width4,isFT4)
    Wave src4
    String ff4
    Variable width4,isFT4
    String base4=NameOfWave(src4),host4=SelectString(isFT4,"C4LockIn","C4Filter")
    String head4=SelectString(isFT4,"C4   2D Lock-in   (Old)","C4   FFT Filter")
    Variable cw4,pitch4,x04,y04,cols4=isFT4 ? 2 : 3
    rq4Layout(cols4,2,cw4,pitch4,x04,y04,ratio4=rq4Aspect(src4))
    Variable wide4=cols4*cw4,high4=2*pitch4+47
    PauseUpdate
    DoWindow/K $host4
    Display/N=$host4/W=(x04,y04,x04+wide4,y04+high4) as head4+"   /   "+base4
    ModifyGraph width=wide4,height=high4,margin(left)=-1,margin(right)=-1,margin(top)=-1,margin(bottom)=-1
    SetWindow $host4 userdata(rqC4Source)=GetWavesDataFolder(src4,2)
    SetWindow $host4 userdata(rqLInset)=num2istr(max(12,floor((cw4-62-ceil(rq4Aspect(src4)*(pitch4-32)-1e-10))/2)))
    rq4Tile(host4,0,src4,"Raw (r)",0,0,0,cw4,pitch4)
    if (isFT4)
        Wave out4=$(base4+"_ftd")
        SetScale d,0,0,WaveUnits(src4,-1),out4
        rq4Tile(host4,1,out4,"IFFT   A + B",1,0,0,cw4,pitch4)
        // The interpolated input and the stored half spectrum have different grids.
        // Use a common vertical extent including the half-sample edges of both grids.
        Wave full4=$ff4,half4=$(base4+"_padFFT")
        Variable lo4=min(rq4EdgeY(full4,-1),rq4EdgeY(half4,-1)),hi4=max(rq4EdgeY(full4,1),rq4EdgeY(half4,1))
        Variable extent4=max(abs(DimDelta(full4,0))*DimSize(full4,0),abs(DimDelta(half4,0))*DimSize(half4,0))
        Variable gap4=str2num(GetUserData(host4,"","rqLInset"))
        Variable height4=max(1,floor(min(pitch4-32,(cw4-2*gap4)*(hi4-lo4)/extent4)+1e-8))
        rq4Tile(host4,2,$ff4,"Input FFT   /   ±QA, ±QB",0,1,3,cw4,pitch4,pairHeight4=height4)
        rq4Tile(host4,3,$(base4+"_padFFT"),"Filtered FFT   /   half-plane",1,1,4,cw4,pitch4,pairHeight4=height4)
        rq4SoloAxis("C4Filter#G2",full4,height4,lo4,hi4)
        rq4SoloAxis("C4Filter#G3",half4,height4,lo4,hi4)
        ModifyImage/W=C4Filter#G3 $(base4+"_padFFT") ctab={*,*,VioletOrangeYellow,0}
    else
        rq4Tile(host4,1,$(base4+"_amp_A"),"Amplitude   QA",1,0,0,cw4,pitch4)
        rq4Tile(host4,2,$(base4+"_amp_B"),"Amplitude   QB",2,0,0,cw4,pitch4)
        rq4Tile(host4,3,$(base4+"_Fr"),"Contrast   (A - B) / (A + B)",0,1,2,cw4,pitch4)
        rq4Tile(host4,4,$(base4+"_phi_A"),"Phase   QA  (rad)",1,1,1,cw4,pitch4)
        rq4Tile(host4,5,$(base4+"_phi_B"),"Phase   QB  (rad)",2,1,1,cw4,pitch4)
    endif
    Wave qa4=$(base4+"_QA"),qb4=$(base4+"_QB")
    String peaks4
    sprintf peaks4,"QA  (%.5g, %.5g)      QB  (%.5g, %.5g)",qa4[0],qa4[1],qb4[0],qb4[1]
    TitleBox picks4,win=$host4,pos={347,10},fsize=11,frame=0,title=peaks4
    Button back4,win=$host4,pos={wide4-80,6},size={64,21},fSize=11,title="BACK",proc=rq4Back,fColor=(1,65535,33232)
    rq4SoloUpdate(src4,width4,isFT4,1)
End

Function rq4SoloUpdate(raw4,w4,isFT4,fresh4)
    Wave raw4
    Variable w4,isFT4,fresh4
    String host4=SelectString(isFT4,"C4LockIn","C4Filter"),wn4=host4+"#G0"
    if (WinType(host4)!=1)
        return 0
    endif
    Variable dx4=DimDelta(raw4,0),dy4=DimDelta(raw4,1)
    Variable xs4=DimOffset(raw4,0)+min(0,(DimSize(raw4,0)-1)*dx4)+abs(dx4)*DimSize(raw4,0)*0.04
    Variable ys4=DimOffset(raw4,1)+min(0,(DimSize(raw4,1)-1)*dy4)+abs(dy4)*DimSize(raw4,1)*0.04
    if (!fresh4)
        DrawAction/W=$wn4 getgroup=rqSoloW,delete
    endif
    SetDrawEnv/W=$wn4 gstart,gname=rqSoloW
    SetDrawEnv/W=$wn4 xcoord=bottom,ycoord=left,linefgc=(65535,65535,65535),dash=7,linethick=2,fillpat=0
    DrawOval/W=$wn4 xs4,ys4,xs4+w4,ys4+w4
    SetDrawEnv/W=$wn4 gstop
    TitleBox width4,win=$host4,pos={143,10},frame=0,fsize=11,title="FWHM = W / π = "+rq4Length(raw4,w4/pi)
    if (isFT4)
        String base4=NameOfWave(raw4)
        Wave qa4=$(base4+"_QA"),qb4=$(base4+"_QB"),out4=$(base4+"_ftd")
        SetScale d,0,0,WaveUnits(raw4,-1),out4
        Variable s4,r4=2*ln(2)/w4
        wn4=host4+"#G2"
        if (!fresh4)
            DrawAction/W=$wn4 getgroup=rqSoloFFT,delete
        endif
        SetDrawEnv/W=$wn4 gstart,gname=rqSoloFFT
        for(s4=-1;s4<=1;s4+=2)
            SetDrawEnv/W=$wn4 xcoord=bottom,ycoord=left,linefgc=(0,34500,61500),linethick=1.5,fillpat=0
            DrawOval/W=$wn4 s4*qa4[0]-r4,s4*qa4[1]-r4,s4*qa4[0]+r4,s4*qa4[1]+r4
            SetDrawEnv/W=$wn4 xcoord=bottom,ycoord=left,linefgc=(0,34500,61500),linethick=1.5,fillpat=0
            DrawOval/W=$wn4 s4*qb4[0]-r4,s4*qb4[1]-r4,s4*qb4[0]+r4,s4*qb4[1]+r4
        endfor
        SetDrawEnv/W=$wn4 gstop
    endif
End


// Keep identical points per reciprocal unit without mirroring or resampling any data.
Function rq4EdgeY(im4,side4)
    Wave im4
    Variable side4
    Variable n4=DimSize(im4,1),d4=DimDelta(im4,1)
    return DimOffset(im4,1)+(n4-1)*d4/2+side4*n4*abs(d4)/2
End

Function rq4SoloAxis(wn4,im4,h4,lo4,hi4)
    String wn4
    Wave im4
    Variable h4,lo4,hi4
    Variable d4=DimDelta(im4,0),n4=DimSize(im4,0),dy4=(hi4-lo4)/h4
    Variable mid4=DimOffset(im4,0)+(n4-1)*d4/2
    Variable half4=(ceil(n4*abs(d4)/dy4-1e-10)+1e-10)*dy4/2
    SetAxis/W=$wn4 bottom mid4-half4,mid4+half4
    SetAxis/W=$wn4 left lo4,hi4
    ModifyGraph/W=$wn4 height=h4,width={Plan,1,bottom,left}
End

// Center the color scale on zero. Use finite samples from just this image.
Function rq4ContrastStyle(im,child)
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

// Both C4 windows can display the same wave. Ignore a namesake in another folder.
Static Function rq4RefreshContrast(im)
    Wave im
    Variable k
    String host,child
    for (k=0;k<2;k+=1)
        host=StringFromList(k,"TwoDlockinInteractiveMultiWin;C4LockIn;")
        if (WinType(host)!=1)
            continue
        endif
        child=host+"#G3"
        if (WhichListItem("G3",ChildWindowList(host))<0)
            continue
        endif
        Wave/Z shown=ImageNameToWaveRef(child,NameOfWave(im))
        if (WaveExists(shown) && WaveRefsEqual(im,shown))
            rq4ContrastStyle(im,child)
        endif
    endfor
End

// C4 Correct Amp. These four display histograms leave the original
// peak-to-peak samples, lock-in waves and calibration factors untouched.
Static Function rq4AmpBins(data4,bin4,target4)
    Wave data4
    Variable bin4
    String target4
    Make/O/D/N=80 $target4
    Wave bins4=$target4
    Histogram/B={0,bin4,80} data4,bins4
    Variable count4=sum(bins4)
    if (count4>0)
        bins4*=100/count4
    endif
    SetScale/P x,bin4/2,bin4,"",bins4
    SetScale d,0,0,"",bins4
    return WaveMax(bins4)
End

Static Function rq4AmpRanges(src4,top4,x4,y4)
    Wave src4
    Variable &top4,&x4,&y4
    Wave ampabs_QA,ampabs_QB
    Wave a4=$(NameOfWave(src4)+"_amp_A_C"),b4=$(NameOfWave(src4)+"_amp_B_C")
    Make/FREE/D/N=(numpnts(ampabs_QA)) ha4
    Make/FREE/D/N=(numpnts(ampabs_QB)) hb4
    ha4=ampabs_QA/2
    hb4=ampabs_QB/2
    top4=max(WaveMax(a4),WaveMax(b4))
    x4=max(top4,max(WaveMax(ha4),WaveMax(hb4)))*1.00001
    if (numtype(x4) || x4<=0)
        Abort "Correct Amp needs a positive finite amplitude."
    endif
    Variable bin4=x4/80
    y4=rq4AmpBins(ha4,bin4,"rq4MovingA")
    y4=max(y4,rq4AmpBins(hb4,bin4,"rq4MovingB"))
    y4=max(y4,rq4AmpBins(a4,bin4,"rq4CalA"))
    y4=max(y4,rq4AmpBins(b4,bin4,"rq4CalB"))
    y4=ceil(y4*1.10*2)/2
End

Static Function rq4AmpFrame(src4,x4,y4)
    Wave src4
    Variable x4,y4
    String host4="t2Dlockinampcorrection",child4
    NVAR A_convert,B_convert,rq4AmpGain
    rq4AmpGain=(A_convert+B_convert)/2
    Variable j4
    for (j4=0;j4<2;j4+=1)
        child4=host4+"#G"+num2istr(j4)
        SetAxis/W=$child4 bottom 0,x4
        SetAxis/W=$child4 left 0,y4
    endfor
    NVAR rq4AmpAngle
    Variable dirA4=rq4AmpAngle,dirB4=dirA4-90
    if (!cmpstr(GetUserData(host4,"","rqEntry"),"Lckin/Ftd"))
        NVAR qax_lckiftd,qay_lckiftd,qbx_lckiftd,qby_lckiftd
        dirA4+=atan2(qay_lckiftd,qax_lckiftd)*180/pi
        dirB4=rq4AmpAngle+atan2(qby_lckiftd,qbx_lckiftd)*180/pi
    endif
    String strA4,strB4
    sprintf strA4,"QA     %.2f°",dirA4
    sprintf strB4,"QB     %.2f°",dirB4
    TitleBox capG0,win=$host4,title=strA4
    TitleBox capG1,win=$host4,title=strB4
    sprintf strA4,"Factor   %.5g",A_convert
    sprintf strB4,"Factor   %.5g",B_convert
    TitleBox facA,win=$host4,title=strA4
    TitleBox facB,win=$host4,title=strB4
    rq4ContrastStyle($(NameOfWave(src4)+"_ABRatio"),host4+"#G6")
End

Static Function rq4AmpColor(src4)
    Wave src4
    NVAR colormin_ampabs,colormax_ampabs
    String name4=NameOfWave(src4)
    if (numtype(colormin_ampabs+colormax_ampabs) || colormax_ampabs<=colormin_ampabs)
        return -1
    endif
    ModifyImage/W=t2Dlockinampcorrection#G4 $(name4+"_amp_A_C") ctab={colormin_ampabs,colormax_ampabs,VioletOrangeYellow,0}
    ModifyImage/W=t2Dlockinampcorrection#G5 $(name4+"_amp_B_C") ctab={colormin_ampabs,colormax_ampabs,VioletOrangeYellow,0}
    return 0
End

Static Function rq4AmpTile(src4,img4,ix4,title4,cw4,pitch4,mt4,ht4)
    Wave src4,img4
    Variable ix4,cw4,pitch4,mt4,ht4
    String title4
    String host4="t2Dlockinampcorrection",tag4="G"+num2istr(ix4),cap4="cap"+tag4
    Variable ratio4=rq4Aspect(img4),h4=floor(min(pitch4-32,(cw4-124)/ratio4)),w4=ceil(h4*ratio4-1e-10)
    Variable x4=mod(ix4,2)*cw4+max(56,floor((cw4-w4-60)/2))
    Variable y4=mt4+floor((ix4-4)/2)*pitch4+floor((pitch4-h4-32)/2)
    TitleBox $cap4,win=$host4,pos={x4,y4},title=title4,frame=0,fsize=12,fstyle=1
    y4+=20
    Display/HOST=$host4/N=$tag4/W=(x4/(2*cw4),y4/ht4,(x4+w4+60)/(2*cw4),(y4+h4)/ht4)
    AppendImage img4
    ModifyGraph noLabel=2,axThick=0,margin(left)=-1,margin(bottom)=-1,margin(top)=-1,margin(right)=59
    rq4Plan(img4,h4)
    if (ix4!=6)
        ModifyImage $NameOfWave(img4) ctab={*,*,VioletOrangeYellow,0}
    endif
    ColorScale/C/N=text0/A=LC/X=102/Y=0/F=0 frame=0,nticks=4,fsize=9,width=6,image=$NameOfWave(img4)
    rq4Scale(src4,ix4==6 ? 0 : 65535)
    SetActiveSubwindow ##
End

Function rq4AmpShow(src4,entry4,angle4,span4)
    Wave src4
    String entry4
    Variable angle4,span4
    String host4="t2Dlockinampcorrection",nm4=NameOfWave(src4),settings4,unit4=WaveUnits(src4,-1)
    Variable top4,x4,y4,cw4,pitch4,x04,y04,j4
    rq4AmpRanges(src4,top4,x4,y4)
    rq4Layout(2,3,cw4,pitch4,x04,y04)
    Variable old4=cw4
    cw4=max(332,pitch4+97)
    x04+=old4-cw4
    Variable wid4=2*cw4,mt4=88+floor(pitch4*.72),ht4=mt4+2*pitch4
    Variable/G colormin_ampabs=0,colormax_ampabs=top4,rq4AmpGain=1
    Variable linked4=!cmpstr(entry4,"Lckin/Ftd")
    Variable/G rq4AmpAngle=linked4 ? 0 : angle4
    String angleName4=SelectString(linked4,"QA (°)","Offset (°)")
    DoWindow/K t2Dlockinampcorrection
    Display/N=t2Dlockinampcorrection/K=1/W=(x04,y04,x04+wid4,y04+ht4) as "C4  |  Correct Amp   /   "+nm4
    SetWindow t2Dlockinampcorrection userdata(rqC4Source)=GetWavesDataFolder(src4,2)
    SetWindow t2Dlockinampcorrection userdata(rqEntry)=entry4
    sprintf settings4,"%.17g;%.17g;",angle4,span4
    SetWindow t2Dlockinampcorrection userdata(rqWindow)=settings4
    SetWindow t2Dlockinampcorrection userdata(rqRange)="auto"
    SetVariable rqGain,pos={12,6},size={119,20},title="Gain",fsize=11,noedit=1,limits={0,inf,0},value=rq4AmpGain
    SetVariable setCmin,pos={144,6},size={128,20},title="Map min",fsize=11,proc=SetVarProc_Const2dlockininampabs,limits={-inf,inf,top4/50},value=colormin_ampabs
    SetVariable setCmax,pos={282,6},size={130,20},title="Map max",fsize=11,proc=SetVarProc_Const2dlockininampabs,limits={-inf,inf,top4/50},value=colormax_ampabs
    Button range4,pos={419,5},size={78,21},title="Auto range",fsize=11,proc=rq4AmpButton
    Button update4,pos={wid4-165,5},size={80,21},title="Refresh",fsize=11,proc=rq4AmpButton
    Button turnoffls3d,pos={wid4-76,5},size={64,21},title="BACK",fsize=11,fColor=(1,65535,33232),proc=rq4AmpButton
    SetVariable direction4,pos={12,33},size={141,20},title=angleName4,fsize=11,limits={-360,360,1},value=rq4AmpAngle,proc=rq4AmpSetAngle
    Button reset4,pos={160,32},size={52,21},fsize=11,title="Reset",proc=rq4AmpButton
    TitleBox blue4,pos={wid4-302,36},title="━━  Moving window",fsize=11,frame=0,fstyle=1,fColor=(0,26800,53000)
    TitleBox ochre4,pos={wid4-163,36},title="━━  Calibrated lock-in",fsize=11,frame=0,fstyle=1,fColor=(58000,22000,0)
    String letter4,tag4,cap4,fac4,lab4="Amplitude"
    if (strlen(unit4))
        lab4+=" ("+unit4+")"
    endif
    for (j4=0;j4<2;j4+=1)
        letter4=StringFromList(j4,"A;B;")
        tag4="G"+num2istr(j4)
        cap4="cap"+tag4
        fac4="fac"+letter4
        TitleBox $cap4,win=$host4,pos={j4*cw4+56,65},title="Q"+letter4,frame=0,fsize=12,fstyle=1
        TitleBox $fac4,win=$host4,pos={(j4+1)*cw4-116,65},title="Factor",frame=0,fsize=11
        Display/HOST=$host4/N=$tag4/W=((j4*cw4+7)/wid4,83/ht4,(j4+1)/2,(mt4-5)/ht4)
        Wave mov4=$("rq4Moving"+letter4),cal4=$("rq4Cal"+letter4)
        AppendToGraph mov4,cal4
        ModifyGraph margin(left)=49,margin(right)=19,margin(top)=5,margin(bottom)=36
        ModifyGraph mirror=2,tick=2,lsize=1.5,fsize=10,nticks=5
        ModifyGraph rgb($NameOfWave(mov4))=(0,29600,55000)
        ModifyGraph rgb($NameOfWave(cal4))=(61500,26000,0)
        Label bottom lab4
        Label left "Probability (%)"
        SetActiveSubwindow ##
    endfor
    rq4AmpTile(src4,$(nm4+"_amp_A_C"),4,"Calibrated amplitude   QA",cw4,pitch4,mt4,ht4)
    rq4AmpTile(src4,$(nm4+"_amp_B_C"),5,"Calibrated amplitude   QB",cw4,pitch4,mt4,ht4)
    rq4AmpTile(src4,$(nm4+"_ABRatio"),6,"Signed contrast   (A − B) / (A + B)",cw4,pitch4,mt4,ht4)
    rq4AmpTile(src4,$(nm4+"_ABRabs"),7,"Absolute contrast   |A − B| / (A + B)",cw4,pitch4,mt4,ht4)
    rq4AmpFrame(src4,x4,y4)
    rq4AmpColor(src4)
End

Static Function rq4AmpUpdate(src4,live4)
    Wave src4
    Variable live4
    String host4="t2Dlockinampcorrection"
    if (WinType(host4)!=1 || cmpstr(GetUserData(host4,"","rqC4Source"),GetWavesDataFolder(src4,2)))
        return 0
    endif
    Variable top4,x4,y4
    NVAR rq4AmpAngle
    if (numtype(rq4AmpAngle))
        Abort "Enter a finite angle in degrees."
    endif
    if (!cmpstr(GetUserData(host4,"","rqEntry"),"Lckin/Ftd"))
        if (WinType("TwoDlockinInteractiveMultiWin")!=1 || cmpstr(GetUserData("TwoDlockinInteractiveMultiWin","","rqC4Source"),GetWavesDataFolder(src4,2)))
            Abort "Reopen Correct Amp from this image's Lckin/Ftd window."
        endif
        NVAR qax_lckiftd,qay_lckiftd,qbx_lckiftd,qby_lckiftd
        Variable a4=atan2(qay_lckiftd,qax_lckiftd)*180/pi+rq4AmpAngle
        Variable b4=atan2(qby_lckiftd,qbx_lckiftd)*180/pi+rq4AmpAngle
        rq4CalibratePair(src4,a4,1/sqrt(qax_lckiftd^2+qay_lckiftd^2),b4,1/sqrt(qbx_lckiftd^2+qby_lckiftd^2))
    else
        if (live4)
            return 0
        endif
        String settings4=GetUserData(host4,"","rqWindow")
        Correct2Dlockinamp(src4,rq4AmpAngle,str2num(StringFromList(1,settings4)))
    endif
    rq4AmpRanges(src4,top4,x4,y4)
    rq4AmpFrame(src4,x4,y4)
    NVAR colormin_ampabs,colormax_ampabs
    if (!cmpstr(GetUserData(host4,"","rqRange"),"auto"))
        colormin_ampabs=0
        colormax_ampabs=top4
    endif
    SetVariable setCmin,win=$host4,limits={-inf,inf,top4/50}
    SetVariable setCmax,win=$host4,limits={-inf,inf,top4/50}
    rq4AmpColor(src4)
End

Function rq4AmpButton(ctrlName) : ButtonControl
    String ctrlName
    String host4="t2Dlockinampcorrection"
    if (!cmpstr(ctrlName,"turnoffls3d"))
        DoWindow/K t2Dlockinampcorrection
        return 0
    endif
    DFREF old4=GetDataFolderDFR()
    String nm4=rqC4PanelName(host4,1)
    NVAR colormin_ampabs,colormax_ampabs
    try
        if (!cmpstr(ctrlName,"range4"))
            colormin_ampabs=0
            colormax_ampabs=max(WaveMax($(nm4+"_amp_A_C")),WaveMax($(nm4+"_amp_B_C")))
            SetWindow t2Dlockinampcorrection userdata(rqRange)="auto"
            rq4AmpColor($nm4)
        else
            if (!cmpstr(ctrlName,"reset4"))
                NVAR rq4AmpAngle
                String settings4=GetUserData(host4,"","rqWindow")
                rq4AmpAngle=!cmpstr(GetUserData(host4,"","rqEntry"),"Lckin/Ftd") ? 0 : str2num(StringFromList(0,settings4))
            endif
            rq4AmpUpdate($nm4,0)
        endif
        AbortOnRTE
    catch
        Variable err4=GetRTError(1)
        SetDataFolder old4
        Abort "Check the source and Q selection for this calibration."
    endtry
    SetDataFolder old4
End

Function rq4AmpSetAngle(ctrlName,varNum,varStr,varName) : SetVariableControl
    String ctrlName,varStr,varName
    Variable varNum
    rq4AmpButton("update4")
End

// C4 phase unwrapping. Use integer lifts only, with no phase inpainting.
// A unit charge lives on a plaquette, an edge cost on the shared pixel pair.
// The positive floor discourages very long detours through weak regions.
// Pairing is greedy in raster order. Each individual path minimizes its own cost.

// Return the nearest opposite residue or the virtual outer face (index n).
// Queue is a binary min-heap with a reverse index and true decrease-key.
Static Function JTPath2D(src2,nc,nr,charge,power,floor2,prev2,dist2,heap2,pos2)
    Wave charge,power,prev2,dist2,heap2,pos2
    Variable src2,nc,nr,floor2
    Variable n2=nc*nr,sgn2=(charge[src2]>0 ? 1 : -1),size2=1,at2,k2,child2,u2,v2,last2
    Variable ix2,iy2,dir2,cost2,nd2,parent2
    MultiThread pos2=0
    dist2[src2]=0
    heap2[1]=src2
    pos2[src2]=1
    do
        u2=heap2[1]
        if(u2==n2)
            return u2
        endif
        if(charge[u2]*sgn2<0)
            return u2
        endif
        pos2[u2]=-1
        last2=heap2[size2]
        size2-=1
        if(size2>0)
            at2=1
            do
                child2=at2*2
                if(child2>size2)
                    break
                endif
                if(child2<size2)
                    if(dist2[heap2[child2+1]]<dist2[heap2[child2]])
                        child2+=1
                    endif
                endif
                if(dist2[last2]<=dist2[heap2[child2]])
                    break
                endif
                heap2[at2]=heap2[child2]
                pos2[heap2[at2]]=at2
                at2=child2
            while(1)
            heap2[at2]=last2
            pos2[last2]=at2
        endif
        iy2=floor(u2/nc)
        ix2=u2-iy2*nc
        for(dir2=0;dir2<4;dir2+=1)
            if(dir2==0)
                v2=ix2>0 ? u2-1 : n2
                cost2=power[ix2][iy2]+power[ix2][iy2+1]
            elseif(dir2==1)
                v2=ix2<nc-1 ? u2+1 : n2
                cost2=power[ix2+1][iy2]+power[ix2+1][iy2+1]
            elseif(dir2==2)
                v2=iy2>0 ? u2-nc : n2
                cost2=power[ix2][iy2]+power[ix2+1][iy2]
            else
                v2=iy2<nr-1 ? u2+nc : n2
                cost2=power[ix2][iy2+1]+power[ix2+1][iy2+1]
            endif
            at2=pos2[v2]
            if(at2<0)
                continue
            endif
            nd2=dist2[u2]+0.5*cost2+floor2
            if(at2>0)
                if(nd2>=dist2[v2])
                    continue
                endif
            else
                size2+=1
                at2=size2
            endif
            prev2[v2]=4*u2+dir2
            dist2[v2]=nd2
            do
                if(at2<=1)
                    break
                endif
                parent2=floor(at2/2)
                k2=heap2[parent2]
                if(dist2[k2]<=nd2)
                    break
                endif
                heap2[at2]=k2
                pos2[k2]=at2
                at2=parent2
            while(1)
            heap2[at2]=v2
            pos2[v2]=at2
        endfor
    while(size2>0)
    Abort "No 2D path to the outer face"
End

Static Function JTRoute2D(charge,ex,ey,power,wrapped2)
    Wave charge,ex,ey,power,wrapped2
    Variable nc=DimSize(charge,0),nr=DimSize(charge,1),n2=nc*nr
    WaveStats/Q/M=1 power
    if(V_npnts!=numpnts(power) || V_avg<=0)
        Abort "CNFYJ 2D requires finite, nonzero signal power"
    endif
    Variable floor2=0.01*V_avg
    Redimension/N=(n2) charge
    Extract/INDX/FREE charge,where2,charge!=0
    Variable m2=numpnts(where2),i2,idx2,sgn2,target2,step2,d2,ix2,iy2
    if(m2>4096)
        Abort "Too many phase residues for sparse 2D unwrapping (limit 4096). Check Q, W and threshold."
    endif
    JTCache2D(wrapped2,hits2=where2)
    Make/FREE/I/N=(n2+2) prev2,heap2,pos2
    Make/FREE/D/N=(n2+1) dist2
    Variable routes2=0
    for(i2=0;i2<m2;i2+=1)
        idx2=where2[i2]
        do
            if(charge[idx2]==0)
                break
            endif
            sgn2=(charge[idx2]>0 ? 1 : -1)
            routes2+=1
            if(routes2>2*m2)
                Abort "Invalid residue routing"
            endif
            target2=JTPath2D(idx2,nc,nr,charge,power,floor2,prev2,dist2,heap2,pos2)
            charge[idx2]-=sgn2
            if(target2!=n2)
                charge[target2]+=sgn2
            endif
            do
                step2=prev2[target2]
                target2=floor(step2/4)
                d2=step2-4*target2
                iy2=floor(target2/nc)
                ix2=target2-iy2*nc
                if(d2==0)
                    ey[ix2][iy2]+=sgn2
                elseif(d2==1)
                    ey[ix2+1][iy2]-=sgn2
                elseif(d2==2)
                    ex[ix2][iy2]-=sgn2
                else
                    ex[ix2][iy2+1]+=sgn2
                endif
            while(target2!=idx2)
        while(1)
    endfor
    Redimension/N=(nc,nr) charge
    MultiThread charge=ex[p][q]+ey[p+1][q]-ex[p][q+1]-ey[p][q]
    WaveStats/Q/M=1 charge
    if(V_min!=0 || V_max!=0)
        Abort "CNFYJ 2D did not close every loop"
    endif
End

Function cnfyj2D(ph2,threshold,period,c2,s2,norm2)
    Wave ph2,c2,s2,norm2
    Variable threshold,period
    Variable nx=DimSize(ph2,0),ny=DimSize(ph2,1),jj
    if(nx<2 || ny<2 || period<=0 || threshold<=0 || numtype(period+threshold))
        Abort "Invalid 2D unwrap parameters"
    endif
    Make/FREE/D/N=(nx-1,ny) ex
    Make/FREE/I/N=(nx,ny-1) ey
    Make/FREE/I/N=(nx-1,ny-1) charge
    MultiThread ex=(ph2[p][q]-ph2[p+1][q]>threshold)-(ph2[p+1][q]-ph2[p][q]>threshold)
    MultiThread ey=(ph2[p][q]-ph2[p][q+1]>threshold)-(ph2[p][q+1]-ph2[p][q]>threshold)
    MultiThread charge=ex[p][q]+ey[p+1][q]-ex[p][q+1]-ey[p][q]
    WaveStats/Q/M=1 charge
    if(V_min!=0 || V_max!=0)
        Make/FREE/D/N=(nx,ny) power
        MultiThread power=(c2*c2+s2*s2)/(norm2*norm2)
        JTRoute2D(charge,ex,ey,power,ph2)
    else
        JTCache2D(ph2)
    endif
    // Keep the initial offset convention of CNFYJ.
    Make/FREE/D/N=(ny) origin
    origin[0]=ph2[0][0]<-0.5 ? 2 : 0
    for(jj=1;jj<ny;jj+=1)
        origin[jj]=origin[jj-1]+ey[0][jj-1]
    endfor
    String jcname="jc_"+NameOfWave(ph2),unname=NameOfWave(ph2)+"_Corrected"
    // Rectangular prefix sum of integer turns, starting with a zero column.
    Integrate/P/DIM=0/METH=2 ex/D=$jcname
    Wave shifts=$jcname
    CopyScales/P ph2,shifts
    MultiThread shifts=(shifts+origin[q])*period
    Duplicate/O ph2,$unname
    Wave un2=$unname
    MultiThread un2=ph2+shifts
End


// Keep the sparse cell centres from the original extraction, before any pairing.
// Multiple panels can reference different source waves in the same data folder.
Static Function JTCache2D(ph2,[hits2])
    Wave ph2,hits2
    Variable nHits=0,cols2=DimSize(ph2,0)-1
    if(!ParamIsDefault(hits2))
        nHits=numpnts(hits2)
    endif
    String xName2="jtx_"+NameOfWave(ph2),yName2="jty_"+NameOfWave(ph2)
    Make/O/D/N=(nHits) $xName2,$yName2
    Wave mx2=$xName2,my2=$yName2
    if(nHits>0)
        mx2=DimOffset(ph2,0)+(mod(hits2[p],cols2)+0.5)*DimDelta(ph2,0)
        my2=DimOffset(ph2,1)+(floor(hits2[p]/cols2)+0.5)*DimDelta(ph2,1)
    endif
End

// Two concentric marker strokes leave the phase visible through the centre.
// Both traces stay bound to the same sparse waves across changes of W.
Static Function JTRings2D(raw2,tag2,slot2)
    String raw2,tag2
    Variable slot2
    String panel2="LFInteractiveMultiWin",sub2=panel2+"#G"+num2istr(slot2)
    String label2="capG"+num2istr(slot2),key2=raw2+"_phi_"+tag2
    Wave/Z mx2=$("jtx_"+key2),my2=$("jty_"+key2)
    if(!WaveExists(mx2) || !WaveExists(my2))
        return 0    // Older experiments acquire the marker waves on the next LF run.
    endif
    String kind2="Singularities"
    Wave/Z info2=$("inforwaveLF_"+raw2)
    Variable condIdx2=(slot2==5 ? 2 : 3)
    if(WaveExists(info2))
        if(numpnts(info2)>condIdx2)
            if(info2[condIdx2]!=1)
                kind2="Residues"    // A non-pi threshold changes the jump criterion.
            endif
        endif
    endif
    String title2="Phase   Q"+tag2+"  (rad)      "+kind2+"   "+num2istr(numpnts(my2))
    TitleBox $label2,win=$panel2,title=title2
    if(WhichListItem("jtCircle",TraceNameList(sub2,";",1))<0)
        AppendToGraph/W=$sub2 my2/TN=jtHalo vs mx2
        AppendToGraph/W=$sub2 my2/TN=jtCircle vs mx2
        ModifyGraph/W=$sub2 mode(jtHalo)=3,marker(jtHalo)=8,msize(jtHalo)=5,mrkThick(jtHalo)=3,opaque(jtHalo)=0,rgb(jtHalo)=(0,0,0)
        ModifyGraph/W=$sub2 mode(jtCircle)=3,marker(jtCircle)=8,msize(jtCircle)=5,mrkThick(jtCircle)=1.45,opaque(jtCircle)=0,rgb(jtCircle)=(65535,65535,65535)
    endif
End
