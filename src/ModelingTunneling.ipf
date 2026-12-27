#pragma TextEncoding = "UTF-8"
#pragma rtGlobals=3				// Use modern global access method and strict wave access
#pragma DefaultTab={3,20,4}		// Set default tab width in Igor Pro 9 and later
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//////////////////////////////////////////////////////////////////////////////////
//Individual P(E) theory calculation
//consider SIS junction, tip interact with enviroment
//enviroment impedance is a lamda/4 monopole antena
//Ref: Ast, C., Jäck, B., Senkpiel, J. et al. Sensing the quantum limit in scanning tunnelling spectroscopy. Nat Commun 7, 13009 (2016). https://doi.org/10.1038/ncomms13009
//Ref: Appl. Phys. Lett. 106, 013109 (2015) https://doi.org/10.1063/1.4905322
//Condition: EC > EJ
//Condition: EC > ET
//////////////////////////////////////////////////////////////////////////////////
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
Function ButtonProc_CalculateP0Ec(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_CalculateP0Ec","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "CalculateP0Ec()"
end
Proc CalculateP0Ec()
	RQL_Event("proc","CalculateP0Ec","",1) // RQL29
   	// === Tip Antenna parameters ===
    	Variable/G omega0_uV_pe = 80//233           // [µeV] Principle resonance of tip antenna
    	Variable/G alpha_pe = 0.6//0.7
    	variable/G switch_antena_pe = 1 		   // 1: with antena; 0: without antena

    // === Tip Junction parameters ===
    	Variable/G CJ_pe = 3.5// [fF]
    Variable/G Ic_pe = 1.6// [nA], critical current
    	Variable/G Renv_pe = 30//31             // Vaccum impedance 376.73 [Ohm]

    // === Enviroment Temperature  ===
    	Variable/G T_pe = 0.065//0.065//1.5                 // [K]

    // === Energy calculation parameters  ===
    	Variable/G Emax_uV_pe = 2000             // [µeV], the energy range to calculate [-Emax_uV, +Emax_uV]
    										//Note that, if the EC [= (2e)^2/2CJ] is too large, the Emax_uV should be increase to avoid unphysical oscillation
    Variable/G NE_pe = 8001             // 0.5 micro-eV output steps

    // === frquency parameters (integrated out)  ===
    Variable/G NW_pe = 24001            // 4 micro-eV steps on the signed frequency grid
    Variable/G Coff_freq_pe = 24        // +/-48 meV cutoff
    	Variable/G nMax_pe = 300			// Maximum eignenumber of vn (sum n from 0 to nMax)

    	variable/G enforceornot_p0_pe = 0


    // === Legacy iteration settings kept for compatibility with saved panels
    	Variable/G MaxIter_pe = 500//500
    	Variable/G tol_pe = 1e-3

     	variable/G SISon_pe = 1


     	variable/G DCB_n_pe = 50
     	variable/G DCB_ornot_pe = 0

    	CalculateP0E_auto()


    Display/N=PEthoerycalculation;modifygraph width=1100,height=900

	Display/HOST=#/W=(0.05,0.05,0.35,0.25);appendtograph p0_E;
	ModifyGraph log(left)=1,mirror=2,fSize=12;
	Label left "\\$WMTEX$ P_0 (E) \\ \\ \\rm{(eV^{-1})} \\$/WMTEX$ ";DelayUpdate
	Label bottom "Energy (eV)"


	setActiveSubwindow ##;
	Display/HOST=#/W=(0.35,0.05,0.65,0.25);appendtograph pn_E p0_E;appendtograph/R Pn_E
	ModifyGraph mirror(bottom)=2,fSize=12;
	Label left "\\$WMTEX$ P_0 (E), P_N (E)  \\ \\ \\rm{(eV^{-1})} \\$/WMTEX$ ";DelayUpdate
	Label bottom "Energy (eV)"
	ModifyGraph rgb(PN_E)=(0,0,0);ModifyGraph lstyle(PN_E#1)=1,rgb(PN_E#1)=(29524,1,58982);ModifyGraph axRGB(right)=(29524,1,58982),tlblRGB(right)=(29524,1,58982),alblRGB(right)=(29524,1,58982)
	Legend/C/N=text0/J/F=0/B=1/X=0.00/Y=0.00 "\\Z12\\s(P0_E) \\$WMTEX$ P_0\\ (E) \\$/WMTEX$\r\\s(PN_E) \\$WMTEX$ P_N\\ (E) \\$/WMTEX$\r\\s(PN_E#1) \\$WMTEX$ P_N\\ (E) \\$/WMTEX$"

	setActiveSubwindow ##;
	Display/HOST=#/W=(0.65,0.05,0.95,0.25);appendtograph p0_E_conv;
	ModifyGraph log(left)=1,mirror=2,fSize=12;DelayUpdate
	Label left "\\$WMTEX$ P(E) \\ \\ \\rm{(eV^{-1})} \\$/WMTEX$ ";DelayUpdate
	Label bottom "Energy (eV)"
	ModifyGraph lsize=2, rgb=(0,0,0)

	setActiveSubwindow ##;
	Display/HOST=#/W=(0.05,0.3,0.5,0.75);appendtograph IV_pe;
	ModifyGraph mirror=2,fSize=12;
	Label left "\\$WMTEX$ I \\$/WMTEX$ (A) ";
	Label bottom "Bias (V)"
	ModifyGraph lsize=2,rgb=(0,0,65535)


	setActiveSubwindow ##;
	Display/HOST=#/W=(0.5,0.3,0.95,0.75);appendtograph dIdV_pe;
	ModifyGraph mirror=2,fSize=12;
	Label left "\\$WMTEX$ dI/dV \\$/WMTEX$ (S) ";
	Label bottom "Bias (V)"
	ModifyGraph lsize=2,rgb=(0,0,65535)


	setActiveSubwindow ##;
	make/N=1/o dIdV_dcb=nan
	Display/HOST=#/W=(0.05,0.8,0.95,0.98);appendtograph dIdV_dcb;
	ModifyGraph mirror=2,fSize=12;
	Label left "\\$WMTEX$ dI/dV \\$/WMTEX$ (S) ";
	Label bottom "Bias (V)"


	setActiveSubwindow ##;
	TextBox/C/N=text0/F=0/B=1/A=MC/X=3.00/Y=22.00 "\\Z20S-I-S junction spectrum"
	TextBox/C/N=text1/F=0/B=1/A=MT/X=2.50/Y=0.50 "\\Z20P(E) function calculation"
	TextBox/C/N=text2/F=0/B=1/A=MB/X=2.50/Y=22.0 "\\Z20N-I-N junction spectrum"


	Button turnoffls3d title="BACK",size={45,12},valueColor=(0,0,0),fColor=(1,65535,33232),proc=ButtonProc_lsturnoff3d,pos={1050,5}
	Button dcb proc=ButtonProc_PE_dcb,pos={901,710},size={120,14},title="Caculate DCB"

	Button b1 proc=ButtonProc_PE_saveantenamode,title="Examaple \r #1",size={70,60},pos={1026,58}
	Button b2 proc=ButtonProc_PE_save2,title="Examaple \r #2",size={70,60},pos={1026,120}
	Button b3 proc=ButtonProc_PE_save3,title="Examaple \r #3",size={70,60},pos={1026,182}
	Button b4 proc=ButtonProc_PE_save4,title="Examaple \r #4",size={70,60},pos={1026,182+62}

	Button bdcbbatch proc=ButtonProc_PE_CalculateDCBc,title="Batch DCB",size={100,20},pos={918,822}
	Button bdcbbatch2 proc=ButtonProc_PE_dcbbatchexample,title="e.g.",size={40,20},pos={1025,822}

	SetDrawEnv xcoord= axrel,ycoord= axrel,fillbgc= (1,34817,52428),fillfgc= (1,34817,52428),fillpat= 3,linethick= 0.00;
	DrawRect 0.00181,-1.11111111111072e-05,0.14481818,0.059866;SetDrawEnv textrgb= (39321,1,1);DrawText 0.0334,0.01888,"λ/4-Tip Antenna"
	SetVariable setv3 value=switch_antena_pe,proc=SetVarProc_pe,limits={0,1,1},title="Antenna on?",size={85,14},pos={5,18}
	SetVariable setv1 value=omega0_uV_pe,proc=SetVarProc_pe,limits={10,inf,10},title="\\$WMTEX$ \omega_{0}^{\rm{Antenna}} \\$/WMTEX$ (ueV)",size={150,14},pos={5,37}
	SetVariable setv2 value=alpha_pe,proc=SetVarProc_pe,limits={0.01,inf,0.1},title="\\$WMTEX$ \alpha \\$/WMTEX$",size={65,14},pos={91,18}


	SetDrawEnv xcoord= axrel,ycoord= axrel,fillbgc= (65535,49151,49151),fillfgc= (65535,49151,49151),fillpat= 3,linethick= 0.00;
	DrawRect 0.149,0.0011,0.366636363636366,0.059866
	SetVariable setv4 value=CJ_pe,proc=SetVarProc_pe,limits={0.00000001,inf,1},title="\\$WMTEX$ C_J\\$/WMTEX$ (fF)",fSize=16,size={120,14},pos={166,2}
	SetVariable setv5 value=Ic_pe,proc=SetVarProc_pe,limits={0.000000000000001,inf,1},title="\\$WMTEX$ I_c \\$/WMTEX$ (nA)",fSize=16,pos={158,286},size={130,23}
	SetVariable setv6 value=Renv_pe,proc=SetVarProc_pe,limits={0.000001,inf,10},title="\\$WMTEX$ R(\omega = 0) \\$/WMTEX$ (Ω)",fSize=16,size={160,14},pos={166,30}
	SetVariable setv7 value=T_pe,proc=SetVarProc_pe,limits={0.0000001,inf,0.01},title="\\$WMTEX$ T \\$/WMTEX$ (K)",fSize=16,size={110,14},pos={291,2}


	SetDrawEnv xcoord= axrel,ycoord= axrel,fillbgc= (39321,39321,39321),fillfgc= (39321,39321,39321),fillpat= 3,linethick= 0.00;
	DrawRect 0.3672722,0.0277666666666667,0.664,0.0587548888888889;SetDrawEnv textrgb= (39321,1,1);SetDrawEnv fsize= 10;DrawText 0.462627272727272,0.041,"Simulated Data Parameters"
	SetVariable setv8 value=Emax_uV_pe,proc=SetVarProc_pe,limits={100,inf,100},title="Data range: \\$WMTEX$ ±E_{\rm{max}} \\$/WMTEX$ (ueV)",size={160,14},pos={420,37}
	SetVariable setv9 help={"Broadened spectrum points. Even counts use one fewer point to include zero energy."},value=NE_pe,proc=SetVarProc_pe,limits={100,inf,100},title="Point Number: \\$WMTEX$ N(E) \\$/WMTEX$",pos={586,37},size={140,14}

	SetDrawEnv xcoord= axrel,ycoord= axrel,fillbgc= (19675,39321,1),fillfgc= (19675,39321,1),fillpat= 3,linethick= 0.00;
	DrawRect 0.694545,0.0011,0.843,0.059866;SetDrawEnv textrgb= (39321,1,1);DrawText 0.7299,0.01888,"Precision of \\$WMTEX$ P_0(E) \\$/WMTEX$"
	SetVariable setv10 help={"Minimum signed frequency points. The bare P0 grid is automatically refined. See wave notes for actual steps."},value=NW_pe,proc=SetVarProc_pe,limits={100,inf,100},title="\\$WMTEX$ N(\omega) \\$/WMTEX$",pos={767,18},size={70,14}
	SetVariable setv11 value=Coff_freq_pe,proc=SetVarProc_pe,limits={1,inf,1},title="Integ. Range(\\$WMTEX$ n*E_{\rm{max}} \\$/WMTEX$) [ueV]",size={160,14},pos={767,37}
	SetVariable setv12 disable=2,help={"Unused by phase quadrature. Kept for older experiments."},value=nMax_pe,proc=SetVarProc_pe,limits={100,inf,100},title="Matsu \\$WMTEX$ n_{\rm{max}} \\$/WMTEX$",pos={838,18},size={90,14}

	SetVariable setv13 help={"Optional reflection of the displayed bare distribution only. The Gaussian-broadened P(E) has no such symmetry."},value=enforceornot_p0_pe,proc=SetVarProc_pe,limits={0,1,1},title="Reflect bare P0(-E)?",size={150,14},pos={206,172}

	SetDrawEnv xcoord= axrel,ycoord= axrel,fillbgc= (1,34817,52428),fillfgc= (1,34817,52428),fillpat= 3,linethick= 0.00;
	DrawRect 0.845454545454546,0.0011,0.947272727272727,0.059866;SetDrawEnv textrgb= (39321,1,1);DrawText 0.848181818,0.01888,"Legacy (inactive)"
	SetVariable setv14 disable=2,help={"Unused by phase quadrature. Kept for older experiments."},value=MaxIter_pe,limits={50,inf,10},title="Max. Inter",size={100,14},pos={940,18}
	variable/G tol_pe_exp = -3
	SetVariable setv15 disable=2,help={"Unused by phase quadrature. Kept for older experiments."},value=tol_pe_exp,limits={-11,0,1},title="\\$WMTEX$ e^{\rm{tolerance}} \\$/WMTEX$",size={100,14},pos={940,37}

	SetVariable setv16 value=SISon_pe,limits={0,1,1},title="Calculate SIS?",size={130,14},fSize=12,pos={890,260}

	SetVariable setv17 value=DCB_n_pe,limits={10,inf,10},title="\\$WMTEX$ N \\$/WMTEX$",pos={280,710},size={80,14},fSize=12
	SetVariable setv18 value=DCB_ornot_pe,limits={0,1,1},title="Calculate DCB?",size={130,14},fSize=12, pos={130,710}

	tilewindows/WINS=winname(0,1)/R/w=(3,0,83,85)/A=(1,1)
end






Function SetVarProc_peic(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_peic","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
    CalculateP0E_auto()
End

Function SetVarProc_pe(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_pe","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29
    CalculateP0E_auto()
End

Function CalculateP0E_auto()
    NVAR omega0_uV_pe,alpha_pe,switch_antena_pe,CJ_pe,Ic_pe,Renv_pe,T_pe
    NVAR Emax_uV_pe,NE_pe,NW_pe,Coff_freq_pe,enforceornot_p0_pe,SISon_pe
    Variable/G DCB_ornot_pe,DCB_n_pe
    RQPE_Pair(T_pe,omega0_uV_pe,alpha_pe,switch_antena_pe,CJ_pe,Ic_pe,Renv_pe,Emax_uV_pe,NE_pe,NW_pe,Coff_freq_pe,enforceornot_p0_pe,SISon_pe)
    if (DCB_ornot_pe == 1)
        Wave P0_E_conv
        SimulateDCB_IV(P0_E_conv,3000,T_pe,1e-6*Emax_uV_pe/3,DCB_n_pe)
    endif
End


Function ButtonProc_PE_saveantenamode(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_PE_saveantenamode","ctrlName="+RQL_S(ctrlName),1) // RQL29


	// === Tip Antenna parameters ===
    	Variable/G omega0_uV_pe = 80//233           // [µeV] Principle resonance of tip antenna
    	Variable/G alpha_pe = 0.6//0.7
    	variable/G switch_antena_pe = 1 		   // 1: with antena; 0: without antena

    // === Tip Junction parameters ===
    	Variable/G CJ_pe = 3.5// [fF]
    Variable/G Ic_pe = 1.6// [nA], critical current
    	Variable/G Renv_pe = 30//31             // Vaccum impedance 376.73 [Ohm]

    // === Enviroment Temperature  ===
    	Variable/G T_pe = 0.065//0.065//1.5                 // [K]

    // === Energy calculation parameters  ===
    	Variable/G Emax_uV_pe = 2000             // [µeV], the energy range to calculate [-Emax_uV, +Emax_uV]
    										//Note that, if the EC [= (2e)^2/2CJ] is too large, the Emax_uV should be increase to avoid unphysical oscillation
    Variable/G NE_pe = 8001             // 0.5 micro-eV output steps

    // === frquency parameters (integrated out)  ===
    Variable/G NW_pe = 24001            // 4 micro-eV steps on the signed frequency grid
    Variable/G Coff_freq_pe = 24        // +/-48 meV cutoff
    	Variable/G nMax_pe = 300			// Maximum eignenumber of vn (sum n from 0 to nMax)

    	variable/G enforceornot_p0_pe = 0


    // === Legacy iteration settings kept for compatibility with saved panels
    	Variable/G MaxIter_pe = 500//500
    	Variable/G tol_pe = 1e-3

     	variable/G SISon_pe = 1

     	CalculateP0E_auto()
end



Function ButtonProc_PE_DCB(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_PE_DCB","ctrlName="+RQL_S(ctrlName),1) // RQL29

		// === Tip Antenna parameters ===
    	Variable/G omega0_uV_pe //= 80//233           // [µeV] Principle resonance of tip antenna
    	Variable/G alpha_pe // = 0.6//0.7
    	variable/G switch_antena_pe //= 1 		   // 1: with antena; 0: without antena

    // === Tip Junction parameters ===
    	Variable/G CJ_pe //= 3.5// [fF]
    	Variable/G Ic_pe //= 1.6// [nA], critical current
	RQL_Event("state","ButtonProc_PE_DCB","omega0_uV_pe="+RQL_N(omega0_uV_pe) + ", " + "alpha_pe="+RQL_N(alpha_pe) + ", " + "switch_antena_pe="+RQL_N(switch_antena_pe) + ", " + "CJ_pe="+RQL_N(CJ_pe) + ", " + "Ic_pe="+RQL_N(Ic_pe),1) // RQL29
    	Variable/G Renv_pe //= 30//31             // Vaccum impedance 376.73 [Ohm]

    // === Enviroment Temperature  ===
    	Variable/G T_pe //= 0.065//0.065//1.5                 // [K]

    // === Energy calculation parameters  ===
    	Variable/G Emax_uV_pe //= 2000             // [µeV], the energy range to calculate [-Emax_uV, +Emax_uV]
    										//Note that, if the EC [= (2e)^2/2CJ] is too large, the Emax_uV should be increase to avoid unphysical oscillation
    	Variable/G NE_pe //= 1000                  // Energy points

    // === frquency parameters (integrated out)  ===
    	Variable/G NW_pe //= 3000//              // Frequency points
	RQL_Event("state","ButtonProc_PE_DCB","Renv_pe="+RQL_N(Renv_pe) + ", " + "T_pe="+RQL_N(T_pe) + ", " + "Emax_uV_pe="+RQL_N(Emax_uV_pe) + ", " + "NE_pe="+RQL_N(NE_pe) + ", " + "NW_pe="+RQL_N(NW_pe),1) // RQL29
    	Variable/G Coff_freq_pe //= 3            // Paramter determine the integration upper limit
    	Variable/G nMax_pe //= 300			// Maximum eignenumber of vn (sum n from 0 to nMax)

    	variable/G enforceornot_p0_pe //= 0


    // === Legacy iteration settings kept for compatibility with saved panels
    	Variable/G MaxIter_pe //= 500//500
    	Variable/G tol_pe //= 1e-3

	RQL_Event("state","ButtonProc_PE_DCB","Coff_freq_pe="+RQL_N(Coff_freq_pe) + ", " + "nMax_pe="+RQL_N(nMax_pe) + ", " + "enforceornot_p0_pe="+RQL_N(enforceornot_p0_pe) + ", " + "MaxIter_pe="+RQL_N(MaxIter_pe) + ", " + "tol_pe="+RQL_N(tol_pe),1) // RQL29
     	variable/G SISon_pe //= 1

     	variable/G DCB_n_pe // =

	RQL_Event("state","ButtonProc_PE_DCB","SISon_pe="+RQL_N(SISon_pe) + ", " + "DCB_n_pe="+RQL_N(DCB_n_pe),1) // RQL29
		wave p0_E_conv = $"p0_E_conv"
		SimulateDCB_IV(p0_E_conv, 3000, T_pe, 10^(-6)*Emax_uV_pe/(2*1.5), DCB_n_pe)
end

Function ButtonProc_PE_save2(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_PE_save2","ctrlName="+RQL_S(ctrlName),1) // RQL29
	// === Tip Antenna parameters ===
    	Variable/G omega0_uV_pe = 233           // [µeV] Principle resonance of tip antenna
    	Variable/G alpha_pe = 0.7
    	variable/G switch_antena_pe = 1 		   // 1: with antena; 0: without antena

    // === Tip Junction parameters ===
    	Variable/G CJ_pe = 3.5// [fF]
    Variable/G Ic_pe = 1.6// [nA], critical current
    	Variable/G Renv_pe = 376.73//31             // Vaccum impedance 376.73 [Ohm]

    // === Enviroment Temperature  ===
    	Variable/G T_pe = 0.065//0.065//1.5                 // [K]

    // === Energy calculation parameters  ===
    	Variable/G Emax_uV_pe = 2000             // [µeV], the energy range to calculate [-Emax_uV, +Emax_uV]
    										//Note that, if the EC [= (2e)^2/2CJ] is too large, the Emax_uV should be increase to avoid unphysical oscillation
    	Variable/G NE_pe = 1000                  // Energy points

    // === frquency parameters (integrated out)  ===
    	Variable/G NW_pe = 1000//              // Frequency points
    	Variable/G Coff_freq_pe = 3            // Paramter determine the integration upper limit
    	Variable/G nMax_pe = 300			// Maximum eignenumber of vn (sum n from 0 to nMax)

    	variable/G enforceornot_p0_pe = 0


    // === Legacy iteration settings kept for compatibility with saved panels
    	Variable/G MaxIter_pe = 500//500
    	Variable/G tol_pe = 1e-3

     	variable/G SISon_pe = 1

     	CalculateP0E_auto()
end


Function ButtonProc_PE_save3(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_PE_save3","ctrlName="+RQL_S(ctrlName),1) // RQL29
	// === Tip Antenna parameters ===
    	Variable/G omega0_uV_pe = 120           // [µeV] Principle resonance of tip antenna
    	Variable/G alpha_pe = 0.75
    	variable/G switch_antena_pe = 1 		   // 1: with antena; 0: without antena

    // === Tip Junction parameters ===
    	Variable/G CJ_pe = 7// [fF]
    	Variable/G Ic_pe = 0.66// [nA], critical current
    	Variable/G Renv_pe = 376.73//31             // Vaccum impedance 376.73 [Ohm]

    // === Enviroment Temperature  ===
    	Variable/G T_pe = 0.092//0.065//1.5                 // [K]

    // === Energy calculation parameters  ===
    	Variable/G Emax_uV_pe = 2000             // [µeV], the energy range to calculate [-Emax_uV, +Emax_uV]
    										//Note that, if the EC [= (2e)^2/2CJ] is too large, the Emax_uV should be increase to avoid unphysical oscillation
    	Variable/G NE_pe = 1000                  // Energy points

    // === frquency parameters (integrated out)  ===
    	Variable/G NW_pe = 1000//              // Frequency points
    	Variable/G Coff_freq_pe = 3            // Paramter determine the integration upper limit
    	Variable/G nMax_pe = 300			// Maximum eignenumber of vn (sum n from 0 to nMax)

    	variable/G enforceornot_p0_pe = 0


    // === Legacy iteration settings kept for compatibility with saved panels
    	Variable/G MaxIter_pe = 500//500
    	Variable/G tol_pe = 1e-3

     	variable/G SISon_pe = 1

     	CalculateP0E_auto()
end

Function ButtonProc_PE_save4(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_PE_save4","ctrlName="+RQL_S(ctrlName),1) // RQL29
	// === Tip Antenna parameters ===
    	Variable/G omega0_uV_pe = 120           // [µeV] Principle resonance of tip antenna
    	Variable/G alpha_pe = 0.75
    	variable/G switch_antena_pe = 0 		   // 1: with antena; 0: without antena

    // === Tip Junction parameters ===
    	Variable/G CJ_pe = 100// [fF]
    Variable/G Ic_pe = 3.89462// [nA], critical current
    	Variable/G Renv_pe = 31//31             // Vaccum impedance 376.73 [Ohm]

    // === Enviroment Temperature  ===
    	Variable/G T_pe = 1.5//0.065//1.5                 // [K]

    // === Energy calculation parameters  ===
    	Variable/G Emax_uV_pe = 800             // [µeV], the energy range to calculate [-Emax_uV, +Emax_uV]
    										//Note that, if the EC [= (2e)^2/2CJ] is too large, the Emax_uV should be increase to avoid unphysical oscillation
    	Variable/G NE_pe = 1000                  // Energy points

    // === frquency parameters (integrated out)  ===
    	Variable/G NW_pe = 1000//              // Frequency points
    	Variable/G Coff_freq_pe = 3            // Paramter determine the integration upper limit
    	Variable/G nMax_pe = 300			// Maximum eignenumber of vn (sum n from 0 to nMax)

    	variable/G enforceornot_p0_pe = 0


    // === Legacy iteration settings kept for compatibility with saved panels
    	Variable/G MaxIter_pe = 500//500
    	Variable/G tol_pe = 1e-3

     	variable/G SISon_pe = 1

     	CalculateP0E_auto()
end


Function ButtonProc_PE_CalculateDCBc(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_PE_CalculateDCBc","ctrlName="+RQL_S(ctrlName),1) // RQL29
	execute "CalculateDCBc()"
end

Proc CalculateDCBc(startT,deltaT,EndT)
	variable startT = 0.1 //(K)
	variable deltaT = 0.2 // (K)
	variable EndT = 50.2 //(K)
	Prompt startT,"Start T (K)"
	Prompt deltaT,"delta T (K)"
	Prompt EndT,"End T (K)"
	RQL_Event("args","CalculateDCBc","startT="+RQL_N(startT) + ", " + "deltaT="+RQL_N(deltaT) + ", " + "EndT="+RQL_N(EndT),1) // RQL29
	CalculateDCB(startT,deltaT,EndT)
end

Function CalculateDCB(startT,deltaT,EndT)
    Variable startT,deltaT,EndT
    if (numtype(startT+deltaT+EndT) || startT<=0 || deltaT<=0 || EndT<startT)
        Abort "Use positive temperatures and step with end T at or above start T."
    endif
    Variable/G T_pe,DCB_ornot_pe,DCB_n_pe
    NVAR Emax_uV_pe
    Variable rqIdx,rqLast=floor((EndT-startT)/deltaT+1e-10)
    String rqName
    if (DCB_n_pe<2)
        DCB_n_pe=50
    endif
    for (rqIdx=0;rqIdx<=rqLast;rqIdx+=1)
        T_pe=startT+deltaT*rqIdx
        CalculateP0E_auto()
        if (DCB_ornot_pe!=1)
            Wave P0_E_conv
            SimulateDCB_IV(P0_E_conv,3000,T_pe,1e-6*Emax_uV_pe/3,DCB_n_pe)
        endif
        Wave dIdV_DCB
        rqName="DCB_"+num2istr(rqIdx+1)
        Duplicate/O dIdV_DCB $rqName
        Print "Completed temperature",T_pe,"K, index",rqIdx
    endfor
End

Function ButtonProc_PE_dcbbatchexample(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_PE_dcbbatchexample","ctrlName="+RQL_S(ctrlName),1) // RQL29
	// === Tip Antenna parameters ===
    	Variable/G omega0_uV_pe = 120           // [µeV] Principle resonance of tip antenna
    	Variable/G alpha_pe = 0.75
    	variable/G switch_antena_pe = 0 		   // 1: with antena; 0: without antena

    // === Tip Junction parameters ===
    	Variable/G CJ_pe = 3.5// [fF]
    Variable/G Ic_pe = 1.6// [nA], critical current
    	Variable/G Renv_pe = 100//31             // Vaccum impedance 376.73 [Ohm]

    // === Enviroment Temperature  ===
    	//Variable/G T_pe = 1.5//0.065//1.5                 // [K]

    // === Energy calculation parameters  ===
    	Variable/G Emax_uV_pe = 30000             // [µeV], the energy range to calculate [-Emax_uV, +Emax_uV]
    										//Note that, if the EC [= (2e)^2/2CJ] is too large, the Emax_uV should be increase to avoid unphysical oscillation
    	Variable/G NE_pe = 3000                  // Energy points

    // === frquency parameters (integrated out)  ===
    	Variable/G NW_pe = 3000//              // Frequency points
    	Variable/G Coff_freq_pe = 10            // Paramter determine the integration upper limit
    	Variable/G nMax_pe = 300			// Maximum eignenumber of vn (sum n from 0 to nMax)

    	variable/G enforceornot_p0_pe = 0


    // === Legacy iteration settings kept for compatibility with saved panels
    	Variable/G MaxIter_pe = 500//500
    	Variable/G tol_pe = 1e-3

     	variable/G SISon_pe = 0

     	CalculateDCB(0.1,0.2,50.2)
end


Function MinEnvelopeFilter(wave1, outputWave, window1)
    Wave wave1
    Wave outputWave
    Variable window1

    Variable N = numpnts(wave1)
    Variable i, j, lo, hi, minval

    for(i = 0; i < N; i += 1)
        lo = max(0, i - window1)
        hi = min(N - 1, i + window1)

        minval = wave1[lo]
        for(j = lo+1; j <= hi; j += 1)
            if(wave1[j] < minval)
                minval = wave1[j]
            endif
        endfor
        outputWave[i] = minval
    endfor
End


Function CutWave_EcenteredRange(sourceWave)
	wave sourceWave
	Variable xmin = DimOffset(sourceWave, 0)
	Variable dx = DimDelta(sourceWave, 0)
	Variable N = DimSize(sourceWave, 0)
	Variable xmax = xmin + dx * (N - 1)

	Variable Emin = -xmin
	Variable Emax = xmax

	Variable cut_min = -Emin / 2
	Variable cut_max = Emax / 2

	Variable idx_low = ceil((cut_min - xmin) / dx)
	Variable idx_high = floor((cut_max - xmin) / dx)
	Variable Ncut = idx_high - idx_low + 1

	//if (Ncut <= 0)
	//	Print "Error: Cut range is invalid."
	//	Return -2
	//endif

	Make/D/O/N=(Ncut)/FREE tempCut
	tempCut = sourceWave[p + idx_low]

	Duplicate/O tempCut $nameofwave(sourceWave)
	SetScale/I x, cut_min, cut_max,"", $nameofwave(sourceWave)

	//Print "Cut wave generated:", newWaveName
	//Return 0
End

/////////////////////////////////////////////////////////////////////////////////////
//NIN tunneling simulate Dynamical Coulomb blockade
//Calculate the eq.(1) of PRL 110, 157003 (2013)
/////////////////////////////////////////////////////////////////////////////////////

Function SimulateDCB_IV(Pconv, RT, T, Vrange, NV)
    Wave Pconv //P(E) function
    Variable RT //Junction resistance (Ohm)
    variable T //Temperature (K)
    variable Vrange // Bias range for calculation [-Vrang, Vrange] (V)
    Variable NV // Number of point

    Variable Emin=DimOffset(Pconv,0),dE=DimDelta(Pconv,0),NE=DimSize(Pconv,0)
    Variable e=1.602e-19,betaT=1/(8.617e-5*T),i
    if (NV<2 || NV!=trunc(NV) || T<=0 || RT<=0 || Vrange<=0 || NE<2 || dE<=0)
        Abort "Check the DCB temperature, resistance and grids."
    endif
    // Regroup the same finite double sum by m=j-k before sweeping bias.
    // At 8001 energies this avoids evaluating 50*8001^2 Fermi factors.
    Make/FREE/D/N=(NE) rqFermi,rqReversed
    rqFermi=1/(1+exp(betaT*(Emin+p*dE)))
    rqReversed=Pconv[NE-1-p]
    Convolve rqFermi,rqReversed
    Make/FREE/D/N=(2*NE-1) rqSum
    Make/D/O/N=(NV) Vbias,IV_DCB,IV_DCB2,IV_DCB1
    SetScale/I x,-Vrange,Vrange,"V",Vbias,IV_DCB,IV_DCB1,IV_DCB2
    Vbias=x
    for(i=0;i<NV;i+=1)
        rqSum=rqReversed*(1-1/(1+exp(betaT*((p-NE+1)*dE+Vbias[i]))))
        IV_DCB1[i]=sum(rqSum)*dE^2
    endfor
    IV_DCB2=IV_DCB1[NV-1-p]
    IV_DCB=(1/(6.19933e+18))*e*(IV_DCB1-IV_DCB2)/(e^2*RT)
    Duplicate/O IV_DCB dIdV_DCB
    Differentiate dIdV_DCB
End

//////////////////////////////////////////////////////////////////////////////////
//Individual P(E) theory calculation
//////////////////////////////////////////////////////////////////////////////////
Function CalculateP0E(T)
    Variable T
    // Legacy standalone preset: antenna off, 100 ohm, +/-30 meV, no SIS calculation.
    RQPE_Pair(T,233,0.7,0,3.5,1.6,100,30000,3000,3000,10,0,0)
End

//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************
//********************************************************************************************************************************************************




/////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////
// Simulate RCSJ Model for Supercurrent
/////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////

Function ButtonProc_RCSJ(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","ButtonProc_RCSJ","ctrlName="+RQL_S(ctrlName),1) // RQL29
	Execute "RCSJc()"
end
Proc RCSJc(TT,beta_c,sm,current)
	variable TT = 0.5 // Temperature (K)
	variable beta_c = 2 // Stewart–McCumber parameter
	variable sm = 10 // smooth number
	variable current = 1 // Normalized drive current （Ic）

	Prompt TT,"Temperature (K)"
	Prompt beta_c,"\\$WMTEX$ \\beta_{c} \\$/WMTEX$ :Stewart–McCumber parameter"
	Prompt sm,"smooth"
	Prompt current," Normalized drive current （Ic）"
	RQL_Event("args","RCSJc","TT="+RQL_N(TT) + ", " + "beta_c="+RQL_N(beta_c) + ", " + "sm="+RQL_N(sm) + ", " + "current="+RQL_N(current),1) // RQL29


	variable/G TT_RCSJ = TT
	variable/G beta_c_RCSJ = beta_c
	variable/G sm_RCSJ = sm
	variable/G current_RCSJ = current
	variable/G TT_RCSJ_V = TT


	SimulateRCSJ_IV_Hysteresis_Realistic(TT,beta_c,sm)
	SimulateRCSJ_voltage_vs_Time(TT,current,beta_c)


	display/N=RCSJIVcurveandvoltagesimu I_array vs V_avg;
	modifygraph width=700,height=450;
	ModifyGraph margin(top)=350;
	Label bottom "\\Z16Voltage (\\$WMTEX$ I_{c}R \\$/WMTEX$)";
	Label left "\\Z16Current (\\$WMTEX$ I_{c} \\$/WMTEX$)";
	ModifyGraph fSize=16
	duplicate/o V_avg color_Vavg
	variable ico = dimsize(color_Vavg,0)/4
	color_Vavg = 1
	do
		color_Vavg[ico]=0
 		ico+=1
	while(ico<3*dimsize(color_Vavg,0)/4)
	ModifyGraph zColor(I_array)={color_Vavg,*,*,RedWhiteBlue256,0}
	TextBox/C/N=text0/F=0/A=RB/X=0.00/Y=5.00 "\\Z16\\K(0,0,65535)Forward\r\\Z16\\K(65535,0,0)Backward\r\\Z16\\K(0,0,0)0 \\K(0,0,65535)--> \\K(0,0,0)\$WMTEX$ +I_{max} \$/WMTEX$ \\K(65535,0,0)--> \\K(0,0,0)\$WMTEX$ -I_{max} \$/WMTEX$ \\K(0,0,65535)--> \\K(0,0,0)0"

	make/n=2/o RCSJindicator
	setscale/I x,-1.5,1.5,"",RCSJindicator
	RCSJindicator = current
	appendtograph RCSJindicator
	ModifyGraph lstyle(RCSJindicator)=7,rgb(RCSJindicator)=(21845,21845,21845)

	///////////////////////////////////////////////
	Display/HOST=#/W=(0.02,0.05,0.98,0.4);
	appendtograph voltage
	Label left "\\Z16Voltage (\\$WMTEX$ I_{c}R \\$/WMTEX$)"
	Label bottom "\\Z16Time (\\$WMTEX$ \\frac{ℏ}{2eI_{c}R} \\$/WMTEX$)"
	ModifyGraph fSize=16




	setActiveSubwindow ##;


	SetVariable set1 win=RCSJIVcurveandvoltagesimu, title="\\$WMTEX$ T \\$/WMTEX$ (K)",pos={165,8},size={100,15},value=TT_RCSJ,limits={0,inf,0.1},proc=SetVarProc_RCSJ
	SetVariable set2 win=RCSJIVcurveandvoltagesimu, title="\\$WMTEX$ \beta_{c} \\$/WMTEX$",pos={300,8},size={100,15},value=beta_c_RCSJ,limits={0,inf,0.1},proc=SetVarProc_RCSJ
	SetVariable set3 win=RCSJIVcurveandvoltagesimu, title="I/\\$WMTEX$ I_{c} \\$/WMTEX$",pos={420,8},size={100,15},value=current_RCSJ,limits={-inf,inf,0.02},proc=SetVarProc_RCSJ2
	SetVariable set4 win=RCSJIVcurveandvoltagesimu, title="smooth",pos={555,8},size={100,8},value=sm_RCSJ,limits={0,inf,1},proc=SetVarProc_RCSJ

	SetVariable set5 win=RCSJIVcurveandvoltagesimu, title="\\$WMTEX$ T_{Voltage only} \\$/WMTEX$ (K)",pos={420,28},size={100,15},value=TT_RCSJ_V,limits={0,inf,0.1},proc=SetVarProc_RCSJ2

	Button turnoffls3d title="BACK",size={45,12},valueColor=(0,0,0),fColor=(1,65535,33232),pos={786,5},proc=ButtonProc_lsturnoff3d
	tilewindows/WINS=winname(0,1)/R/A=(1,1)/w=(3,1,50,100)
	//ckfig_child(winname(0,1))
end


Function SetVarProc_RCSJ(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_RCSJ","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29


	variable/G TT_RCSJ
	variable/G beta_c_RCSJ
	variable/G sm_RCSJ
	variable/G current_RCSJ

	variable/G TT_RCSJ_V

	if (CmpStr(ctrlName,"set1")==0)
		TT_RCSJ_V = TT_RCSJ
	endif
	SimulateRCSJ_IV_Hysteresis_Realistic(TT_RCSJ,beta_c_RCSJ,sm_RCSJ)
	SimulateRCSJ_voltage_vs_Time(TT_RCSJ_V,current_RCSJ,beta_c_RCSJ)

end

Function SetVarProc_RCSJ2(ctrlName,varNum,varStr,varName) : SetVariableControl
	String ctrlName
	Variable varNum
	String varStr
	String varName
	RQL_Event("control","SetVarProc_RCSJ2","ctrlName="+RQL_S(ctrlName) + ", " + "varNum="+RQL_N(varNum) + ", " + "varStr="+RQL_S(varStr) + ", " + "varName="+RQL_S(varName),2) // RQL29


	variable/G TT_RCSJ
	variable/G beta_c_RCSJ
	variable/G sm_RCSJ
	variable/G current_RCSJ
	variable/G TT_RCSJ_V

	SimulateRCSJ_voltage_vs_Time(TT_RCSJ_V,current_RCSJ,beta_c_RCSJ)
	wave RCSJindicator = $"RCSJindicator"
	RCSJindicator = current_RCSJ
end


/////////////////////////////////////////////////////////////////////////////////////////
//Main Function #01 Simulate I(V) curve
/////////////////////////////////////////////////////////////////////////////////////////

Function SimulateRCSJ_IV_Hysteresis_Realistic(T,beta_c,sm)
    Variable T         // 温度 (K)
    Variable beta_c //= 8
    variable sm

    if (numtype(beta_c) || beta_c<=0 || numtype(T) || T<0)
        Abort "Choose positive beta_c and non-negative temperature."
    endif
    Variable tMax = 1000         // 增加演化时间以利于 retrap // Optimized parameter [Fix it]
    Variable dt = 0.05			 // Optimized parameter [Fix it]

    Variable N = tMax/dt + 1
    Variable i, j

    variable Imax = 1.5, dI = 0.01
    Variable numI = round((Imax - 0)/dI) + 1

    // ----- 物理常数 -----
    Variable kB = 1.380649e-23
    Variable phi0 = 2.067833848e-15
    Variable Ic = 3e-6   // 临界电流 (A)，用于计算噪声强度

    // ----- 噪声标准差（归一化单位） -----
    Variable noiseSTD = sqrt((4 * Pi * kB * T) / (phi0 * Ic * dt))

    // ----- 变量和数据 -----
    Make/O/D/N=(N) phi, dphi_dt, voltage
    SetScale/P x,0,1,"",voltage
    Make/O/N=(4*numI) I_array, V_avg

    // ----- Forward 扫描 -----
    for(i = 0; i < numI; i += 1)
        Variable current = 0 + i*dI
        I_array[i] = current

        phi[0] = 0
        dphi_dt[0] = 0

        for(j = 1; j < N; j += 1)
            Variable eta = noiseSTD * gnoise(1)

            Variable y1 = phi[j-1]
            Variable y2 = dphi_dt[j-1]

            Variable k1_1 = y2
            Variable k1_2 = (current + eta - sin(y1) - y2)/beta_c

            Variable k2_1 = y2 + 0.5*dt*k1_2
            Variable k2_2 = (current + eta - sin(y1 + 0.5*dt*k1_1) - k2_1)/beta_c

            Variable k3_1 = y2 + 0.5*dt*k2_2
            Variable k3_2 = (current + eta - sin(y1 + 0.5*dt*k2_1) - k3_1)/beta_c

            Variable k4_1 = y2 + dt*k3_2
            Variable k4_2 = (current + eta - sin(y1 + dt*k3_1) - k4_1)/beta_c

            phi[j] = y1 + (dt/6)*(k1_1 + 2*k2_1 + 2*k3_1 + k4_1)
            dphi_dt[j] = y2 + (dt/6)*(k1_2 + 2*k2_2 + 2*k3_2 + k4_2)
            voltage[j] = dphi_dt[j]
        endfor

        V_avg[i] = mean(voltage, round(0.7 * N), N-1)
    endfor

    // ----- Backward Scan -----
    for(i = 0; i < 2*numI; i += 1)
        // Two equal legs with shared endpoints, never beyond -Imax.
        current = (i < numI) ? Imax - i*dI : -(i-numI)*dI
        I_array[numI + i] = current

        // 使用 forward 扫描最终状态作为起点（真实 hysteresis）
        phi[0] = phi[N-1]
        dphi_dt[0] = dphi_dt[N-1]

        for(j = 1; j < N; j += 1)
             eta = noiseSTD * gnoise(1)

             y1 = phi[j-1]
             y2 = dphi_dt[j-1]

             k1_1 = y2
             k1_2 = (current + eta - sin(y1) - y2)/beta_c

             k2_1 = y2 + 0.5*dt*k1_2
             k2_2 = (current + eta - sin(y1 + 0.5*dt*k1_1) - k2_1)/beta_c

             k3_1 = y2 + 0.5*dt*k2_2
             k3_2 = (current + eta - sin(y1 + 0.5*dt*k2_1) - k3_1)/beta_c

             k4_1 = y2 + dt*k3_2
             k4_2 = (current + eta - sin(y1 + dt*k3_1) - k4_1)/beta_c

            phi[j] = y1 + (dt/6)*(k1_1 + 2*k2_1 + 2*k3_1 + k4_1)
            dphi_dt[j] = y2 + (dt/6)*(k1_2 + 2*k2_2 + 2*k3_2 + k4_2)
            voltage[j] = dphi_dt[j]
        endfor
        V_avg[numI + i] = mean(voltage, round(0.7 * N), N-1)
    endfor


    // ----- forward scan again-----

    for(i = 0; i < numI; i += 1)
        current = -Imax + i*dI
        I_array[3*numI + i] = current

        // 使用 forward 扫描最终状态作为起点（真实 hysteresis）
        phi[0] = phi[N-1]
        dphi_dt[0] = dphi_dt[N-1]

        for(j = 1; j < N; j += 1)
             eta = noiseSTD * gnoise(1)

             y1 = phi[j-1]
             y2 = dphi_dt[j-1]

             k1_1 = y2
             k1_2 = (current + eta - sin(y1) - y2)/beta_c

             k2_1 = y2 + 0.5*dt*k1_2
             k2_2 = (current + eta - sin(y1 + 0.5*dt*k1_1) - k2_1)/beta_c

             k3_1 = y2 + 0.5*dt*k2_2
             k3_2 = (current + eta - sin(y1 + 0.5*dt*k2_1) - k3_1)/beta_c

             k4_1 = y2 + dt*k3_2
             k4_2 = (current + eta - sin(y1 + dt*k3_1) - k4_1)/beta_c

            phi[j] = y1 + (dt/6)*(k1_1 + 2*k2_1 + 2*k3_1 + k4_1)
            dphi_dt[j] = y2 + (dt/6)*(k1_2 + 2*k2_2 + 2*k3_2 + k4_2)
            voltage[j] = dphi_dt[j]
        endfor
        V_avg[3*numI + i] = mean(voltage, round(0.7 * N), N-1)
    endfor

	if (sm == 0)
	else
		smooth sm,V_avg
	endif

    // ----- 显示 I–V 曲线 -----
    //Display I_array vs V_avg
    //Label bottom "Voltage (\\$WMTEX$ I_{c}R \\$/WMTEX$)"
    //Label left "Current (\\$WMTEX$ I_{c} \\$/WMTEX$)"

    //duplicate/o V_avg color_Vavg
    //wave color_Vavg = $"color_Vavg"
	//variable ico = dimsize(color_Vavg,0)/4
	//color_Vavg = 1
	//do
	//	color_Vavg[ico]=0
 	//	ico+=1
	//while(ico<3*dimsize(color_Vavg,0)/4)
	//ModifyGraph zColor(I_array)={color_Vavg,*,*,RedWhiteBlue256,0}

End

/////////////////////////////////////////////////////////////////////////////////////////
//Main Function #02 Simulate V(t) curve
/////////////////////////////////////////////////////////////////////////////////////////

Function SimulateRCSJ_voltage_vs_Time(TT,current,beta_c)
    Variable TT,current, beta_c
    if (numtype(beta_c) || beta_c<=0 || numtype(TT) || TT<0)
        Abort "Choose positive beta_c and non-negative temperature."
    endif
    variable tMax = 1000
    variable dt = 0.05
    Variable N, i,j
    // Make below declares all four wave references.


    N = tMax/dt + 1

    // ----- Allocate Waves -----
    Make/D/N=(N)/o phi, dphi_dt, I_bias, voltage
    SetScale/P x, 0, dt, voltage

    // ----- Initial Conditions -----
    phi[0] = 0
    dphi_dt[0] = 0
    I_bias[] = current


 	// ----- constant -----
    Variable Ic = 3e-6           // Ic (A) [set to 3 uA]
    Variable kB = 1.380649e-23   // Boltzmann constant (J/K)
    Variable phi0 = 2.067833848e-15 // Φ₀ (Wb)


    // ----- Calculate thermal noise standard deviation -----
    Variable noiseSTD = sqrt((4 * pi * kB * TT) / (phi0 * Ic * dt))


    // ----- time Evolution Loop (Euler method) -----
    	//for(i = 1; i < N; i += 1)

    	//    Variable eta = noiseSTD * gnoise(1)   // 高斯白噪声，均值0、方差1
    	//    Variable d2phi = I_bias[i-1] + eta - sin(phi[i-1]) - beta_c*dphi_dt[i-1]

    	//    d2phi /= beta_c

    	//    dphi_dt[i] = dphi_dt[i-1] + d2phi * dt
    	//    phi[i] = phi[i-1] + dphi_dt[i-1] * dt
    	//    voltage[i] = dphi_dt[i] // normalized voltage
    	//endfor


    // ----- time Evolution Loop (RK4 method) -----

    	phi[0] = 0
        dphi_dt[0] = 0

        for(j = 1; j < N; j += 1)
            Variable eta = noiseSTD * gnoise(1)

            Variable y1 = phi[j-1]
            Variable y2 = dphi_dt[j-1]

            Variable k1_1 = y2
            Variable k1_2 = (current + eta - sin(y1) - y2)/beta_c

            Variable k2_1 = y2 + 0.5*dt*k1_2
            Variable k2_2 = (current + eta - sin(y1 + 0.5*dt*k1_1) - k2_1)/beta_c

            Variable k3_1 = y2 + 0.5*dt*k2_2
            Variable k3_2 = (current + eta - sin(y1 + 0.5*dt*k2_1) - k3_1)/beta_c

            Variable k4_1 = y2 + dt*k3_2
            Variable k4_2 = (current + eta - sin(y1 + dt*k3_1) - k4_1)/beta_c

            phi[j] = y1 + (dt/6)*(k1_1 + 2*k2_1 + 2*k3_1 + k4_1)
            dphi_dt[j] = y2 + (dt/6)*(k1_2 + 2*k2_2 + 2*k3_2 + k4_2)
            voltage[j] = dphi_dt[j]
        endfor

    //Display voltage
    //Label left "Voltage (\\$WMTEX$ I_{c}R \\$/WMTEX$)"
	//Label bottom "Time (\\$WMTEX$ \\frac{ℏ}{2eI_{c}R} \\$/WMTEX$)"
End

// Cooper-pair P(E). Ingold & Nazarov, cond-mat/0508728, Eqs. 64-68, 137-139.
// Antenna and separate centred capacitive noise as in Ast et al. (2016).
// x = hbar*omega [micro-eV], u = t/hbar [1/micro-eV]. RQ = h/(2e)^2.
// Real FFT evaluates the signed trapezoidal sum with no iterative kernel.
Static Function/WAVE RQPE_Phase(rqM,rqCut,rqKT,rqCJ,rqR,rqE0,rqAlpha,rqAnt)
    Variable rqM,rqCut,rqKT,rqCJ,rqR,rqE0,rqAlpha,rqAnt
    Variable rqHB=6.582e-10,rqQ=6450,rqDX=rqCut/rqM,rqDU=pi/(2*rqCut),rqN=4*rqM
    Make/FREE/D/N=(rqM) rqX,rqWt,rqTherm
    rqX=(p+1)*rqDX
    // Real part of Z/(1+i*x*CJ*Z/hbar). The sin/cos form is finite at antenna poles.
    if (rqAnt)
        Make/FREE/D/N=(rqM) rqSin,rqCos
        rqSin=sin(pi*rqX/(2*rqE0))
        rqCos=cos(pi*rqX/(2*rqE0))
        rqWt=rqR/((rqCos-rqX*rqCJ*rqR/rqHB*rqSin/rqAlpha)^2+(rqAlpha*rqSin+rqX*rqCJ*rqR/rqHB*rqCos)^2)
    else
        rqWt=rqR/(1+(rqX*rqCJ*rqR/rqHB)^2)
    endif
    rqWt*=2*rqDX/(rqQ*rqX)
    rqWt[rqM-1]*=0.5
    rqTherm=rqWt/tanh(rqX/(2*rqKT))
    Make/FREE/D/N=(rqN) rqWeights=0
    rqWeights[1,rqM]=(rqTherm[p-1]+rqWt[p-1])/2
    rqWeights[rqN-rqM,rqN-1]=(rqTherm[rqN-p-1]-rqWt[rqN-p-1])/2
    FFT rqWeights
    Wave/C rqJ=rqWeights
    // Igor's forward FFT uses +i*x*u, hence this stores exp(conj(J)).
    // The IFFT then returns P0 with the correct energy orientation.
    // At x=0 use the half-weight analytic limit with Re ZT(0) = R.
    Variable rqBase=real(rqJ[0])
    rqJ=exp(rqJ-rqBase-(rqR*rqDX/rqQ)*cmplx(rqKT*(p*rqDU)^2,-p*rqDU))
    return rqJ
End

// Bare P0 has a much narrower peak than the noise-broadened output. Resolve
// it on its own fine grid and retain the full-distribution normalization.
Static Function RQPE_Bare(rqM,rqCut,rqKT,rqCJ,rqR,rqE0,rqAlpha,rqAnt,rqMax,rqReflect)
    Variable rqM,rqCut,rqKT,rqCJ,rqR,rqE0,rqAlpha,rqAnt,rqMax,rqReflect
    Variable rqDX=rqCut/rqM,rqN=4*rqM,rqMid=floor(rqMax/rqDX+1e-9)
    Wave/C rqF=RQPE_Phase(rqM,rqCut,rqKT,rqCJ,rqR,rqE0,rqAlpha,rqAnt)
    IFFT rqF
    Wave rqDensity=rqF
    Variable rqMass=sum(rqDensity)
    if (numtype(rqMass) || abs(rqMass-1)>1e-8 || numpnts(rqDensity)!=rqN)
        Abort "P0 transform failed the full-grid normalization check."
    endif
    Make/O/D/N=(2*rqMid+1) P0_E
    SetScale/P x,-rqMid*rqDX*1e-6,rqDX*1e-6,"eV",P0_E
    SetScale d,0,0,"1/eV",P0_E
    P0_E[0,rqMid-1]=rqDensity[rqN+p-rqMid]*1e6/rqDX
    P0_E[rqMid,2*rqMid]=rqDensity[p-rqMid]*1e6/rqDX
    if (rqReflect)
        // Optional display aid only. Do not force balance on the independent noise.
        P0_E[0,rqMid-1]=P0_E[2*rqMid-p]*exp((p-rqMid)*rqDX/rqKT)
    endif
    return rqMass
End

// Shared panel and standalone solver. External controls use K, micro-eV,
// fF, nA and ohm. NW is a minimum on the signed interval [-cut,+cut].
Static Function RQPE_Pair(rqTemp,rqE0,rqAlpha,rqAnt,rqFF,rqNA,rqR,rqMax,rqCount,rqNW,rqRange,rqReflect,rqSIS)
    Variable rqTemp,rqE0,rqAlpha,rqAnt,rqFF,rqNA,rqR,rqMax,rqCount,rqNW,rqRange,rqReflect,rqSIS
    if (numtype(rqTemp+rqFF+rqNA+rqR+rqMax+rqCount+rqNW+rqRange) || rqTemp<=0 || rqFF<=0 || rqR<=0 || rqMax<=0 || rqRange<1)
        Abort "Check temperature, junction parameters and positive energy range."
    endif
    if (rqAnt && (numtype(rqE0+rqAlpha) || rqE0<=0 || rqAlpha<=0))
        Abort "Antenna resonance and damping must be positive."
    endif
    if (rqCount<3 || rqNW<3 || rqCount!=trunc(rqCount) || rqNW!=trunc(rqNW))
        Abort "Use integer grid counts of at least three."
    endif
    Variable rqHB=6.582e-10,rqKT=86.17*rqTemp,rqEl=1.602e-19,rqIC=rqNA*1e-9
    Variable rqCJ=rqFF*1e-15,rqEC=2*rqEl/rqCJ*1e6,rqCoeff=pi*rqHB*rqIC^2/(4*rqEl)
    Variable rqCut=rqMax*rqRange,rqDU=pi/(2*rqCut),rqNU=ceil(sqrt(42/(rqEC*rqKT))/rqDU)+1
    Variable rqNE=floor((rqCount-1)/2),rqDE=rqMax/rqNE
    // Resolve the RC roll-off and antenna. Keep u_Nyquist beyond the Gaussian
    // time window. For bare P0 require exp(-2*pi*R*kT*u_Nyquist/RQ) <= exp(-10*pi).
    Variable rqM=max(ceil((rqNW-1)/2),ceil(rqCut*20*rqR*rqCJ/rqHB))
    rqM=max(rqM,ceil(rqNU*0.625))
    if (rqAnt)
        rqM=max(rqM,ceil(10*rqCut/(rqE0*min(rqAlpha,1/rqAlpha))))
    endif
    Variable rqBareM=max(rqM,ceil(rqCut*5*6450/(pi*rqR*rqKT)))
    // Round large transforms up in small blocks to avoid large prime factors.
    Variable rqBlock=2^max(0,floor(log(rqBareM)/log(2))-6)
    rqBareM=ceil(rqBareM/rqBlock)*rqBlock
    if (numtype(rqBareM+rqNU) || rqBareM>8388608 || rqNE>1000000 || rqNU<3)
        Abort "P(E) grid exceeds capacity or fails to resolve the noise. Check T, R, cutoff and grid counts."
    endif
    Variable rqBareMass=RQPE_Bare(rqBareM,rqCut,rqKT,rqCJ,rqR,rqE0,rqAlpha,rqAnt,rqMax,rqReflect)
    Wave P0_E
    Wave/C rqF=RQPE_Phase(rqM,rqCut,rqKT,rqCJ,rqR,rqE0,rqAlpha,rqAnt)
    // Multiplication by exp(-EC*kT*u^2) convolves with PN once. Do not
    // renormalize the displayed crop or add any extra factor of four to J.
    rqF*=exp(-rqEC*rqKT*(p*rqDU)^2)
    Make/FREE/D/N=(rqNU) rqU,rqReal,rqImag,rqSum
    rqU=p*rqDU
    rqReal=(rqDU/pi)*real(rqF[p])
    rqImag=-(rqDU/pi)*imag(rqF[p]) // Convert back to exp(J) for the +i*E*u projection.
    rqReal[0]*=0.5
    IFFT rqF
    Wave rqDensity=rqF
    Variable rqMass=sum(rqDensity)
    if (numtype(rqMass) || abs(rqMass-1)>1e-8 || numpnts(rqDensity)!=4*rqM)
        Abort "P(E) transform failed the full-grid normalization check."
    endif
    Make/O/D/N=(2*rqNE+1) PN_E,P0_E_conv
    SetScale/P x,-rqMax*1e-6,rqDE*1e-6,"eV",PN_E,P0_E_conv
    SetScale d,0,0,"1/eV",PN_E,P0_E_conv
    PN_E=1e6*exp(-((p-rqNE)*rqDE)^2/(4*rqEC*rqKT))/sqrt(4*pi*rqEC*rqKT)
    if (rqSIS)
        Make/O/D/N=(2*rqNE+1) IV_pe,dIdV_pe
        SetScale/P x,-rqMax*5e-7,rqDE*5e-7,"V",IV_pe,dIdV_pe
        SetScale d,0,0,"A",IV_pe
        SetScale d,0,0,"S",dIdV_pe
    endif
    // Direct projection at the requested energies, including the analytic
    // bias derivative. E = 2eV, so dE/dV = 2e6 micro-eV/V.
    Variable rqInd,rqEn,rqBase,rqCur,rqSlope
    for(rqInd=0;rqInd<=rqNE;rqInd+=1)
        rqEn=rqInd*rqDE
        rqSum=rqReal*cos(rqEn*rqU)
        rqBase=sum(rqSum)
        rqSum=-rqImag*sin(rqEn*rqU)
        rqCur=sum(rqSum)
        P0_E_conv[rqNE+rqInd]=(rqBase+rqCur)*1e6
        P0_E_conv[rqNE-rqInd]=(rqBase-rqCur)*1e6
        if (rqSIS)
            rqSum=-rqImag*rqU*cos(rqEn*rqU)
            rqSlope=sum(rqSum)
            IV_pe[rqNE+rqInd]=2*rqCoeff*rqCur
            IV_pe[rqNE-rqInd]=-2*rqCoeff*rqCur
            dIdV_pe[rqNE+rqInd]=4e6*rqCoeff*rqSlope
            dIdV_pe[rqNE-rqInd]=4e6*rqCoeff*rqSlope
        endif
    endfor
    String rqInfo,rqGrid
    sprintf rqInfo,"pair phase integral;T_K=%.12g;Rdc_ohm=%.12g;CJ_fF=%.12g;Ic_nA=%.12g;antenna=%g;E0_ueV=%.12g;alpha=%.12g;",rqTemp,rqR,rqFF,rqNA,rqAnt,rqE0,rqAlpha
    sprintf rqGrid,"cutoff_ueV=%.12g;dx_ueV=%.12g;bare_dx_ueV=%.12g;dE_ueV=%.12g;P0_mass=%.15g;P_mass=%.15g;reflect_bare=%g;",rqCut,rqCut/rqM,rqCut/rqBareM,rqDE,rqBareMass,rqMass,rqReflect
    Note/K P0_E,rqInfo+rqGrid
    Note/K PN_E,rqInfo+rqGrid
    Note/K P0_E_conv,rqInfo+rqGrid
    if (rqSIS)
        Note/K IV_pe,rqInfo+rqGrid
        Note/K dIdV_pe,rqInfo+rqGrid
    endif
End
