#pragma TextEncoding = "UTF-8"
#pragma rtGlobals=3
#pragma DefaultTab={3,20,4}

// Standard rqScope entry. The window macro is also a standalone legacy entry.
#include "Kong_Igor_panel"

Menu "rqScope"
	"Open rqScope", rqScope()
	"Analysis Log...", /Q, RQL_Open() // RQL29
	"About rqScope...", RQS_About()
End

// The display title can change without renaming the window used by old scripts.
Function rqScope()
	// A newer loader can otherwise silently include an older installed panel.
	if (!Exists("RQS_PanelBuild") || !Exists("MatrixLoadGrid"))
		DoAlert 0, "rqScope found a different version of the panel. Keep only one complete package in User Procedures and recompile."
		return 0
	endif
	if (WinType("Kong_Igor_panel") == 0)
		Execute "Kong_Igor_panel()"
	endif
	if (WinType("Kong_Igor_panel") != 7)
		DoAlert 0, "Could not open rqScope. Check for a window named Kong_Igor_panel."
		return 0
	endif
	DoWindow/T Kong_Igor_panel, "rqScope"
	DoWindow/F Kong_Igor_panel
	return 1
End

Function RQS_About()
	DoWindow/F rqScopeAbout
	if (V_flag)
		return 0
	endif
	NewPanel/K=1/N=rqScopeAbout/W=(140,110,614,366) as "About rqScope"
	ModifyPanel cbRGB=(59367,60909,62194)
	SetDrawLayer UserBack
	SetDrawEnv linethick= 0,linefgc= (5911,12079,17990),fillfgc= (5911,12079,17990),fillbgc= (5911,12079,17990)
	DrawRect 0,0,474,53
	SetDrawEnv linethick= 0,linefgc= (21845,51914,48316),fillfgc= (21845,51914,48316),fillbgc= (21845,51914,48316)
	DrawRect 20,15,24,38
	SetDrawEnv linethick= 0,linefgc= (64250,64764,65278),fillfgc= (64250,64764,65278),fillbgc= (64250,64764,65278)
	DrawRect 10,62,464,198
	SetDrawEnv linethick= 0,linefgc= (58082,61423,63736),fillfgc= (58082,61423,63736),fillbgc= (58082,61423,63736)
	DrawRect 10,62,464,108
	SetDrawEnv fname= "Helvetica",fsize= 22,fstyle= 1,textrgb= (65535,65535,65535),textrot= 0
	DrawText 34,35,"rqScope"
	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 0,textrgb= (13107,23644,31097),textrot= 0
	DrawText 22,81,"Real- and reciprocal-space analysis of STM/STS data in Igor Pro"
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (8224,21845,31097),textrot= 0
//	DrawText 22,99,"Version 9.04.37    /    2026-12-27"
//	DrawText 22,99,"Version 9.04.38    /    2026-12-27"
//	DrawText 22,99,"Version 9.04.39    /    2026-12-27"
//	DrawText 22,99,"Version 9.04.40    /    2026-12-27"
//	DrawText 22,99,"Version 9.04.41    /    2026-12-27"
	DrawText 22,99,"Version 9.04.43    /    2026-12-28"
	SetDrawEnv fname= "Helvetica",fsize= 14,fstyle= 1,textrgb= (5911,12079,17990),textrot= 0
	DrawText 22,132,"Developed by Lingyuan Kong"
	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 0,textrgb= (4369,26728,24415),textrot= 0
	DrawText 22,153,"Formerly Kong Panel"
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 0,textrgb= (13107,23644,31097),textrot= 0
	DrawText 22,181,"Copyright (c) 2026 Lingyuan Kong    /    MIT License"
	Button rqsDocs,pos={10,210},size={142,30},title="Documentation",proc=RQS_AboutAction,fSize=12,fColor=(56283,61937,60652)
	Button rqsCite,pos={158,210},size={111,30},title="How to Cite",proc=RQS_AboutAction,fSize=12
	Button rqsCredit,pos={275,210},size={91,30},title="Credits",proc=RQS_AboutAction,fSize=12
	Button rqsLicense,pos={372,210},size={92,30},title="License",proc=RQS_AboutAction,fSize=12
	return 1
End

Function RQS_AboutAction(ctrlName) : ButtonControl
	String ctrlName
	RQL_Event("button","RQS_AboutAction","ctrlName="+RQL_S(ctrlName),1) // RQL29
	strswitch(ctrlName)
		case "rqsDocs":
			BrowseURL "https://lkong92.github.io/rqScope/"
			break
		case "rqsCite":
//			DoAlert 0, "Kong, Lingyuan (2026). rqScope, version 9.04.37 [Computer software].\rhttps://github.com/LKong92/rqScope\r\rCite the version used in your analysis."
//			DoAlert 0, "Kong, Lingyuan (2026). rqScope, version 9.04.38 [Computer software].\rhttps://github.com/LKong92/rqScope\r\rCite the version used in your analysis."
//			DoAlert 0, "Kong, Lingyuan (2026). rqScope, version 9.04.39 [Computer software].\rhttps://github.com/LKong92/rqScope\r\rCite the version used in your analysis."
//			DoAlert 0, "Kong, Lingyuan (2026). rqScope, version 9.04.40 [Computer software].\rhttps://github.com/LKong92/rqScope\r\rCite the version used in your analysis."
//			DoAlert 0, "Kong, Lingyuan (2026). rqScope, version 9.04.41 [Computer software].\rhttps://github.com/LKong92/rqScope\r\rCite the version used in your analysis."
			DoAlert 0, "Kong, Lingyuan (2026). rqScope, version 9.04.43 [Computer software].\rhttps://github.com/LKong92/rqScope/releases/tag/v9.04.43\r\rCite the version used in your analysis."
			break
		case "rqsCredit":
			DoAlert 0, "Developed by Lingyuan Kong.\r\rEarlier template: Pierre Richard and Hong Ding.\rCurvature analysis: Peng Zhang.\rEarlier Nanonis routines: Yuhki Kohsaka.\rMATRIX format reference: access2theMatrix.\rPackaging assistance: Codex.\r\rSee the README for sources and acknowledgements."
			break
		case "rqsLicense":
			BrowseURL "https://github.com/LKong92/rqScope/blob/main/LICENSE"
			break
	endswitch
End
