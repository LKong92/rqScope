#pragma TextEncoding = "UTF-8"
#pragma rtGlobals=3
#pragma DefaultTab={3,20,4}

// Self-contained panel entry.
// Opening this file compiles the panel and all action procedures used by its controls.

#include "KP_ColorTables"
#include "KP_GlobalState"
#include "Procedure"
#include "KP_NanonisLoaders"
#include "OmicronMatrixLoader"
#include "ModelingTunneling"
#include "General_Simu"
#include "Moire_STM_Topography_Simulator"
#include "Miscellaneous_Codes"
#include "SmartDisplay"
#include "Smart_3D_Viewer_New"
#include "Map_the_phase_difference_between_two_image"
#include "FFT"
#include "Pierre's Template"
#include "UNISOKU3dscutextract"
#include "Models"
#include "Symmetrization"
#include "Lattice Segregation"
#include "PR_QPI"
#include "transfergraph"
#include "MultipeakforLinecut"
#include "Lawler-Fujita Drift Correction"
#include "Shear Correction for C4"
#include "Triangle Lattice_Graphene_like"
#include "rqScope_C6"
#include "MatrixCalculation"
//	DrawText 1200,32,"9.04.37"
Window Kong_Igor_panel() : Panel
	RQL_Event("window","Kong_Igor_panel","type=Panel",1) // RQL29
	PauseUpdate; Silent 1		// building window...
	// Source installs do not carry template.pxp data waves, so restore color tables before controls read them.
	KP_EnsureNewColorTables()
	KP_EnsureStartupGlobals()
//	NewPanel /K=2 /W=(72,60,1355,940) as "Kong_Igor_panel"
//	NewPanel /K=2 /W=(388,65,1492,875) as "Kong_Igor_panel"
	NewPanel /K=2 /W=(388,65,1492,895) as "Kong_Igor_panel"
	ModifyPanel cbRGB=(59881,61423,62451)
	SetDrawLayer UserBack
	SetDrawEnv linethick= 0,linefgc= (4112,11565,17219),fillfgc= (4112,11565,17219),fillbgc= (4112,11565,17219)
//	DrawRect 0,0,1283,46
	DrawRect 0,0,1104,42
//	SetDrawEnv linethick= 0,linefgc= (22616,55255,48316),fillfgc= (22616,55255,48316),fillbgc= (22616,55255,48316)
//	DrawRect 12,11,16,36
//	DrawRect 10,10,14,33
//	SetDrawEnv fname= "Helvetica",fsize= 29,fstyle= 1,textrgb= (65535,65535,65535)
//	SetDrawEnv fname= "Helvetica",fsize= 26,fstyle= 1,textrgb= (65535,65535,65535)
//	DrawText 25,40,"rqScope"
//	DrawText 22,37,"rqScope"
//	SetDrawEnv linethick= 0,linefgc= (21331,29041,33924),fillfgc= (21331,29041,33924),fillbgc= (21331,29041,33924)
//	DrawRect 156,13,157,34
//	DrawRect 134,12,135,31
//	SetDrawEnv fname= "Helvetica",fsize= 15,fstyle= 0,textrgb= (52685,58339,60652)
//	SetDrawEnv fname= "Helvetica",fsize= 14,fstyle= 0,textrgb= (52685,58339,60652)
//	DrawText 171,33,"Igor Pro"
//	DrawText 147,30,"Igor Pro"
//	SetDrawEnv fname= "Helvetica",fsize= 14,fstyle= 1,textrgb= (56797,60652,62451)
//	SetDrawEnv fname= "Helvetica",fsize= 13,fstyle= 1,textrgb= (56797,60652,62451)
//	DrawText 1200,32,"9.04.38"
//	DrawText 1200,32,"9.04.39"
//	DrawText 1200,32,"9.04.40"
//	DrawText 1200,32,"9.04.41"
//	DrawText 1033,29,"9.04.41"
	// rqScope vector lettering and footer. No external font or image is required for the logo.
	SetDrawEnv linethick= 3,linefgc= (64764,65021,65535),fillpat= 0
	DrawPoly 14.47,26.62,1,1,{0,0,0,-7.68,0.12,-9.02,0.49,-10.12,1.1,-10.97,1.95,-11.58,3.05,-11.95,4.39,-12.07,6.86,-12.07}
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 12.97,25.12,15.97,28.12
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 19.83,13.05,22.83,16.05
	SetDrawEnv linethick= 3,linefgc= (64764,65021,65535),fillpat= 0
	DrawPoly 33.95,14.55,1,1,{0,0,-4.94,0,-6.45,0.14,-7.68,0.55,-8.64,1.23,-9.33,2.19,-9.74,3.43,-9.88,4.94,-9.88,7.13,-9.74,8.64,-9.33,9.88,-8.64,10.84,-7.68,11.52,-6.45,11.93,-4.94,12.07,0,12.07}
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 32.45,13.05,35.45,16.05
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 32.45,25.12,35.45,28.12
	SetDrawEnv linethick= 3,linefgc= (64764,65021,65535),fillpat= 0
	DrawPoly 33.95,14.55,1,1,{0,0,0,18.11}
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 32.45,13.05,35.45,16.05
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 32.45,31.16,35.45,34.16
	SetDrawEnv linethick= 3,linefgc= (64764,65021,65535),fillpat= 0
	DrawPoly 53.42,11.54,1,1,{0,0,-0.89,-0.83,-1.88,-1.42,-2.95,-1.82,-4.06,-2.05,-5.19,-2.17,-6.31,-2.19,-8.11,-2.06,-9.65,-1.67,-10.9,-1.03,-11.84,-0.16,-12.42,0.92,-12.62,2.19,-12.46,3.3,-11.96,4.19,-11.11,4.9}
	DrawPoly/A {-9.9,5.51,-8.3,6.05,-6.31,6.58,-4.3,7.12,-2.65,7.67,-1.37,8.3,-0.46,9.06,0.09,10.03,0.27,11.25,0.07,12.41,-0.51,13.41,-1.44,14.23,-2.69,14.84,-4.23,15.23,-6.04,15.36,-7.48,15.31}
	DrawPoly/A {-8.8,15.15,-10.01,14.85,-11.14,14.39,-12.18,13.74,-13.17,12.89}
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 51.92,10.04,54.92,13.04
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 38.76,22.93,41.76,25.93
	SetDrawEnv linethick= 3,linefgc= (64764,65021,65535),fillpat= 0
	DrawPoly 69.06,15.65,1,1,{0,0,-0.42,-0.34,-0.94,-0.61,-1.58,-0.82,-2.32,-0.98,-3.16,-1.07,-4.12,-1.1,-5.49,-1.1,-7.08,-0.95,-8.38,-0.52,-9.4,0.21,-10.12,1.22,-10.55,2.52,-10.7,4.12,-10.7,5.76,-10.55,7.35}
	DrawPoly/A {-10.12,8.66,-9.4,9.67,-8.38,10.39,-7.08,10.83,-5.49,10.97,-4.12,10.97,-3.16,10.94,-2.32,10.85,-1.58,10.7,-0.94,10.49,-0.42,10.21,0,9.88}
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 67.56,14.15,70.56,17.15
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 67.56,24.03,70.56,27.03
	SetDrawEnv linethick= 3,linefgc= (64764,65021,65535),fillpat= 0
	DrawPoly 73.73,19.77,1,1,{0,0,0.14,-1.59,0.58,-2.9,1.3,-3.91,2.32,-4.63,3.62,-5.07,5.21,-5.21,6.86,-5.21,8.45,-5.07,9.75,-4.63,10.77,-3.91,11.49,-2.9,11.93,-1.59,12.07,0,12.07,1.65,11.93,3.24}
	DrawPoly/A {11.49,4.54,10.77,5.56,9.75,6.28,8.45,6.71,6.86,6.86,5.21,6.86,3.62,6.71,2.32,6.28,1.3,5.56,0.58,4.54,0.14,3.24,0,1.65,0,0}
	SetDrawEnv linethick= 3,linefgc= (64764,65021,65535),fillpat= 0
	DrawPoly 91.28,32.66,1,1,{0,0,0,-18.11,6.31,-18.11,7.99,-17.96,9.36,-17.53,10.42,-16.8,11.19,-15.79,11.64,-14.49,11.8,-12.89,11.8,-11.25,11.64,-9.66,11.19,-8.35,10.42,-7.34,9.36,-6.61,7.99,-6.18,6.31,-6.04}
	DrawPoly/A {0,-6.04}
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 89.78,31.16,92.78,34.16
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 89.78,25.12,92.78,28.12
	SetDrawEnv linethick= 3,linefgc= (64764,65021,65535),fillpat= 0
	DrawPoly 108.02,20.59,1,1,{0,0,11.8,0,11.8,-1.1,11.65,-2.61,11.22,-3.84,10.49,-4.8,9.48,-5.49,8.18,-5.9,6.58,-6.04,5.21,-6.04,3.62,-5.89,2.32,-5.46,1.3,-4.73,0.58,-3.72,0.14,-2.42,0,-0.82}
	DrawPoly/A {0,0.82,0.14,2.42,0.58,3.72,1.3,4.73,2.32,5.46,3.62,5.89,5.21,6.04,7.41,6.04,8.2,6,8.93,5.91,9.6,5.76,10.21,5.55,10.76,5.27,11.25,4.94}
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 106.52,19.09,109.52,22.09
	SetDrawEnv linethick= 0,linefgc= (64764,65021,65535),fillfgc= (64764,65021,65535),fillbgc= (64764,65021,65535)
	DrawOval 117.77,24.03,120.77,27.03
	SetDrawEnv linethick= 0,linefgc= (25186,59367,52685),fillfgc= (25186,59367,52685),fillbgc= (25186,59367,52685)
	DrawOval 27.36,18.94,30.66,22.23
	SetDrawEnv linethick= 0,linefgc= (29041,37008,40606),fillfgc= (29041,37008,40606),fillbgc= (29041,37008,40606)
	DrawRect 134,13,135,29
	SetDrawEnv fname= "Helvetica",fsize= 13,fstyle= 0,textrgb= (44461,51400,54741)
	DrawText 147,29,"Igor Pro"
	SetDrawEnv fname= "Helvetica",fsize= 13,fstyle= 1,textrgb= (56797,60652,62451)
	DrawText 1026,29,"v9.04.43"
	SetDrawEnv linethick= 0,linefgc= (49858,53970,56283),fillfgc= (49858,53970,56283),fillbgc= (49858,53970,56283)
	DrawRect 8,808,1096,809
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 0,textrgb= (17476,24415,28784)
	DrawText 950,826,"Developed by Lingyuan Kong"
	SetDrawEnv linethick= 0,linefgc= (4883,22102,30840),fillfgc= (4883,22102,30840),fillbgc= (4883,22102,30840)
//	DrawRect 8,53,202,81
	DrawRect 7,49,174,75
//	SetDrawEnv fname= "Helvetica",fsize= 15,fstyle= 1,textrgb= (65535,65535,65535)
	SetDrawEnv fname= "Helvetica",fsize= 14,fstyle= 1,textrgb= (65535,65535,65535)
//	DrawText 17,76,"Workspace"
	DrawText 15,70,"Workspace"
	SetDrawEnv linethick= 0,linefgc= (4112,26214,24415),fillfgc= (4112,26214,24415),fillbgc= (4112,26214,24415)
//	DrawRect 209,53,403,81
	DrawRect 180,49,347,75
//	SetDrawEnv fname= "Helvetica",fsize= 15,fstyle= 1,textrgb= (65535,65535,65535)
	SetDrawEnv fname= "Helvetica",fsize= 14,fstyle= 1,textrgb= (65535,65535,65535)
//	DrawText 218,76,"Spectroscopy"
	DrawText 188,70,"Spectroscopy"
	SetDrawEnv linethick= 0,linefgc= (13621,23130,31097),fillfgc= (13621,23130,31097),fillbgc= (13621,23130,31097)
//	DrawRect 410,53,604,81
	DrawRect 353,49,520,75
//	SetDrawEnv fname= "Helvetica",fsize= 15,fstyle= 1,textrgb= (65535,65535,65535)
	SetDrawEnv fname= "Helvetica",fsize= 14,fstyle= 1,textrgb= (65535,65535,65535)
//	DrawText 419,76,"Matrices"
	DrawText 361,70,"Matrices"
	SetDrawEnv linethick= 0,linefgc= (20560,21588,35209),fillfgc= (20560,21588,35209),fillbgc= (20560,21588,35209)
//	DrawRect 611,53,839,81
	DrawRect 526,49,722,75
//	SetDrawEnv fname= "Helvetica",fsize= 15,fstyle= 1,textrgb= (65535,65535,65535)
	SetDrawEnv fname= "Helvetica",fsize= 14,fstyle= 1,textrgb= (65535,65535,65535)
//	DrawText 620,76,"Fourier analysis"
	DrawText 533,70,"Fourier analysis"
	SetDrawEnv linethick= 0,linefgc= (8738,28013,30069),fillfgc= (8738,28013,30069),fillbgc= (8738,28013,30069)
//	DrawRect 846,53,1040,81
	DrawRect 728,49,895,75
//	SetDrawEnv fname= "Helvetica",fsize= 15,fstyle= 1,textrgb= (65535,65535,65535)
	SetDrawEnv fname= "Helvetica",fsize= 14,fstyle= 1,textrgb= (65535,65535,65535)
//	DrawText 855,76,"Imaging and plots"
	DrawText 736,70,"Imaging and plots"
	SetDrawEnv linethick= 0,linefgc= (31611,16448,24158),fillfgc= (31611,16448,24158),fillbgc= (31611,16448,24158)
//	DrawRect 1047,53,1275,81
	DrawRect 901,49,1097,75
//	SetDrawEnv fname= "Helvetica",fsize= 15,fstyle= 1,textrgb= (65535,65535,65535)
	SetDrawEnv fname= "Helvetica",fsize= 14,fstyle= 1,textrgb= (65535,65535,65535)
//	DrawText 1056,76,"Models"
	DrawText 909,70,"Models"
	SetDrawEnv linethick= 0,linefgc= (62708,61680,64507),fillfgc= (62708,61680,64507),fillbgc= (62708,61680,64507)
//	DrawRect 8,84,202,199
	DrawRect 7,77,174,183
	SetDrawEnv linethick= 0,linefgc= (57311,54998,62451),fillfgc= (57311,54998,62451),fillbgc= (57311,54998,62451)
//	DrawRect 8,84,202,103
	DrawRect 7,77,174,95
	SetDrawEnv linethick= 0,linefgc= (21074,14135,34181),fillfgc= (21074,14135,34181),fillbgc= (21074,14135,34181)
//	DrawRect 8,84,11,199
	DrawRect 7,77,9,183
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (21074,14135,34181)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (21074,14135,34181)
//	DrawText 16,101,"Load data"
	DrawText 14,93,"Load data"
	SetDrawEnv linethick= 0,linefgc= (65021,61680,61680),fillfgc= (65021,61680,61680),fillbgc= (65021,61680,61680)
//	DrawRect 8,203,202,262
	DrawRect 7,187,174,241
	SetDrawEnv linethick= 0,linefgc= (63222,54741,55255),fillfgc= (63222,54741,55255),fillbgc= (63222,54741,55255)
//	DrawRect 8,203,202,222
	DrawRect 7,187,174,204
	SetDrawEnv linethick= 0,linefgc= (36494,13878,16448),fillfgc= (36494,13878,16448),fillbgc= (36494,13878,16448)
//	DrawRect 8,203,11,262
	DrawRect 7,187,9,241
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (36494,13878,16448)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (36494,13878,16448)
//	DrawText 16,220,"Smart Displayer"
	DrawText 14,203,"Smart Displayer"
	SetDrawEnv linethick= 0,linefgc= (65535,63479,57311),fillfgc= (65535,63479,57311),fillbgc= (65535,63479,57311)
//	DrawRect 8,266,202,390
	DrawRect 7,245,174,359
	SetDrawEnv linethick= 0,linefgc= (63993,58853,44975),fillfgc= (63993,58853,44975),fillbgc= (63993,58853,44975)
//	DrawRect 8,266,202,285
	DrawRect 7,245,174,262
	SetDrawEnv linethick= 0,linefgc= (30326,20817,3084),fillfgc= (30326,20817,3084),fillbgc= (30326,20817,3084)
//	DrawRect 8,266,11,390
	DrawRect 7,245,9,359
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (30326,20817,3084)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (30326,20817,3084)
//	DrawText 16,283,"Get Information"
	DrawText 14,260,"Get Information"
	SetDrawEnv linethick= 0,linefgc= (65021,61680,61680),fillfgc= (65021,61680,61680),fillbgc= (65021,61680,61680)
//	DrawRect 8,394,202,490
	DrawRect 7,363,174,451
	SetDrawEnv linethick= 0,linefgc= (63222,54741,55255),fillfgc= (63222,54741,55255),fillbgc= (63222,54741,55255)
//	DrawRect 8,394,202,413
	DrawRect 7,363,174,380
	SetDrawEnv linethick= 0,linefgc= (36494,13878,16448),fillfgc= (36494,13878,16448),fillbgc= (36494,13878,16448)
//	DrawRect 8,394,11,490
	DrawRect 7,363,9,451
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (36494,13878,16448)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (36494,13878,16448)
//	DrawText 16,411,"Convert Nanonis"
	DrawText 14,378,"Convert Nanonis"
	SetDrawEnv linethick= 0,linefgc= (65535,61937,58339),fillfgc= (65535,61937,58339),fillbgc= (65535,61937,58339)
//	DrawRect 8,494,202,552
	DrawRect 7,455,174,508
	SetDrawEnv linethick= 0,linefgc= (65278,55255,46003),fillfgc= (65278,55255,46003),fillbgc= (65278,55255,46003)
//	DrawRect 8,494,202,513
	DrawRect 7,455,174,472
	SetDrawEnv linethick= 0,linefgc= (35466,17990,4626),fillfgc= (35466,17990,4626),fillbgc= (35466,17990,4626)
//	DrawRect 8,494,11,552
	DrawRect 7,455,9,508
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (35466,17990,4626)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (35466,17990,4626)
//	DrawText 16,511,"Automatic loading"
	DrawText 14,470,"Automatic loading"
	SetDrawEnv linethick= 0,linefgc= (62194,63479,64250),fillfgc= (62194,63479,64250),fillbgc= (62194,63479,64250)
//	DrawRect 8,556,202,671
	DrawRect 7,512,174,618
	SetDrawEnv linethick= 0,linefgc= (54741,58339,60652),fillfgc= (54741,58339,60652),fillbgc= (54741,58339,60652)
//	DrawRect 8,556,202,575
	DrawRect 7,512,174,529
	SetDrawEnv linethick= 0,linefgc= (10280,17476,22616),fillfgc= (10280,17476,22616),fillbgc= (10280,17476,22616)
//	DrawRect 8,556,11,671
	DrawRect 7,512,9,618
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (10280,17476,22616)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (10280,17476,22616)
//	DrawText 16,573,"Utilities"
	DrawText 14,527,"Utilities"
	SetDrawEnv linethick= 0,linefgc= (62194,63479,64250),fillfgc= (62194,63479,64250),fillbgc= (62194,63479,64250)
//	DrawRect 209,84,403,157
	DrawRect 180,77,347,145
	SetDrawEnv linethick= 0,linefgc= (54741,58339,60652),fillfgc= (54741,58339,60652),fillbgc= (54741,58339,60652)
//	DrawRect 209,84,403,103
	DrawRect 180,77,347,95
	SetDrawEnv linethick= 0,linefgc= (10280,17476,22616),fillfgc= (10280,17476,22616),fillbgc= (10280,17476,22616)
//	DrawRect 209,84,212,157
	DrawRect 180,77,182,145
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (10280,17476,22616)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (10280,17476,22616)
//	DrawText 217,101,"Load individual STS"
	DrawText 187,93,"Load individual STS"
	SetDrawEnv linethick= 0,linefgc= (65021,61680,61680),fillfgc= (65021,61680,61680),fillbgc= (65021,61680,61680)
//	DrawRect 209,161,403,283
	DrawRect 180,148,347,260
	SetDrawEnv linethick= 0,linefgc= (63222,54741,55255),fillfgc= (63222,54741,55255),fillbgc= (63222,54741,55255)
//	DrawRect 209,161,403,180
	DrawRect 180,148,347,166
	SetDrawEnv linethick= 0,linefgc= (36494,13878,16448),fillfgc= (36494,13878,16448),fillbgc= (36494,13878,16448)
//	DrawRect 209,161,212,283
	DrawRect 180,148,182,260
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (36494,13878,16448)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (36494,13878,16448)
//	DrawText 217,178,"Basic Display"
	DrawText 187,164,"Basic Display"
	SetDrawEnv linethick= 0,linefgc= (60652,62708,64764),fillfgc= (60652,62708,64764),fillbgc= (60652,62708,64764)
//	DrawRect 209,287,403,378
	DrawRect 180,264,347,348
	SetDrawEnv linethick= 0,linefgc= (54484,59110,63993),fillfgc= (54484,59110,63993),fillbgc= (54484,59110,63993)
//	DrawRect 209,287,403,306
	DrawRect 180,264,347,282
	SetDrawEnv linethick= 0,linefgc= (8481,20046,33153),fillfgc= (8481,20046,33153),fillbgc= (8481,20046,33153)
//	DrawRect 209,287,212,378
	DrawRect 180,264,182,348
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (8481,20046,33153)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (8481,20046,33153)
//	DrawText 217,304,"Normalization"
	DrawText 187,280,"Normalization"
	SetDrawEnv linethick= 0,linefgc= (65021,61680,62965),fillfgc= (65021,61680,62965),fillbgc= (65021,61680,62965)
//	DrawRect 209,382,403,456
	DrawRect 180,352,347,420
	SetDrawEnv linethick= 0,linefgc= (62194,52685,56026),fillfgc= (62194,52685,56026),fillbgc= (62194,52685,56026)
//	DrawRect 209,382,403,401
	DrawRect 180,352,347,369
	SetDrawEnv linethick= 0,linefgc= (34181,13878,21331),fillfgc= (34181,13878,21331),fillbgc= (34181,13878,21331)
//	DrawRect 209,382,212,456
	DrawRect 180,352,182,420
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (34181,13878,21331)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (34181,13878,21331)
//	DrawText 217,399,"Gap Map"
	DrawText 187,367,"Gap Map"
	SetDrawEnv linethick= 0,linefgc= (62708,61680,64507),fillfgc= (62708,61680,64507),fillbgc= (62708,61680,64507)
//	DrawRect 209,460,403,533
	DrawRect 180,423,347,491
	SetDrawEnv linethick= 0,linefgc= (57311,54998,62451),fillfgc= (57311,54998,62451),fillbgc= (57311,54998,62451)
//	DrawRect 209,460,403,479
	DrawRect 180,423,347,441
	SetDrawEnv linethick= 0,linefgc= (21074,14135,34181),fillfgc= (21074,14135,34181),fillbgc= (21074,14135,34181)
//	DrawRect 209,460,212,533
	DrawRect 180,423,182,491
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (21074,14135,34181)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (21074,14135,34181)
//	DrawText 217,477,"Complex Fit"
	DrawText 187,439,"Complex Fit"
	SetDrawEnv linethick= 0,linefgc= (60652,62708,64764),fillfgc= (60652,62708,64764),fillbgc= (60652,62708,64764)
//	DrawRect 209,537,403,610
	DrawRect 180,494,347,561
	SetDrawEnv linethick= 0,linefgc= (54484,59110,63993),fillfgc= (54484,59110,63993),fillbgc= (54484,59110,63993)
//	DrawRect 209,537,403,556
	DrawRect 180,494,347,512
	SetDrawEnv linethick= 0,linefgc= (8481,20046,33153),fillfgc= (8481,20046,33153),fillbgc= (8481,20046,33153)
//	DrawRect 209,537,212,610
	DrawRect 180,494,182,561
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (8481,20046,33153)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (8481,20046,33153)
//	DrawText 217,554,"Cube"
	DrawText 187,510,"Cube"
	SetDrawEnv linethick= 0,linefgc= (60395,63736,61937),fillfgc= (60395,63736,61937),fillbgc= (60395,63736,61937)
//	DrawRect 209,614,403,671
	DrawRect 180,565,347,618
	SetDrawEnv linethick= 0,linefgc= (50629,60395,55255),fillfgc= (50629,60395,55255),fillbgc= (50629,60395,55255)
//	DrawRect 209,614,403,633
	DrawRect 180,565,347,583
	SetDrawEnv linethick= 0,linefgc= (5911,23387,18247),fillfgc= (5911,23387,18247),fillbgc= (5911,23387,18247)
//	DrawRect 209,614,212,671
	DrawRect 180,565,182,618
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (5911,23387,18247)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (5911,23387,18247)
//	DrawText 217,631,"Curve Info Extraction"
	DrawText 187,581,"Curve Info Extraction"
	SetDrawEnv linethick= 0,linefgc= (60652,62708,64764),fillfgc= (60652,62708,64764),fillbgc= (60652,62708,64764)
//	DrawRect 410,84,604,393
	DrawRect 353,77,520,362
	SetDrawEnv linethick= 0,linefgc= (54484,59110,63993),fillfgc= (54484,59110,63993),fillbgc= (54484,59110,63993)
//	DrawRect 410,84,604,103
	DrawRect 353,77,520,95
	SetDrawEnv linethick= 0,linefgc= (8481,20046,33153),fillfgc= (8481,20046,33153),fillbgc= (8481,20046,33153)
//	DrawRect 410,84,413,393
	DrawRect 353,77,355,362
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (8481,20046,33153)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (8481,20046,33153)
//	DrawText 418,101,"Matrix Engineer"
	DrawText 360,93,"Matrix Engineer"
	SetDrawEnv linethick= 0,linefgc= (63993,57054,37008),fillfgc= (63993,57054,37008),fillbgc= (63993,57054,37008)
//	DrawRect 539,166,601,207
	DrawRect 464,153,517,191
	SetDrawEnv linethick= 0,linefgc= (65021,61680,61680),fillfgc= (65021,61680,61680),fillbgc= (65021,61680,61680)
//	DrawRect 410,397,604,560
	DrawRect 353,365,520,515
	SetDrawEnv linethick= 0,linefgc= (63222,54741,55255),fillfgc= (63222,54741,55255),fillbgc= (63222,54741,55255)
//	DrawRect 410,397,604,416
	DrawRect 353,365,520,383
	SetDrawEnv linethick= 0,linefgc= (36494,13878,16448),fillfgc= (36494,13878,16448),fillbgc= (36494,13878,16448)
//	DrawRect 410,397,413,560
	DrawRect 353,365,355,515
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (36494,13878,16448)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (36494,13878,16448)
//	DrawText 418,414,"Matrix Operation   (old)"
	DrawText 360,381,"Matrix Operation   (old)"
	SetDrawEnv linethick= 0,linefgc= (59881,63993,63736),fillfgc= (59881,63993,63736),fillbgc= (59881,63993,63736)
//	DrawRect 410,564,604,671
	DrawRect 353,519,520,618
	SetDrawEnv linethick= 0,linefgc= (49344,60652,60652),fillfgc= (49344,60652,60652),fillbgc= (49344,60652,60652)
//	DrawRect 410,564,604,583
	DrawRect 353,519,520,537
	SetDrawEnv linethick= 0,linefgc= (4626,24672,26214),fillfgc= (4626,24672,26214),fillbgc= (4626,24672,26214)
//	DrawRect 410,564,413,671
	DrawRect 353,519,355,618
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (4626,24672,26214)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (4626,24672,26214)
//	DrawText 418,581,"MultiSet   (old)"
	DrawText 360,535,"MultiSet   (old)"
	SetDrawEnv linethick= 0,linefgc= (59881,63993,63736),fillfgc= (59881,63993,63736),fillbgc= (59881,63993,63736)
//	DrawRect 611,84,839,137
	DrawRect 526,77,722,126
	SetDrawEnv linethick= 0,linefgc= (49344,60652,60652),fillfgc= (49344,60652,60652),fillbgc= (49344,60652,60652)
//	DrawRect 611,84,839,107
	DrawRect 526,77,722,98
	SetDrawEnv linethick= 0,linefgc= (4626,24672,26214),fillfgc= (4626,24672,26214),fillbgc= (4626,24672,26214)
//	DrawRect 611,84,614,137
	DrawRect 526,77,528,126
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (4626,24672,26214)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (4626,24672,26214)
//	DrawText 619,103,"FFT Smart"
	DrawText 533,95,"FFT Smart"
	SetDrawEnv linethick= 0,linefgc= (39835,21845,24929),fillfgc= (39835,21845,24929),fillbgc= (39835,21845,24929)
//	DrawRect 611,141,839,607
	DrawRect 526,130,722,559
	SetDrawEnv linethick= 0,linefgc= (60652,62708,64764),fillfgc= (60652,62708,64764),fillbgc= (60652,62708,64764)
//	DrawRect 613,143,837,605
	DrawRect 527,132,720,557
	SetDrawEnv linethick= 0,linefgc= (54484,59110,63993),fillfgc= (54484,59110,63993),fillbgc= (54484,59110,63993)
//	DrawRect 613,143,837,166
	DrawRect 527,132,720,153
	SetDrawEnv linethick= 0,linefgc= (8481,20046,33153),fillfgc= (8481,20046,33153),fillbgc= (8481,20046,33153)
//	DrawRect 613,143,616,605
	DrawRect 527,132,530,557
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (8481,20046,33153)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (8481,20046,33153)
//	DrawText 621,162,"FFT Engineer"
	DrawText 534,149,"FFT Engineer"
	SetDrawEnv linethick= 0,linefgc= (65021,61680,61680),fillfgc= (65021,61680,61680),fillbgc= (65021,61680,61680)
//	DrawRect 616,217,728,267
	DrawRect 530,200,626,246
	SetDrawEnv linethick= 0,linefgc= (63222,54741,55255),fillfgc= (63222,54741,55255),fillbgc= (63222,54741,55255)
//	DrawRect 616,217,728,236
	DrawRect 530,200,626,217
	SetDrawEnv linethick= 0,linefgc= (36494,13878,16448),fillfgc= (36494,13878,16448),fillbgc= (36494,13878,16448)
//	DrawRect 616,217,619,267
	DrawRect 530,200,533,246
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (36494,13878,16448)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (36494,13878,16448)
//	DrawText 624,234,"FFT Filter"
	DrawText 537,215,"FFT Filter"
	SetDrawEnv linethick= 0,linefgc= (60395,63736,61937),fillfgc= (60395,63736,61937),fillbgc= (60395,63736,61937)
//	DrawRect 731,217,834,267
	DrawRect 629,200,718,246
	SetDrawEnv linethick= 0,linefgc= (50629,60395,55255),fillfgc= (50629,60395,55255),fillbgc= (50629,60395,55255)
//	DrawRect 731,217,834,236
//	DrawRect 731,217,834,230
	DrawRect 629,200,718,212
	SetDrawEnv linethick= 0,linefgc= (5911,23387,18247),fillfgc= (5911,23387,18247),fillbgc= (5911,23387,18247)
//	DrawRect 731,217,734,267
	DrawRect 629,200,632,246
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (5911,23387,18247)
//	SetDrawEnv fname= "Helvetica",fsize= 10,fstyle= 1,textrgb= (5911,23387,18247)
	SetDrawEnv fname= "Helvetica",fsize= 9,fstyle= 1,textrgb= (5911,23387,18247)
//	DrawText 739,234,"LF drift"
//	DrawText 739,229,"LF drift"
	DrawText 636,211,"LF drift"
	SetDrawEnv linethick= 0,linefgc= (60652,62708,64764),fillfgc= (60652,62708,64764),fillbgc= (60652,62708,64764)
//	DrawRect 616,270,834,301
	DrawRect 530,249,718,277
	SetDrawEnv linethick= 0,linefgc= (54484,59110,63993),fillfgc= (54484,59110,63993),fillbgc= (54484,59110,63993)
//	DrawRect 616,270,834,301
	DrawRect 530,249,718,277
	SetDrawEnv linethick= 0,linefgc= (8481,20046,33153),fillfgc= (8481,20046,33153),fillbgc= (8481,20046,33153)
//	DrawRect 616,270,619,301
	DrawRect 530,249,533,277
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (8481,20046,33153)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (8481,20046,33153)
//	DrawText 624,292,"Nano. Strain"
	DrawText 537,269,"Nano. Strain"
	SetDrawEnv linethick= 0,linefgc= (62708,61680,64507),fillfgc= (62708,61680,64507),fillbgc= (62708,61680,64507)
//	DrawRect 616,304,728,378
	DrawRect 530,280,626,348
	SetDrawEnv linethick= 0,linefgc= (57311,54998,62451),fillfgc= (57311,54998,62451),fillbgc= (57311,54998,62451)
//	DrawRect 616,304,728,323
//	DrawRect 616,304,728,319
	DrawRect 530,280,626,294
	SetDrawEnv linethick= 0,linefgc= (21074,14135,34181),fillfgc= (21074,14135,34181),fillbgc= (21074,14135,34181)
//	DrawRect 616,304,619,378
	DrawRect 530,280,533,348
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (21074,14135,34181)
//	SetDrawEnv fname= "Helvetica",fsize= 10,fstyle= 1,textrgb= (21074,14135,34181)
	SetDrawEnv fname= "Helvetica",fsize= 9,fstyle= 1,textrgb= (21074,14135,34181)
//	DrawText 624,321,"C4 Shearing"
//	DrawText 624,317,"Shearing"
	DrawText 537,292,"Shearing"
	SetDrawEnv linethick= 0,linefgc= (65535,63479,57311),fillfgc= (65535,63479,57311),fillbgc= (65535,63479,57311)
//	DrawRect 731,304,834,378
	DrawRect 629,280,718,348
	SetDrawEnv linethick= 0,linefgc= (63993,58853,44975),fillfgc= (63993,58853,44975),fillbgc= (63993,58853,44975)
//	DrawRect 731,304,834,323
//	DrawRect 731,304,834,319
	DrawRect 629,280,718,294
	SetDrawEnv linethick= 0,linefgc= (30326,20817,3084),fillfgc= (30326,20817,3084),fillbgc= (30326,20817,3084)
//	DrawRect 731,304,734,378
	DrawRect 629,280,632,348
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (30326,20817,3084)
//	SetDrawEnv fname= "Helvetica",fsize= 10,fstyle= 1,textrgb= (30326,20817,3084)
	SetDrawEnv fname= "Helvetica",fsize= 9,fstyle= 1,textrgb= (30326,20817,3084)
//	DrawText 739,321,"2D Lock-in"
//	DrawText 739,317,"2D Lock-in"
	DrawText 636,292,"2D Lock-in"
	SetDrawEnv linethick= 0,linefgc= (60395,63736,61937),fillfgc= (60395,63736,61937),fillbgc= (60395,63736,61937)
//	DrawRect 616,381,728,432
	DrawRect 530,351,626,398
	SetDrawEnv linethick= 0,linefgc= (50629,60395,55255),fillfgc= (50629,60395,55255),fillbgc= (50629,60395,55255)
//	DrawRect 616,381,728,400
	DrawRect 530,351,626,368
	SetDrawEnv linethick= 0,linefgc= (5911,23387,18247),fillfgc= (5911,23387,18247),fillbgc= (5911,23387,18247)
//	DrawRect 616,381,619,432
	DrawRect 530,351,533,398
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (5911,23387,18247)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (5911,23387,18247)
//	DrawText 624,398,"Segregation"
	DrawText 537,366,"Segregation"
	SetDrawEnv linethick= 0,linefgc= (65535,61937,58339),fillfgc= (65535,61937,58339),fillbgc= (65535,61937,58339)
//	DrawRect 731,381,834,432
	DrawRect 629,351,718,398
	SetDrawEnv linethick= 0,linefgc= (65278,55255,46003),fillfgc= (65278,55255,46003),fillbgc= (65278,55255,46003)
//	DrawRect 731,381,834,400
	DrawRect 629,351,718,368
	SetDrawEnv linethick= 0,linefgc= (35466,17990,4626),fillfgc= (35466,17990,4626),fillbgc= (35466,17990,4626)
//	DrawRect 731,381,734,432
	DrawRect 629,351,632,398
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (35466,17990,4626)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (35466,17990,4626)
//	DrawText 739,398,"PR-QPI"
	DrawText 636,366,"PR-QPI"
	SetDrawEnv linethick= 0,linefgc= (60652,62708,64764),fillfgc= (60652,62708,64764),fillbgc= (60652,62708,64764)
//	DrawRect 616,435,834,467
	DrawRect 530,400,718,430
	SetDrawEnv linethick= 0,linefgc= (54484,59110,63993),fillfgc= (54484,59110,63993),fillbgc= (54484,59110,63993)
//	DrawRect 616,435,834,467
	DrawRect 530,400,718,430
	SetDrawEnv linethick= 0,linefgc= (8481,20046,33153),fillfgc= (8481,20046,33153),fillbgc= (8481,20046,33153)
//	DrawRect 616,435,619,467
	DrawRect 530,400,533,430
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (8481,20046,33153)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (8481,20046,33153)
//	DrawText 624,458,"QPI Range Estimate"
	DrawText 537,422,"QPI Range Estimate"
	SetDrawEnv linethick= 0,linefgc= (65021,61680,62965),fillfgc= (65021,61680,62965),fillbgc= (65021,61680,62965)
//	DrawRect 616,470,834,601
	DrawRect 530,433,718,553
	SetDrawEnv linethick= 0,linefgc= (62194,52685,56026),fillfgc= (62194,52685,56026),fillbgc= (62194,52685,56026)
//	DrawRect 616,470,834,489
	DrawRect 530,433,718,450
	SetDrawEnv linethick= 0,linefgc= (34181,13878,21331),fillfgc= (34181,13878,21331),fillbgc= (34181,13878,21331)
//	DrawRect 616,470,619,601
	DrawRect 530,433,533,553
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (34181,13878,21331)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (34181,13878,21331)
//	DrawText 624,487,"Symmetrization"
	DrawText 537,448,"Symmetrization"
	SetDrawEnv linethick= 0,linefgc= (59881,63993,63736),fillfgc= (59881,63993,63736),fillbgc= (59881,63993,63736)
//	DrawRect 611,612,839,742
	DrawRect 526,563,722,683
	SetDrawEnv linethick= 0,linefgc= (49344,60652,60652),fillfgc= (49344,60652,60652),fillbgc= (49344,60652,60652)
//	DrawRect 611,612,839,631
	DrawRect 526,563,722,581
	SetDrawEnv linethick= 0,linefgc= (4626,24672,26214),fillfgc= (4626,24672,26214),fillbgc= (4626,24672,26214)
//	DrawRect 611,612,614,742
	DrawRect 526,563,528,683
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (4626,24672,26214)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (4626,24672,26214)
//	DrawText 619,629,"PDW Domain Map"
	DrawText 533,579,"PDW Domain Map"
//	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (7453,25700,27756)
	SetDrawEnv fname= "Helvetica",fsize= 10,fstyle= 1,textrgb= (7453,25700,27756)
//	DrawText 619,676,"Move Window Tech."
	DrawText 533,622,"Move Window Tech."
	SetDrawEnv linethick= 0,linefgc= (65535,63479,57311),fillfgc= (65535,63479,57311),fillbgc= (65535,63479,57311)
//	DrawRect 611,746,839,872
	DrawRect 526,687,722,803
	SetDrawEnv linethick= 0,linefgc= (63993,58853,44975),fillfgc= (63993,58853,44975),fillbgc= (63993,58853,44975)
//	DrawRect 611,746,839,765
	DrawRect 526,687,722,704
	SetDrawEnv linethick= 0,linefgc= (30326,20817,3084),fillfgc= (30326,20817,3084),fillbgc= (30326,20817,3084)
//	DrawRect 611,746,614,872
	DrawRect 526,687,528,803
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (30326,20817,3084)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (30326,20817,3084)
//	DrawText 619,763,"PDW Related Simu."
	DrawText 533,702,"PDW Related Simu."
	SetDrawEnv linethick= 0,linefgc= (62194,63479,64250),fillfgc= (62194,63479,64250),fillbgc= (62194,63479,64250)
//	DrawRect 846,84,1040,197
	DrawRect 728,77,895,181
	SetDrawEnv linethick= 0,linefgc= (54741,58339,60652),fillfgc= (54741,58339,60652),fillbgc= (54741,58339,60652)
//	DrawRect 846,84,1040,103
	DrawRect 728,77,895,95
	SetDrawEnv linethick= 0,linefgc= (10280,17476,22616),fillfgc= (10280,17476,22616),fillbgc= (10280,17476,22616)
//	DrawRect 846,84,849,197
	DrawRect 728,77,731,181
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (10280,17476,22616)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (10280,17476,22616)
//	DrawText 854,101,"Lattice Simu"
	DrawText 735,93,"Lattice Simu"
	SetDrawEnv linethick= 0,linefgc= (62708,61680,64507),fillfgc= (62708,61680,64507),fillbgc= (62708,61680,64507)
//	DrawRect 846,201,1040,311
	DrawRect 728,185,895,286
	SetDrawEnv linethick= 0,linefgc= (57311,54998,62451),fillfgc= (57311,54998,62451),fillbgc= (57311,54998,62451)
//	DrawRect 846,201,1040,220
	DrawRect 728,185,895,203
	SetDrawEnv linethick= 0,linefgc= (21074,14135,34181),fillfgc= (21074,14135,34181),fillbgc= (21074,14135,34181)
//	DrawRect 846,201,849,311
	DrawRect 728,185,731,286
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (21074,14135,34181)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (21074,14135,34181)
//	DrawText 854,218,"Fix Data"
	DrawText 735,201,"Fix Data"
	SetDrawEnv linethick= 0,linefgc= (65021,61680,62965),fillfgc= (65021,61680,62965),fillbgc= (65021,61680,62965)
//	DrawRect 846,315,1040,445
	DrawRect 728,290,895,410
	SetDrawEnv linethick= 0,linefgc= (62194,52685,56026),fillfgc= (62194,52685,56026),fillbgc= (62194,52685,56026)
//	DrawRect 846,315,1040,334
	DrawRect 728,290,895,307
	SetDrawEnv linethick= 0,linefgc= (34181,13878,21331),fillfgc= (34181,13878,21331),fillbgc= (34181,13878,21331)
//	DrawRect 846,315,849,445
	DrawRect 728,290,731,410
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (34181,13878,21331)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (34181,13878,21331)
//	DrawText 854,332,"Tip Height Experiment"
	DrawText 735,306,"Tip Height Experiment"
	SetDrawEnv linethick= 0,linefgc= (65021,61680,61680),fillfgc= (65021,61680,61680),fillbgc= (65021,61680,61680)
//	DrawRect 846,449,1040,495
	DrawRect 728,413,895,456
	SetDrawEnv linethick= 0,linefgc= (63222,54741,55255),fillfgc= (63222,54741,55255),fillbgc= (63222,54741,55255)
//	DrawRect 846,449,1040,468
	DrawRect 728,413,895,431
	SetDrawEnv linethick= 0,linefgc= (36494,13878,16448),fillfgc= (36494,13878,16448),fillbgc= (36494,13878,16448)
//	DrawRect 846,449,849,495
	DrawRect 728,413,731,456
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (36494,13878,16448)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (36494,13878,16448)
//	DrawText 854,466,"Quick Format"
	DrawText 735,429,"Quick Format"
	SetDrawEnv linethick= 0,linefgc= (65535,63479,57311),fillfgc= (65535,63479,57311),fillbgc= (65535,63479,57311)
//	DrawRect 846,499,1040,545
	DrawRect 728,459,895,502
	SetDrawEnv linethick= 0,linefgc= (30326,20817,3084),fillfgc= (30326,20817,3084),fillbgc= (30326,20817,3084)
//	DrawRect 846,499,849,545
	DrawRect 728,459,731,502
	SetDrawEnv linethick= 0,linefgc= (62194,63479,64250),fillfgc= (62194,63479,64250),fillbgc= (62194,63479,64250)
//	DrawRect 846,546,1040,592
	DrawRect 728,503,895,545
	SetDrawEnv linethick= 0,linefgc= (10280,17476,22616),fillfgc= (10280,17476,22616),fillbgc= (10280,17476,22616)
//	DrawRect 846,546,849,592
	DrawRect 728,503,731,545
	SetDrawEnv linethick= 0,linefgc= (64507,61937,63479),fillfgc= (64507,61937,63479),fillbgc= (64507,61937,63479)
//	DrawRect 846,597,1040,711
	DrawRect 728,550,895,654
	SetDrawEnv linethick= 0,linefgc= (61680,54484,58853),fillfgc= (61680,54484,58853),fillbgc= (61680,54484,58853)
//	DrawRect 846,597,1040,616
	DrawRect 728,550,895,567
	SetDrawEnv linethick= 0,linefgc= (34181,13107,25957),fillfgc= (34181,13107,25957),fillbgc= (34181,13107,25957)
//	DrawRect 846,597,849,711
	DrawRect 728,550,731,654
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (34181,13107,25957)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (34181,13107,25957)
//	DrawText 854,614,"Adjust on Graph"
	DrawText 735,565,"Adjust on Graph"
	SetDrawEnv linethick= 0,linefgc= (62708,61680,64507),fillfgc= (62708,61680,64507),fillbgc= (62708,61680,64507)
//	DrawRect 846,715,1040,872
	DrawRect 728,658,895,803
	SetDrawEnv linethick= 0,linefgc= (57311,54998,62451),fillfgc= (57311,54998,62451),fillbgc= (57311,54998,62451)
//	DrawRect 846,715,1040,734
	DrawRect 728,658,895,676
	SetDrawEnv linethick= 0,linefgc= (21074,14135,34181),fillfgc= (21074,14135,34181),fillbgc= (21074,14135,34181)
//	DrawRect 846,715,849,872
	DrawRect 728,658,731,803
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (21074,14135,34181)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (21074,14135,34181)
//	DrawText 854,732,"ARPES"
	DrawText 735,674,"ARPES"
	SetDrawEnv linethick= 0,linefgc= (62708,61680,64507),fillfgc= (62708,61680,64507),fillbgc= (62708,61680,64507)
//	DrawRect 1047,84,1275,218
	DrawRect 901,77,1097,201
	SetDrawEnv linethick= 0,linefgc= (57311,54998,62451),fillfgc= (57311,54998,62451),fillbgc= (57311,54998,62451)
//	DrawRect 1047,84,1275,103
	DrawRect 901,77,1097,95
	SetDrawEnv linethick= 0,linefgc= (21074,14135,34181),fillfgc= (21074,14135,34181),fillbgc= (21074,14135,34181)
//	DrawRect 1047,84,1050,218
	DrawRect 901,77,904,201
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (21074,14135,34181)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (21074,14135,34181)
//	DrawText 1055,101,"General Simu"
	DrawText 908,93,"General Simu"
	SetDrawEnv linethick= 0,linefgc= (60652,62708,64764),fillfgc= (60652,62708,64764),fillbgc= (60652,62708,64764)
//	DrawRect 1047,222,1275,299
	DrawRect 901,204,1097,275
	SetDrawEnv linethick= 0,linefgc= (54484,59110,63993),fillfgc= (54484,59110,63993),fillbgc= (54484,59110,63993)
//	DrawRect 1047,222,1275,241
	DrawRect 901,204,1097,222
	SetDrawEnv linethick= 0,linefgc= (8481,20046,33153),fillfgc= (8481,20046,33153),fillbgc= (8481,20046,33153)
//	DrawRect 1047,222,1050,299
	DrawRect 901,204,904,275
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (8481,20046,33153)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (8481,20046,33153)
//	DrawText 1055,239,"Triangle Lattice"
	DrawText 908,220,"Triangle Lattice"
	SetDrawEnv linethick= 0,linefgc= (62194,63479,64250),fillfgc= (62194,63479,64250),fillbgc= (62194,63479,64250)
//	DrawRect 1047,303,1275,626
	DrawRect 901,279,1097,576
	SetDrawEnv linethick= 0,linefgc= (54741,58339,60652),fillfgc= (54741,58339,60652),fillbgc= (54741,58339,60652)
//	DrawRect 1047,303,1275,322
	DrawRect 901,279,1097,296
	SetDrawEnv linethick= 0,linefgc= (10280,17476,22616),fillfgc= (10280,17476,22616),fillbgc= (10280,17476,22616)
//	DrawRect 1047,303,1050,626
	DrawRect 901,279,904,576
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (10280,17476,22616)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (10280,17476,22616)
//	DrawText 1055,320,"Modeling"
	DrawText 908,295,"Modeling"
	SetDrawEnv linethick= 0,linefgc= (59881,63993,63736),fillfgc= (59881,63993,63736),fillbgc= (59881,63993,63736)
//	DrawRect 1047,630,1275,682
	DrawRect 901,580,1097,628
	SetDrawEnv linethick= 0,linefgc= (49344,60652,60652),fillfgc= (49344,60652,60652),fillbgc= (49344,60652,60652)
//	DrawRect 1047,630,1275,653
	DrawRect 901,580,1097,601
	SetDrawEnv linethick= 0,linefgc= (4626,24672,26214),fillfgc= (4626,24672,26214),fillbgc= (4626,24672,26214)
//	DrawRect 1047,630,1050,682
	DrawRect 901,580,904,628
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (4626,24672,26214)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (4626,24672,26214)
//	DrawText 1055,649,"MZM Scaling"
	DrawText 908,597,"MZM Scaling"
	SetDrawEnv linethick= 0,linefgc= (61680,63736,59881),fillfgc= (61680,63736,59881),fillbgc= (61680,63736,59881)
//	DrawRect 1047,686,1275,762
	DrawRect 901,631,1097,701
	SetDrawEnv linethick= 0,linefgc= (54741,60652,50372),fillfgc= (54741,60652,50372),fillbgc= (54741,60652,50372)
//	DrawRect 1047,686,1275,705
	DrawRect 901,631,1097,649
	SetDrawEnv linethick= 0,linefgc= (14135,23901,10280),fillfgc= (14135,23901,10280),fillbgc= (14135,23901,10280)
//	DrawRect 1047,686,1050,762
	DrawRect 901,631,904,701
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (14135,23901,10280)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (14135,23901,10280)
//	DrawText 1055,703,"Haldane Model"
	DrawText 908,647,"Haldane Model"
	SetDrawEnv linethick= 0,linefgc= (59881,63993,63736),fillfgc= (59881,63993,63736),fillbgc= (59881,63993,63736)
//	DrawRect 1047,766,1275,872
	DrawRect 901,705,1097,803
	SetDrawEnv linethick= 0,linefgc= (49344,60652,60652),fillfgc= (49344,60652,60652),fillbgc= (49344,60652,60652)
//	DrawRect 1047,766,1275,785
	DrawRect 901,705,1097,723
	SetDrawEnv linethick= 0,linefgc= (4626,24672,26214),fillfgc= (4626,24672,26214),fillbgc= (4626,24672,26214)
//	DrawRect 1047,766,1050,872
	DrawRect 901,705,904,803
//	SetDrawEnv fname= "Helvetica",fsize= 12,fstyle= 1,textrgb= (4626,24672,26214)
	SetDrawEnv fname= "Helvetica",fsize= 11,fstyle= 1,textrgb= (4626,24672,26214)
//	DrawText 1055,783,"Chiral Majorana mode"
	DrawText 908,721,"Chiral Majorana mode"
//	SetDrawEnv fname= "Helvetica",fsize= 10,fstyle= 1,textrgb= (8738,25443,27499)
	SetDrawEnv fname= "Helvetica",fsize= 9,fstyle= 1,textrgb= (8738,25443,27499)
//	DrawText 1055,801,"QH + SC = TSC"
	DrawText 908,737,"QH + SC = TSC"
	SetDrawEnv linethick= 0,linefgc= (63993,64764,65535),fillfgc= (63993,64764,65535),fillbgc= (63993,64764,65535)
//	DrawRect 8,677,604,872
	DrawRect 7,623,520,803
//	Button button14,pos={501,825},size={86,18},disable=1,proc=ButtonProc_ConstOffset,fSize=12
	Button button14,pos={431,759},size={74,16},disable=1,proc=ButtonProc_ConstOffset,fSize=11
	Button button14,title="ConstOff"
//	Button button_Generatecut,pos={848,738},size={44,14},disable=1,proc=ButtonProc_Makecutimage,fSize=9
	Button button_Generatecut,pos={730,679},size={38,13},disable=1,proc=ButtonProc_Makecutimage,fSize=8
	Button button_Generatecut,title="Cut Image"
//	Button button_mat3d_pi,pos={820,687},size={42,14},disable=1,proc=ButtonProc_mat3d_pi,fSize=9
	Button button_mat3d_pi,pos={706,632},size={36,13},disable=1,proc=ButtonProc_mat3d_pi,fSize=8
	Button button_mat3d_pi,title="Mat3D",labelBack=(56797,60138,63479)
//	Button button5,pos={863,687},size={36,14},disable=1,proc=ButtonProc_mat3dfsploter,fSize=9
	Button button5,pos={743,632},size={31,13},disable=1,proc=ButtonProc_mat3dfsploter,fSize=8
	Button button5,title="-->Plot",labelBack=(56797,60138,63479)
//	Button button6,pos={266,759},size={92,18},disable=1,proc=ButtonProc_combine_range,fSize=12
	Button button6,pos={229,699},size={79,16},disable=1,proc=ButtonProc_combine_range,fSize=11
	Button button6,title="Cb range"
//	Button button7,pos={266,734},size={92,18},disable=1,proc=ButtonProc_comb_krange,fSize=12
	Button button7,pos={229,676},size={79,16},disable=1,proc=ButtonProc_comb_krange,fSize=11
	Button button7,title="Cb krange"
//	Button button8,pos={333,709},size={62,18},disable=1,proc=ButtonProc_combineall,fSize=12
	Button button8,pos={287,653},size={53,16},disable=1,proc=ButtonProc_combineall,fSize=11
	Button button8,title="Cb all"
//	Button button12,pos={25,734},size={99,18},disable=1,proc=ButtonProc_file2wave,fSize=12
	Button button12,pos={22,676},size={85,16},disable=1,proc=ButtonProc_file2wave,fSize=11
	Button button12,title="File 2 wave"
//	Button button13,pos={133,734},size={107,18},disable=1,proc=ButtonProc_wave2file,fSize=12
	Button button13,pos={114,676},size={93,16},disable=1,proc=ButtonProc_wave2file,fSize=11
	Button button13,title="Wave 2 file"
//	Button button15,pos={25,761},size={161,18},disable=1,proc=ButtonProc_wave2filenokill,fSize=12
	Button button15,pos={22,700},size={138,17},disable=1,proc=ButtonProc_wave2filenokill,fSize=11
	Button button15,title="Wave2file (no kill)"
//	Button button16,pos={406,781},size={79,18},disable=1,proc=ButtonProc_new_eres_pi,fSize=12
	Button button16,pos={349,719},size={68,16},disable=1,proc=ButtonProc_new_eres_pi,fSize=11
	Button button16,title="E-comb"
//	Button button17,pos={496,781},size={79,18},disable=1,proc=ButtonProc_new_kres_pi,fSize=12
	Button button17,pos={427,719},size={68,16},disable=1,proc=ButtonProc_new_kres_pi,fSize=11
	Button button17,title="M-comb"
//	Button button18,pos={91,782},size={68,18},disable=1,proc=ButtonProc_ln_mat_pi
	Button button18,pos={78,720},size={59,16},disable=1,proc=ButtonProc_ln_mat_pi
//	Button button18,title="Ln(mat)",fSize=11
	Button button18,title="Ln(mat)",fSize=10
//	Button button19,pos={20,782},size={68,18},disable=1,proc=ButtonProc_mat_n_pi
	Button button19,pos={17,720},size={59,16},disable=1,proc=ButtonProc_mat_n_pi
//	Button button19,title="(mat)^n",fSize=11
	Button button19,title="(mat)^n",fSize=10
//	Button button20,pos={162,759},size={86,18},disable=1,proc=ButtonProc_nan0,fSize=12
	Button button20,pos={139,699},size={74,16},disable=1,proc=ButtonProc_nan0,fSize=11
	Button button20,title="NaN to 0"
//	Button button21,pos={20,733},size={133,18},disable=1,proc=ButtonProc_derivmat,fSize=12
	Button button21,pos={17,675},size={115,16},disable=1,proc=ButtonProc_derivmat,fSize=11
	Button button21,title="2nd derivative",fColor=(61680,60395,26728)
//	Button button22,pos={946,688},size={30,14},disable=1,proc=ButtonProc_mat3dkfsploter,fSize=9
	Button button22,pos={814,633},size={26,13},disable=1,proc=ButtonProc_mat3dkfsploter,fSize=8
	Button button22,title="->Plot",labelBack=(56797,60138,63479)
//	Button button23,pos={20,757},size={119,18},disable=1,proc=ButtonProc_rot2d_pi,fSize=12
	Button button23,pos={17,697},size={103,16},disable=1,proc=ButtonProc_rot2d_pi,fSize=11
	Button button23,title="Rotate image"
//	Button button24,pos={820,704},size={27,14},disable=1,proc=ButtonProc_mat3dVD_pi,fSize=9
	Button button24,pos={706,648},size={23,13},disable=1,proc=ButtonProc_mat3dVD_pi,fSize=8
	Button button24,title="3dVD",labelBack=(56797,60138,63479)
//	Button button25,pos={903,705},size={42,14},disable=1,proc=ButtonProc_mat3dkVD_pi
	Button button25,pos={777,649},size={36,13},disable=1,proc=ButtonProc_mat3dkVD_pi
//	Button button25,title="Mat3dkVD",labelBack=(56797,60138,63479),fSize=9
	Button button25,title="Mat3dkVD",labelBack=(56797,60138,63479),fSize=8
//	Button button26,pos={946,705},size={30,14},disable=1,proc=ButtonProc_mat3dkVDfsploter,fSize=9
	Button button26,pos={814,649},size={26,13},disable=1,proc=ButtonProc_mat3dkVDfsploter,fSize=8
	Button button26,title="->Plot",labelBack=(56797,60138,63479)
//	Button button45,pos={903,722},size={42,14},disable=1,proc=ButtonProc_mat3dkHD_pi
	Button button45,pos={777,665},size={36,12},disable=1,proc=ButtonProc_mat3dkHD_pi
//	Button button45,title="Mat3dkHD",labelBack=(56797,60138,63479),fSize=9
	Button button45,title="Mat3dkHD",labelBack=(56797,60138,63479),fSize=8
//	Button button46,pos={946,721},size={30,14},disable=1,proc=ButtonProc_mat3dkHDfsploter,fSize=9
	Button button46,pos={814,664},size={26,13},disable=1,proc=ButtonProc_mat3dkHDfsploter,fSize=8
	Button button46,title="->Plot",labelBack=(56797,60138,63479)
//	Button button27,pos={903,688},size={42,14},disable=1,proc=ButtonProc_mat3dk_pi
	Button button27,pos={777,633},size={36,13},disable=1,proc=ButtonProc_mat3dk_pi
//	Button button27,title="Mat3dk",labelBack=(56797,60138,63479),fSize=9
	Button button27,title="Mat3dk",labelBack=(56797,60138,63479),fSize=8
//	Button button30,pos={864,704},size={36,14},disable=1,proc=ButtonProc_mat3dVDfsploter,fSize=9
	Button button30,pos={743,648},size={31,13},disable=1,proc=ButtonProc_mat3dVDfsploter,fSize=8
	Button button30,title="-->Plot",labelBack=(56797,60138,63479)
//	Button button44,pos={864,721},size={36,14},disable=1,proc=ButtonProc_mat3dHDfsploter,fSize=9
	Button button44,pos={743,664},size={31,13},disable=1,proc=ButtonProc_mat3dHDfsploter,fSize=8
	Button button44,title="-->Plot",labelBack=(56797,60138,63479)
//	Button button31,pos={422,755},size={133,18},disable=1,proc=ButtonProc_new_step,fSize=12
	Button button31,pos={363,695},size={115,16},disable=1,proc=ButtonProc_new_step,fSize=11
	Button button31,title="New-stepsize"
//	Button button2001,pos={162,734},size={86,18},disable=1,proc=ButtonProc_zeronan,fSize=12
	Button button2001,pos={139,676},size={74,16},disable=1,proc=ButtonProc_zeronan,fSize=11
	Button button2001,title="0 to NaN"
//	Button button32,pos={893,738},size={36,14},disable=1,proc=ButtonProc_allcuts,fSize=9
	Button button32,pos={768,679},size={31,13},disable=1,proc=ButtonProc_allcuts,fSize=8
	Button button32,title="All cuts"
//	Button button34,pos={100,715},size={92,18},disable=1,proc=ButtonProc_normwave,fSize=12
	Button button34,pos={86,658},size={79,16},disable=1,proc=ButtonProc_normwave,fSize=11
	Button button34,title="Normwave"
//	Button button36,pos={185,709},size={72,18},disable=1,proc=ButtonProc_smoothmat_k
	Button button36,pos={159,653},size={62,16},disable=1,proc=ButtonProc_smoothmat_k
//	Button button36,title="Smooth",fSize=11
	Button button36,title="Smooth",fSize=10
//	Button button37,pos={453,729},size={92,18},disable=1,proc=ButtonProc_give_area,fSize=12
	Button button37,pos={390,671},size={79,16},disable=1,proc=ButtonProc_give_area,fSize=11
	Button button37,title="Give area"
//	Button button38,pos={271,733},size={32,18},disable=1,proc=ButtonProc_finddispersion_min,fSize=12
	Button button38,pos={233,675},size={28,16},disable=1,proc=ButtonProc_finddispersion_min,fSize=11
	Button button38,title="V-"
//	Button button39,pos={309,733},size={32,18},disable=1,proc=ButtonProc_finddispersionHD_min,fSize=12
	Button button39,pos={266,675},size={27,16},disable=1,proc=ButtonProc_finddispersionHD_min,fSize=11
	Button button39,title="H-"
//	Button button40,pos={269,756},size={107,18},disable=1,proc=ButtonProc_showpntreader,fSize=12
	Button button40,pos={231,696},size={93,16},disable=1,proc=ButtonProc_showpntreader,fSize=11
	Button button40,title="Bands table"
//	Button button43,pos={163,782},size={107,18},disable=1,proc=ButtonProc_NaN0mat3d
	Button button43,pos={140,720},size={92,16},disable=1,proc=ButtonProc_NaN0mat3d
//	Button button43,title="NaN0mat3d",fSize=11
	Button button43,title="NaN0mat3d",fSize=10
//	Button but_mat3dHD,pos={820,721},size={27,14},disable=1,proc=ButtonProc_mat3dHD_pi,fSize=9
	Button but_mat3dHD,pos={706,664},size={23,13},disable=1,proc=ButtonProc_mat3dHD_pi,fSize=8
	Button but_mat3dHD,title="3dHD",labelBack=(56797,60138,63479)
//	Button but_rm_simpleedc,pos={36,812},size={66,18},disable=1,proc=ButtonProc_Rm_simplebgnd_edc,fSize=12
	Button but_rm_simpleedc,pos={31,747},size={57,16},disable=1,proc=ButtonProc_Rm_simplebgnd_edc,fSize=11
	Button but_rm_simpleedc,title="EDC"
//	Button but_rm_mat,pos={116,812},size={66,18},disable=1,proc=ButtonProc_Rm_simplebgnd_mat,fSize=12
	Button but_rm_mat,pos={100,747},size={57,16},disable=1,proc=ButtonProc_Rm_simplebgnd_mat,fSize=11
	Button but_rm_mat,title="Matrix"
//	Button but_sym_edc,pos={16,715},size={79,18},disable=1,proc=ButtonProc_sym_one_edc,fSize=12
	Button but_sym_edc,pos={14,658},size={68,16},disable=1,proc=ButtonProc_sym_one_edc,fSize=11
	Button but_sym_edc,title="Sym EDC"
//	PopupMenu Data_type,pos={14,124},size={184,16},bodyWidth=184,proc=PopMenuProc
	PopupMenu Data_type,pos={12,112},size={158,20},bodyWidth=158,proc=PopMenuProc,fSize=11
	PopupMenu Data_type,mode=4,popvalue=" txt (A1)",value=#"\"pxt;txt (Scienta);dat (Scienta); txt (A1); asc (txt)\""
//	Button button_copy_traces,pos={198,715},size={133,18},disable=1,proc=ButtonProc_Copytraces,fSize=12
	Button button_copy_traces,pos={170,658},size={115,16},disable=1,proc=ButtonProc_Copytraces,fSize=11
	Button button_copy_traces,title="Copy all traces"
//	TabControl tab_matrices,pos={8,677},size={596,195},proc=TabProc_main
	TabControl tab_matrices,pos={7,623},size={513,180},proc=TabProc_main
//	TabControl tab_matrices,labelBack=(56026,60138,62451),font="Geneva",fSize=12
	TabControl tab_matrices,labelBack=(56026,60138,62451),font="Geneva",fSize=11
	TabControl tab_matrices,fStyle=0,tabLabel(0)="Matrices",tabLabel(1)="Traces"
	TabControl tab_matrices,tabLabel(2)="Pres. 1",tabLabel(3)="2"
	TabControl tab_matrices,tabLabel(4)="Miscellaneous",value=3
//	GroupBox groupstepsize,pos={396,734},size={186,77},disable=1
	GroupBox groupstepsize,pos={341,676},size={160,70},disable=1
//	GroupBox groupstepsize,title="Change Stepsize",fSize=12,fStyle=1
	GroupBox groupstepsize,title="Change Stepsize",fSize=11,fStyle=1
	GroupBox groupstepsize,fColor=(0,9472,39168)
//	GroupBox groupsaveload,pos={15,709},size={240,77},disable=1
	GroupBox groupsaveload,pos={13,653},size={206,70},disable=1
//	GroupBox groupsaveload,title="Save and load",fSize=12,fStyle=1
	GroupBox groupsaveload,title="Save and load",fSize=11,fStyle=1
	GroupBox groupsaveload,fColor=(52428,1,1)
//	GroupBox groupfinddispersion,pos={264,708},size={178,73},disable=1
	GroupBox groupfinddispersion,pos={227,652},size={153,67},disable=1
//	GroupBox groupfinddispersion,title="Find Dispersion",fSize=12,fStyle=1
	GroupBox groupfinddispersion,title="Find Dispersion",fSize=11,fStyle=1
	GroupBox groupfinddispersion,fColor=(1,26214,0)
//	GroupBox groupRmback,pos={15,790},size={186,49},disable=1
	GroupBox groupRmback,pos={13,727},size={160,45},disable=1
//	GroupBox groupRmback,title="Rm linear bkgnd",fSize=12,fStyle=1
	GroupBox groupRmback,title="Rm linear bkgnd",fSize=11,fStyle=1
	GroupBox groupRmback,fColor=(0,17409,26214)
//	Button buttonefedc,pos={379,825},size={119,18},disable=1,proc=ButtonProc_put_fermi_edc,fSize=12
	Button buttonefedc,pos={326,759},size={103,16},disable=1,proc=ButtonProc_put_fermi_edc,fSize=11
	Button buttonefedc,title="EF line (EDC)"
//	Button buttonEFimage,pos={245,825},size={133,18},disable=1,proc=ButtonProc_put_fermi_image,fSize=12
	Button buttonEFimage,pos={211,759},size={114,16},disable=1,proc=ButtonProc_put_fermi_image,fSize=11
	Button buttonEFimage,title="EF line (image)"
//	Button coloredcnow,pos={414,728},size={56,18},disable=1,proc=ButtonProc_color_edc,fSize=12
	Button coloredcnow,pos={356,670},size={48,16},disable=1,proc=ButtonProc_color_edc,fSize=11
	Button coloredcnow,title="Color"
//	PopupMenu inversecoloredc,pos={477,738},size={103,22},disable=1,proc=PopMenuProc_2
	PopupMenu inversecoloredc,pos={410,679},size={89,21},disable=1,proc=PopMenuProc_2,fSize=11
	PopupMenu inversecoloredc,mode=1,popvalue="Normal",value=#"\"Normal;Inverse\""
//	PopupMenu edccolorset,pos={245,727},size={161,22},bodyWidth=161,disable=1,proc=PopMenuProc_1
	PopupMenu edccolorset,pos={211,669},size={139,20},bodyWidth=139,disable=1,proc=PopMenuProc_1,fSize=11
	PopupMenu edccolorset,mode=15,value=#"\"*COLORTABLEPOPNONAMES*\""
//	GroupBox grouplotoftraces,pos={237,706},size={359,141},disable=1
	GroupBox grouplotoftraces,pos={204,650},size={309,130},disable=1
//	GroupBox grouplotoftraces,title="Group of traces",fSize=12,fStyle=1
	GroupBox grouplotoftraces,title="Group of traces",fSize=11,fStyle=1
//	GroupBox grouplotoftraces,fColor=(65535,65535,65535)
	GroupBox grouplotoftraces,fColor=(5140,17476,29041)
//	Button buttonintbe,pos={25,731},size={92,18},disable=1,proc=ButtonProc_legend_int_vs_BE,fSize=12
	Button buttonintbe,pos={22,673},size={79,16},disable=1,proc=ButtonProc_legend_int_vs_BE,fSize=11
	Button buttonintbe,title="Int. vs BE"
//	Button buttonintke,pos={133,729},size={92,18},disable=1,proc=ButtonProc_legend_int_vs_KE,fSize=12
	Button buttonintke,pos={114,671},size={80,16},disable=1,proc=ButtonProc_legend_int_vs_KE,fSize=11
	Button buttonintke,title="Int. vs KE"
//	Button buttonbeangle,pos={25,753},size={92,18},disable=1,proc=ButtonProc_legend_BE_vs_angle,fSize=12
	Button buttonbeangle,pos={22,693},size={79,16},disable=1,proc=ButtonProc_legend_BE_vs_angle,fSize=11
	Button buttonbeangle,title="BE vs \\F'symbol'θ"
//	Button buttonKEangle,pos={133,753},size={92,18},disable=1,proc=ButtonProc_legend_KE_vs_angle,fSize=12
	Button buttonKEangle,pos={114,693},size={80,16},disable=1,proc=ButtonProc_legend_KE_vs_angle,fSize=11
	Button buttonKEangle,title="KE vs \\F'symbol'θ"
//	Button buttonBEvsmom_pi,pos={25,777},size={200,17},disable=1,proc=ButtonProc_legendBEvsmompia
	Button buttonBEvsmom_pi,pos={22,715},size={172,15},disable=1,proc=ButtonProc_legendBEvsmompia
	Button buttonBEvsmom_pi,title="BE vs Momentum (\\F'symbol'π\\F'Geneva'/a)"
//	Button buttonBEvsmom_pi,fSize=11
	Button buttonBEvsmom_pi,fSize=10
//	Button buttonBEvsmom_pi1,pos={27,797},size={200,17},disable=1,proc=ButtonProc_legendBEvsmomang
	Button buttonBEvsmom_pi1,pos={23,734},size={172,15},disable=1,proc=ButtonProc_legendBEvsmomang
//	Button buttonBEvsmom_pi1,title="BE vs Momentum (Å\\S-1\\M)",fSize=11
	Button buttonBEvsmom_pi1,title="BE vs Momentum (Å\\S-1\\M)",fSize=10
//	GroupBox grouplegend,pos={17,705},size={222,165},disable=1
	GroupBox grouplegend,pos={15,649},size={191,152},disable=1
//	GroupBox grouplegend,title="Axis legend",fSize=12,fStyle=1
	GroupBox grouplegend,title="Axis legend",fSize=11,fStyle=1
	GroupBox grouplegend,fColor=(26411,1,52428)
//	PopupMenu mirror_onoff,pos={28,841},size={123,22},disable=1,proc=PopMenuProc_mirroronoff
	PopupMenu mirror_onoff,pos={23,775},size={105,20},disable=1,proc=PopMenuProc_mirroronoff,bodyWidth=105,fSize=11
	PopupMenu mirror_onoff,mode=2,popvalue="Mirror ON",value=#"\"Mirror OFF;Mirror ON\""
//	PopupMenu popupthicks_inout,pos={27,817},size={150,22},disable=1,proc=PopMenuProc_6
	PopupMenu popupthicks_inout,pos={23,752},size={130,20},disable=1,proc=PopMenuProc_6,bodyWidth=130,fSize=11
	PopupMenu popupthicks_inout,mode=2,popvalue="Ticks outside",value=#"\"Ticks inside;Ticks outside\""
//	Button button33,pos={819,833},size={49,14},disable=1,proc=ButtonProc_making_fsH,fSize=9
	Button button33,pos={705,767},size={42,13},disable=1,proc=ButtonProc_making_fsH,fSize=8
	Button button33,title="Making FS",fColor=(32896,55512,39578)
//	Button button35,pos={819,833},size={49,14},disable=1,proc=ButtonProc_making_fs2f,fSize=9
	Button button35,pos={705,767},size={42,13},disable=1,proc=ButtonProc_making_fs2f,fSize=8
	Button button35,title="Making FS",fColor=(32896,55512,39578)
//	Button for_copy_TB2f,pos={870,833},size={45,14},disable=1,proc=ButtonProc_copy_circles2f,fSize=9
	Button for_copy_TB2f,pos={749,767},size={38,13},disable=1,proc=ButtonProc_copy_circles2f,fSize=8
	Button for_copy_TB2f,title="Copy TB"
//	Button for_image_fs2f,pos={820,851},size={49,14},disable=1,proc=ButtonProc_image_fs2f,fSize=9
	Button for_image_fs2f,pos={706,783},size={42,13},disable=1,proc=ButtonProc_image_fs2f,fSize=8
	Button for_image_fs2f,title="Image FS",fColor=(60652,39578,39578)
//	Button for_image_fsH,pos={820,851},size={49,14},disable=1,proc=ButtonProc_image_fsHEX,fSize=9
	Button for_image_fsH,pos={706,783},size={42,13},disable=1,proc=ButtonProc_image_fsHEX,fSize=8
	Button for_image_fsH,title="Image FS",fColor=(60652,39578,39578)
//	Button button41,pos={20,808},size={119,18},disable=1,proc=ButtonProc_normcut,fSize=12
	Button button41,pos={17,744},size={103,16},disable=1,proc=ButtonProc_normcut,fSize=11
	Button button41,title="Norm matrix"
//	Button button42,pos={143,808},size={72,18},disable=1,proc=ButtonProc_get_fermi_profile,fSize=12
	Button button42,pos={123,744},size={62,16},disable=1,proc=ButtonProc_get_fermi_profile,fSize=11
	Button button42,title="Fermi P"
//	Button button47,pos={336,715},size={66,18},disable=1,proc=ButtonProc_rot_vector,fSize=12
	Button button47,pos={289,658},size={57,16},disable=1,proc=ButtonProc_rot_vector,fSize=11
	Button button47,title="Rotate"
//	Button button48,pos={283,834},size={166,18},disable=1,proc=ButtonProc_sym_edc_matrix,fSize=12
	Button button48,pos={244,768},size={142,16},disable=1,proc=ButtonProc_sym_edc_matrix,fSize=11
	Button button48,title="Symmetrize EDC mat"
//	Button button49,pos={406,715},size={119,18},disable=1,proc=ButtonProc_dividewavebyfermi,fSize=12
	Button button49,pos={349,658},size={103,16},disable=1,proc=ButtonProc_dividewavebyfermi,fSize=11
	Button button49,title="Divide by FD"
//	Button button50,pos={20,834},size={113,18},disable=1,proc=ButtonProc_dividematrixbyfermi,fSize=12
	Button button50,pos={17,768},size={97,16},disable=1,proc=ButtonProc_dividematrixbyfermi,fSize=11
	Button button50,title="Divide by FD"
//	Button button51,pos={139,834},size={66,18},disable=1,proc=ButtonProc_keep_positive,fSize=12
	Button button51,pos={120,768},size={56,16},disable=1,proc=ButtonProc_keep_positive,fSize=11
	Button button51,title="Keep +"
//	Button button52,pos={210,834},size={66,18},disable=1,proc=ButtonProc_keep_negative,fSize=12
	Button button52,pos={181,768},size={56,16},disable=1,proc=ButtonProc_keep_negative,fSize=11
	Button button52,title="Keep -"
//	Button button55,pos={355,733},size={32,18},disable=1,proc=ButtonProc_finddispersion_plus,fSize=12
	Button button55,pos={305,675},size={28,16},disable=1,proc=ButtonProc_finddispersion_plus,fSize=11
	Button button55,title="V+"
//	Button button56,pos={392,733},size={32,18},disable=1,proc=ButtonProc_finddispersionHDplus,fSize=12
	Button button56,pos={337,675},size={28,16},disable=1,proc=ButtonProc_finddispersionHDplus,fSize=11
	Button button56,title="H+"
//	Button button58,pos={16,742},size={179,18},disable=1,proc=ButtonProc_openbkgndremover,fSize=12
	Button button58,pos={14,683},size={154,16},disable=1,proc=ButtonProc_openbkgndremover,fSize=11
	Button button58,title="Background remover"
//	Button button59,pos={202,742},size={153,18},disable=1,proc=ButtonProc_trans2equiv_waves,fSize=12
	Button button59,pos={174,683},size={131,16},disable=1,proc=ButtonProc_trans2equiv_waves,fSize=11
	Button button59,title="Equivalent waves"
//	Button buttonini,pos={14,106},size={184,16},proc=ButtonProc_mainpanelinitalize
	Button buttonini,pos={12,97},size={158,14},proc=ButtonProc_mainpanelinitalize
//	Button buttonini,title="Initialize",fSize=13,fStyle=1
	Button buttonini,title="Initialize",fSize=10,fStyle=1
	Button buttonini,fColor=(51914,48573,60395)
//	Button buttonhelptools1,pos={549,709},size={32,18},disable=1,proc=Button_Help_tab_matrices
	Button buttonhelptools1,pos={472,653},size={28,16},disable=1,proc=Button_Help_tab_matrices
//	Button buttonhelptools1,title="?",fSize=12,fStyle=0
	Button buttonhelptools1,title="?",fSize=11,fStyle=0
	Button buttonhelptools1,fColor=(41377,45232,65535)
//	Button buttonhelptools2,pos={545,710},size={32,18},disable=1,proc=Button_help_tab_traces
	Button buttonhelptools2,pos={469,654},size={27,16},disable=1,proc=Button_help_tab_traces
//	Button buttonhelptools2,title="?",fSize=12,fStyle=0
	Button buttonhelptools2,title="?",fSize=11,fStyle=0
	Button buttonhelptools2,fColor=(41377,45232,65535)
//	Button buttonhelptools4,pos={542,708},size={32,18},disable=1,proc=Button_Help_tab_Misc
	Button buttonhelptools4,pos={466,652},size={28,16},disable=1,proc=Button_Help_tab_Misc
//	Button buttonhelptools4,title="?",fSize=12,fStyle=0
	Button buttonhelptools4,title="?",fSize=11,fStyle=0
	Button buttonhelptools4,fColor=(41377,45232,65535)
//	Button button4,pos={422,709},size={99,18},disable=1,proc=ButtonProc_trans2equiv_mat,fSize=12
	Button button4,pos={363,653},size={85,16},disable=1,proc=ButtonProc_trans2equiv_mat,fSize=11
	Button button4,title="Equiv. mat"
//	Button button10,pos={275,812},size={39,18},disable=1,proc=ButtonProc_FlipRGBimage,fSize=12
	Button button10,pos={237,747},size={33,16},disable=1,proc=ButtonProc_FlipRGBimage,fSize=11
	Button button10,title="Flip"
//	Button button60,pos={317,812},size={107,18},disable=1,proc=ButtonProc_RGBimagetoRGB,fSize=12
	Button button60,pos={273,747},size={92,16},disable=1,proc=ButtonProc_RGBimagetoRGB,fSize=11
	Button button60,title="Image2RGB"
//	Button button61,pos={433,812},size={72,18},disable=1,proc=ButtonProc_RGBimagetoIntensity,fSize=12
	Button button61,pos={373,747},size={62,16},disable=1,proc=ButtonProc_RGBimagetoIntensity,fSize=11
	Button button61,title="RGB2Int"
//	GroupBox groupimage,pos={269,791},size={244,53},disable=1
	GroupBox groupimage,pos={231,728},size={210,49},disable=1
//	GroupBox groupimage,title="RGB image",fSize=12,fStyle=1,fColor=(26411,1,52428)
	GroupBox groupimage,title="RGB image",fSize=11,fStyle=1,fColor=(26411,1,52428)
//	Button button63,pos={903,688},size={42,14},disable=1,proc=ButtonProc_make_mat3dk,fSize=9
	Button button63,pos={777,633},size={36,13},disable=1,proc=ButtonProc_make_mat3dk,fSize=8
	Button button63,title="Mat3dk",labelBack=(56797,60138,63479)
//	Button button64,pos={903,705},size={42,14},disable=1,proc=ButtonProc_make_mat3dkVD,fSize=9
	Button button64,pos={777,649},size={36,13},disable=1,proc=ButtonProc_make_mat3dkVD,fSize=8
	Button button64,title="Mat3dkVD",labelBack=(56797,60138,63479)
//	Button button65,pos={903,722},size={42,14},disable=1,proc=ButtonProc_make_mat3dkHD,fSize=9
	Button button65,pos={777,665},size={36,12},disable=1,proc=ButtonProc_make_mat3dkHD,fSize=8
	Button button65,title="Mat3dkHD",labelBack=(56797,60138,63479)
//	Button button66,pos={821,687},size={45,14},disable=1,proc=ButtonProc_Make_onechunkcut,fSize=9
	Button button66,pos={706,632},size={39,13},disable=1,proc=ButtonProc_Make_onechunkcut,fSize=8
	Button button66,title="1chunkcut"
//	Button button67,pos={868,687},size={33,14},disable=1,proc=ButtonProc_Make_allchunkcuts,fSize=9
	Button button67,pos={747,632},size={28,13},disable=1,proc=ButtonProc_Make_allchunkcuts,fSize=8
	Button button67,title="All Ckts"
//	Button button68,pos={821,703},size={30,14},disable=1,proc=ButtonProc_Generate_chunklist,fSize=9
	Button button68,pos={706,647},size={26,13},disable=1,proc=ButtonProc_Generate_chunklist,fSize=8
	Button button68,title="Mk List"
//	Button button69,pos={822,720},size={30,14},disable=1,proc=ButtonProc_deriv_1chunkcut,fSize=9
	Button button69,pos={707,663},size={26,13},disable=1,proc=ButtonProc_deriv_1chunkcut,fSize=8
	Button button69,title="Deriv1"
//	Button button70,pos={853,720},size={33,14},disable=1,proc=ButtonProc_deriv_allchunkcut,fSize=9
	Button button70,pos={734,663},size={28,13},disable=1,proc=ButtonProc_deriv_allchunkcut,fSize=8
	Button button70,title="Deriv all"
//	Button button71,pos={900,738},size={60,14},disable=1,proc=ButtonProc_angmodeconverterfs,fSize=9
	Button button71,pos={774,679},size={52,13},disable=1,proc=ButtonProc_angmodeconverterfs,fSize=8
	Button button71,title="Angle Cvter FS"
//	Button button72,pos={454,831},size={92,18},disable=1,proc=ButtonProc_shiftNsym,fSize=12
	Button button72,pos={391,765},size={79,16},disable=1,proc=ButtonProc_shiftNsym,fSize=11
	Button button72,title="ShiftNsym"
//	Button button108,pos={820,738},size={18,14},disable=1,proc=ButtonProc_CVT2EK_exact1cut,fSize=9
	Button button108,pos={706,679},size={15,13},disable=1,proc=ButtonProc_CVT2EK_exact1cut,fSize=8
	Button button108,title="\\F'symbol'θ\\F'arial'2k"
//	Button button74,pos={25,736},size={70,18},proc=ButtonProc_Capturename
	Button button74,pos={22,677},size={60,17},proc=ButtonProc_Capturename
//	Button button74,title="Capture",fSize=12
	Button button74,title="Capture",fSize=11
//	SetVariable setvargrnum,pos={96,736},size={59,16},title="#"
	SetVariable setvargrnum,pos={83,677},size={50,15},title="#",fSize=11
	SetVariable setvargrnum,labelBack=(56797,60138,63479)
	SetVariable setvargrnum,limits={0,inf,1},value=topgraphnum
//	Slider topimagetop,pos={25,785},size={501,47},proc=SliderProc_topmax
	Slider topimagetop,pos={22,723},size={431,43},proc=SliderProc_topmax
//	Slider topimagetop,fSize=9
	Slider topimagetop,fSize=8
	Slider topimagetop,limits={-2,3,0.01},value=0.0432300861154021,vert=0,ticks=4
//	Slider topimagebot,pos={25,835},size={501,19},proc=SliderProc_topmin
	Slider topimagebot,pos={22,769},size={431,17},proc=SliderProc_topmin
//	Slider topimagebot,fSize=9,limits={-2,3,0.01},value=-1.1,vert=0,ticks=0
	Slider topimagebot,fSize=8,limits={-2,3,0.01},value=-1.1,vert=0,ticks=0
//	Button button_a_up,pos={532,783},size={23,16},proc=Button_image_auto_up
	Button button_a_up,pos={458,721},size={20,14},proc=Button_image_auto_up
//	Button button_a_up,title="A",fSize=12
	Button button_a_up,title="A",fSize=11
//	Button button_a_down,pos={532,833},size={23,16},proc=Button_image_auto_down
	Button button_a_down,pos={458,767},size={20,14},proc=Button_image_auto_down
//	Button button_a_down,title="A",fSize=12
	Button button_a_down,title="A",fSize=11
//	Button button_0_up,pos={557,783},size={23,16},proc=Button_image_0_up
	Button button_0_up,pos={479,721},size={20,14},proc=Button_image_0_up
//	Button button_0_up,title="0",fSize=12
	Button button_0_up,title="0",fSize=11
//	Button button_0_down,pos={557,833},size={23,16},proc=Button_image_0_down
	Button button_0_down,pos={479,767},size={20,14},proc=Button_image_0_down
//	Button button_0_down,title="0",fSize=12
	Button button_0_down,title="0",fSize=11
//	Button button_a_both,pos={532,808},size={46,18},proc=Button_image_auto_both
	Button button_a_both,pos={458,744},size={39,16},proc=Button_image_auto_both
//	Button button_a_both,title="Auto",labelBack=(56797,60138,63479),fSize=12,fStyle=0
	Button button_a_both,title="Auto",labelBack=(56797,60138,63479),fSize=11,fStyle=0
	Button button_a_both,fColor=(65535,43690,28784)
//	PopupMenu popupmatcolor,pos={162,734},size={268,22},proc=PopMenuProc_colormat
	PopupMenu popupmatcolor,pos={140,675},size={229,20},proc=PopMenuProc_colormat,bodyWidth=229,fSize=11
	PopupMenu popupmatcolor,mode=51,value=#"\"*COLORTABLEPOP*\""
//	PopupMenu popupinvmatcolor,pos={434,734},size={103,22},proc=PopMenuProc_colormatinv
	PopupMenu popupinvmatcolor,pos={375,675},size={89,20},proc=PopMenuProc_colormatinv,bodyWidth=89,fSize=11
	PopupMenu popupinvmatcolor,mode=1,popvalue="Normal",value=#"\"Normal;Inverse\""
//	GroupBox Matcolorscalegroup,pos={20,714},size={564,144}
	GroupBox Matcolorscalegroup,pos={17,657},size={486,133}
//	GroupBox Matcolorscalegroup,title="Matrix color scale",fSize=12,fStyle=1
	GroupBox Matcolorscalegroup,title="Matrix color scale",fSize=11,fStyle=1
	GroupBox Matcolorscalegroup,fColor=(1,3,39321)
//	Button button75,pos={821,687},size={33,14},disable=1,proc=ButtonProc_make_table_hv_kz,fSize=9
	Button button75,pos={706,632},size={29,13},disable=1,proc=ButtonProc_make_table_hv_kz,fSize=8
	Button button75,title="Table"
//	Button button76,pos={821,704},size={33,14},disable=1,proc=ButtonProc_CVT2K_vs_hv,fSize=9
	Button button76,pos={706,648},size={29,13},disable=1,proc=ButtonProc_CVT2K_vs_hv,fSize=8
	Button button76,title="Map hv"
//	Button button77,pos={821,721},size={33,14},disable=1,proc=ButtonProc_CVT2K_vs_kz,fSize=9
	Button button77,pos={706,664},size={29,13},disable=1,proc=ButtonProc_CVT2K_vs_kz,fSize=8
	Button button77,title="Map kz"
//	Button button78,pos={856,705},size={45,14},disable=1,proc=ButtonDuplicate_hvmat3d,fSize=9
	Button button78,pos={737,649},size={38,13},disable=1,proc=ButtonDuplicate_hvmat3d,fSize=8
	Button button78,title="-->mat3d"
//	Button button79,pos={856,721},size={45,14},disable=1,proc=ButtonDuplicate_kzmat3d,fSize=9
	Button button79,pos={737,664},size={38,13},disable=1,proc=ButtonDuplicate_kzmat3d,fSize=8
	Button button79,title="-->mat3d"
//	Button button80,pos={920,705},size={18,14},disable=1,proc=ButtonProc_mat3dVD_pi,fSize=9
	Button button80,pos={792,649},size={15,13},disable=1,proc=ButtonProc_mat3dVD_pi,fSize=8
	Button button80,title="VD",labelBack=(56797,60138,63479)
//	Button button81,pos={953,687},size={36,14},disable=1,proc=ButtonProc_mat3dfsploter,fSize=9
	Button button81,pos={820,632},size={31,13},disable=1,proc=ButtonProc_mat3dfsploter,fSize=8
	Button button81,title="-->Plot",labelBack=(56797,60138,63479)
//	Button button82,pos={953,705},size={36,14},disable=1,proc=ButtonProc_mat3dVDfsploter,fSize=9
	Button button82,pos={820,649},size={31,13},disable=1,proc=ButtonProc_mat3dVDfsploter,fSize=8
	Button button82,title="-->Plot",labelBack=(56797,60138,63479)
//	Button button83,pos={920,721},size={18,14},disable=1,proc=ButtonProc_mat3dHD_pi,fSize=9
	Button button83,pos={792,664},size={15,13},disable=1,proc=ButtonProc_mat3dHD_pi,fSize=8
	Button button83,title="HD",labelBack=(56797,60138,63479)
//	Button button84,pos={953,721},size={36,14},disable=1,proc=ButtonProc_mat3dHDfsploter,fSize=9
	Button button84,pos={820,664},size={31,13},disable=1,proc=ButtonProc_mat3dHDfsploter,fSize=8
	Button button84,title="-->Plot",labelBack=(56797,60138,63479)
//	Button button85,pos={978,688},size={14,14},disable=1,proc=ButtonProc_mat3dkrot,fSize=9
	Button button85,pos={842,633},size={12,13},disable=1,proc=ButtonProc_mat3dkrot,fSize=8
	Button button85,title="Q",font="Wingdings 3",fStyle=0
	Button button85,fColor=(44461,65535,27242)
//	Button button86,pos={978,705},size={14,14},disable=1,proc=ButtonProc_mat3dkVDrot,fSize=9
	Button button86,pos={842,649},size={12,13},disable=1,proc=ButtonProc_mat3dkVDrot,fSize=8
	Button button86,title="Q",font="Wingdings 3",fStyle=0
	Button button86,fColor=(44461,65535,27242)
//	Button button87,pos={978,721},size={14,14},disable=1,proc=ButtonProc_mat3dkHDrot,fSize=9
	Button button87,pos={842,664},size={12,13},disable=1,proc=ButtonProc_mat3dkHDrot,fSize=8
	Button button87,title="Q",font="Wingdings 3",fStyle=0
	Button button87,fColor=(44461,65535,27242)
//	Button button88,pos={962,738},size={27,14},disable=1,proc=ButtonProcInterp3D,fSize=9
	Button button88,pos={828,679},size={23,13},disable=1,proc=ButtonProcInterp3D,fSize=8
	Button button88,title="Interp"
//	Button button89,pos={272,782},size={119,18},disable=1,proc=ButtonProcCutNaNedges
	Button button89,pos={234,720},size={102,16},disable=1,proc=ButtonProcCutNaNedges
//	Button button89,title="CutNaNedges",fSize=11
	Button button89,title="CutNaNedges",fSize=10
//	Button button90,pos={153,841},size={79,18},disable=1,proc=Button_set_auto_axis,fSize=12
	Button button90,pos={134,777},size={63,16},disable=1,proc=Button_set_auto_axis,fSize=11
	Button button90,title="Auto axes"
//	Button button91,pos={220,808},size={72,18},disable=1,proc=Button_adjust_to_fp,fSize=12
	Button button91,pos={189,744},size={62,16},disable=1,proc=Button_adjust_to_fp,fSize=11
	Button button91,title="Fix FP 1"
//	Button button92,pos={295,808},size={32,18},disable=1,proc=Button_adjust_all_to_fp,fSize=12
	Button button92,pos={254,744},size={27,16},disable=1,proc=Button_adjust_all_to_fp,fSize=11
	Button button92,title="All"
//	Button button93,pos={20,708},size={161,18},disable=1,proc=ButtonProc_curv_Zhang
	Button button93,pos={17,652},size={139,16},disable=1,proc=ButtonProc_curv_Zhang
//	Button button93,title="Peng's Curvature",fSize=12
	Button button93,title="Peng's Curvature",fSize=11
	Button button93,fColor=(58339,38036,44975)
//	Button button94,pos={17,769},size={126,18},disable=1,proc=ButtonProc_findEres,fSize=12
	Button button94,pos={15,708},size={108,16},disable=1,proc=ButtonProc_findEres,fSize=11
	Button button94,title="E-Resolution"
	Button button94,labelBack=(56797,60138,63479),fStyle=0,fColor=(50886,41634,61423)
//	Button button95,pos={454,755},size={92,18},disable=1,proc=ButtonProcAVG_tool,fSize=12
	Button button95,pos={391,695},size={79,16},disable=1,proc=ButtonProcAVG_tool,fSize=11
	Button button95,title="AVG_tool",fStyle=0,fColor=(38550,43947,65535)
//	Button button111,pos={821,737},size={33,14},disable=1,proc=ButtonProc_symmat3dhv,fSize=9
	Button button111,pos={706,678},size={29,13},disable=1,proc=ButtonProc_symmat3dhv,fSize=8
	Button button111,title="Sym hv"
//	Button button112,pos={850,704},size={14,14},disable=1,proc=ButtonProc_mat3dVC_pi,fSize=9
	Button button112,pos={731,648},size={12,13},disable=1,proc=ButtonProc_mat3dVC_pi,fSize=8
	Button button112,title="C",labelBack=(56797,60138,63479)
//	Button button113,pos={850,721},size={14,14},disable=1,proc=ButtonProc_mat3dHC_pi,fSize=9
	Button button113,pos={731,664},size={12,13},disable=1,proc=ButtonProc_mat3dHC_pi,fSize=8
	Button button113,title="C",labelBack=(56797,60138,63479)
//	Button button114,pos={939,705},size={14,14},disable=1,proc=ButtonProc_mat3dVC_pi,fSize=9
	Button button114,pos={808,649},size={12,13},disable=1,proc=ButtonProc_mat3dVC_pi,fSize=8
	Button button114,title="C",labelBack=(56797,60138,63479)
//	Button button115,pos={939,721},size={14,14},disable=1,proc=ButtonProc_mat3dHC_pi,fSize=9
	Button button115,pos={808,664},size={12,13},disable=1,proc=ButtonProc_mat3dHC_pi,fSize=8
	Button button115,title="C",labelBack=(56797,60138,63479)
//	Button lykongmap,pos={852,760},size={91,18},proc=ButtonProc_kly_mapping,fSize=12
	Button lykongmap,pos={733,700},size={78,16},proc=ButtonProc_kly_mapping,fSize=11
	Button lykongmap,title="map k\\Bx\\M-k\\By"
//	Button button00,pos={852,805},size={91,18},proc=ButtonProc_renormcuts_k,fSize=12
	Button button00,pos={733,741},size={78,16},proc=ButtonProc_renormcuts_k,fSize=11
	Button button00,title="Rescale k"
//	Button button02,pos={852,782},size={91,18},proc=ButtonProc_Kz_predict,fSize=12
	Button button02,pos={733,720},size={78,16},proc=ButtonProc_Kz_predict,fSize=11
	Button button02,title="k\\Bz\\M/V\\B0\\M before"
//	Button lykongmap2,pos={945,738},size={91,18},proc=ButtonProc_kly_Kzmap,fSize=12
	Button lykongmap2,pos={813,679},size={78,16},proc=ButtonProc_kly_Kzmap,fSize=11
	Button lykongmap2,title="map k\\Bz"
//	Button MBEkly1,pos={852,849},size={91,18},proc=ButtonProc_MBE1MLTime,fSize=12
	Button MBEkly1,pos={733,781},size={78,17},proc=ButtonProc_MBE1MLTime,fSize=10,font="Arial"
	Button MBEkly1,title="MBE_1MLTime"
//	Button MBEkly2,pos={945,782},size={91,18},proc=ButtonProc_Kz_predict2,fSize=12
	Button MBEkly2,pos={813,720},size={78,16},proc=ButtonProc_Kz_predict2,fSize=11
	Button MBEkly2,title="k\\Bz\\M/V\\B0\\M after"
//	Button AuFit,pos={945,760},size={91,18},proc=ButtonProc_AuFitkly,fSize=12
	Button AuFit,pos={813,700},size={78,16},proc=ButtonProc_AuFitkly,fSize=11
	Button AuFit,title="Au Fit"
//	Button Normformap,pos={852,827},size={91,18},proc=ButtonProc_Normdivide,fSize=12
	Button Normformap,pos={733,761},size={78,16},proc=ButtonProc_Normdivide,fSize=10,font="Arial"
	Button Normformap,title="Norm for map"
//	Button button116,pos={945,827},size={91,18},proc=ButtonProc_CEM2DToKZ,fSize=12
	Button button116,pos={813,761},size={78,16},proc=ButtonProc_CEM2DToKZ,fSize=11
	Button button116,title="CEM k\\Bz\\M"
//	Button Normformap1,pos={945,849},size={91,18},proc=ButtonProc_bkremover,fSize=12
	Button Normformap1,pos={813,781},size={78,17},proc=ButtonProc_bkremover,fSize=10,font="Arial"
	Button Normformap1,title="BKG remover"
//	Button Map51,pos={107,596},size={91,16},proc=ButtonProc_findmaxBatch
	Button Map51,pos={92,549},size={78,14},proc=ButtonProc_findmaxBatch
//	Button Map51,title="Max in Batch",fSize=12
	Button Map51,title="Max in Batch",fSize=11
//	Button button_LoadAll,pos={14,142},size={114,17},proc=ButtonProc_Loaddata2,fSize=12
	Button button_LoadAll,pos={12,133},size={98,14},proc=ButtonProc_Loaddata2,fSize=10
	Button button_LoadAll,title="LD 2D"
//	Button button_LoadDA30SSRF,pos={14,161},size={114,16},proc=ButtonProc_LoadDA30,fSize=12
	Button button_LoadDA30SSRF,pos={12,149},size={98,14},proc=ButtonProc_LoadDA30,fSize=10
	Button button_LoadDA30SSRF,title="LDA30"
//	Button button3,pos={14,179},size={91,16},proc=ButtonProc_dataploter,fSize=12
	Button button3,pos={12,165},size={78,15},proc=ButtonProc_dataploter,fSize=11
	Button button3,title="Plotter",labelBack=(56797,60138,63479),fColor=(65535,54741,41891)
//	Button button05,pos={107,179},size={91,16},proc=ButtonProc_dataploter2,fSize=12
	Button button05,pos={92,165},size={78,15},proc=ButtonProc_dataploter2,fSize=11
	Button button05,title="P2",labelBack=(56797,60138,63479),fColor=(65535,54741,41891)
//	Button PeakvsGate,pos={14,578},size={91,16},proc=ButtonProc_gatemapextractpeak
	Button PeakvsGate,pos={12,532},size={78,14},proc=ButtonProc_gatemapextractpeak
//	Button PeakvsGate,title="PeakvsGate",fSize=12
	Button PeakvsGate,title="PeakvsGate",fSize=11
//	Button PKvsGrid,pos={107,578},size={91,16},proc=ButtonProc_gridextractpeak
	Button PKvsGrid,pos={92,532},size={78,14},proc=ButtonProc_gridextractpeak
//	Button PKvsGrid,title="PeakvsGrid",fSize=12
	Button PKvsGrid,title="PeakvsGrid",fSize=11
//	Button button53,pos={261,709},size={64,18},disable=1,proc=ButtonProc_SmoothMat_k23
	Button button53,pos={225,653},size={55,16},disable=1,proc=ButtonProc_SmoothMat_k23
//	Button button53,title="Sm_BS",fSize=11
	Button button53,title="Sm_BS",fSize=10
//	Button Map59,pos={14,416},size={184,25},proc=ButtonProc_getslicerData,fSize=11
	Button Map59,pos={12,383},size={158,17},proc=ButtonProc_getslicerData,fSize=11
//	Button Map59,title="3D to 2Ds \r (Grid Map)"
	Button Map59,title="3D to 2Ds (Grid Map)"
//	Button button100,pos={820,738},size={27,14},disable=1,proc=ButtonProc_CVT2EK,fSize=9
	Button button100,pos={706,679},size={23,13},disable=1,proc=ButtonProc_CVT2EK,fSize=8
	Button button100,title="\\F'symbol'θ\\F'arial' to k"
//	Button button01,pos={945,805},size={91,18},proc=ButtonProc_CVT2EK_pi_renorm,fSize=12
	Button button01,pos={813,741},size={78,16},proc=ButtonProc_CVT2EK_pi_renorm,fSize=11
	Button button01,title="\\F'symbol'θ\\F'arial' to k"
//	Button Normline2p3,pos={14,614},size={91,17},proc=ButtonProc_subsc
	Button Normline2p3,pos={12,565},size={78,15},proc=ButtonProc_subsc
//	Button Normline2p3,title="Subtset",fSize=11
	Button Normline2p3,title="Subtset",fSize=10
//	Button button03,pos={107,614},size={91,17},proc=ButtonProc_Constofftheset
	Button button03,pos={92,565},size={78,15},proc=ButtonProc_Constofftheset
//	Button button03,title="Offset The",fSize=12
	Button button03,title="Offset The",fSize=11
//	Button button04,pos={14,596},size={91,16},proc=ButtonProc_LiFeAsfindmiushift
	Button button04,pos={12,549},size={78,14},proc=ButtonProc_LiFeAsfindmiushift
//	Button button04,title="µ-shift LFA",fSize=12
	Button button04,title="µ-shift LFA",fSize=11
//	Button Symx3,pos={215,248},size={44,15},proc=ButtonProc_xplusall
	Button Symx3,pos={185,228},size={38,14},proc=ButtonProc_xplusall
//	Button Symx3,title="V+",fSize=11
	Button Symx3,title="V+",fSize=10
//	Button Map13,pos={308,216},size={91,14},proc=ButtonProc_Layoutmap
	Button Map13,pos={265,199},size={78,13},proc=ButtonProc_Layoutmap
//	Button Map13,title="VMap",fSize=11
	Button Map13,title="VMap",fSize=10
//	Button Symx1,pos={215,183},size={184,14},proc=ButtonProc_displaymulti
	Button Symx1,pos={185,168},size={158,13},proc=ButtonProc_displaymulti
//	Button Symx1,title="Display Waterfall",fSize=11
	Button Symx1,title="Display Waterfall",fSize=10
//	Button Symx2,pos={308,106},size={91,14},proc=ButtonProc_extractfromdos
	Button Symx2,pos={265,98},size={78,12},proc=ButtonProc_extractfromdos
//	Button Symx2,title="ExSTS",fSize=11
	Button Symx2,title="ExSTS",fSize=10
//	Button Symx4,pos={261,248},size={45,15},proc=ButtonProc_xmultisall
	Button Symx4,pos={225,228},size={38,14},proc=ButtonProc_xmultisall
//	Button Symx4,title="V*",fSize=11
	Button Symx4,title="V*",fSize=10
//	Button Map1,pos={215,309},size={184,15},proc=ButtonProc_Linenorm
	Button Map1,pos={185,284},size={158,14},proc=ButtonProc_Linenorm
//	Button Map1,title="LnNorm FitAll",fSize=11
	Button Map1,title="LnNorm FitAll",fSize=10
//	Button Normline2p,pos={215,326},size={136,14},proc=ButtonProc_line2p
	Button Normline2p,pos={185,300},size={117,13},proc=ButtonProc_line2p
//	Button Normline2p,title="Old LnNorm2P",fSize=11
	Button Normline2p,title="Old LnNorm2P",fSize=10
//	Button Map5,pos={215,359},size={91,15},proc=ButtonProc_normwavemulti
	Button Map5,pos={185,330},size={78,14},proc=ButtonProc_normwavemulti,font="Arial"
//	Button Map5,title="NumNorm_SR",fSize=11,fColor=(65535,59881,38293)
	Button Map5,title="NumNorm_SR",fSize=10,fColor=(65535,59881,38293)
//	Button Map7,pos={416,440},size={184,17},proc=ButtonProc_Interpoint
	Button Map7,pos={358,405},size={158,15},proc=ButtonProc_Interpoint
//	Button Map7,title="Interpolate All",fSize=12
	Button Map7,title="Interpolate All",fSize=11
//	Button Map8,pos={215,232},size={91,14},proc=ButtonProc_Isolate2C
	Button Map8,pos={185,214},size={78,12},proc=ButtonProc_Isolate2C
//	Button Map8,title="Ratio",fSize=11
	Button Map8,title="Ratio",fSize=10
//	Button Map9,pos={416,460},size={91,17},proc=ButtonProc_duplicateall
	Button Map9,pos={358,423},size={78,16},proc=ButtonProc_duplicateall
//	Button Map9,title="Dup All",fSize=12
	Button Map9,title="Dup All",fSize=11
//	Button Map2,pos={308,248},size={45,15},proc=ButtonProc_addyall
	Button Map2,pos={265,228},size={39,14},proc=ButtonProc_addyall
//	Button Map2,title="Y+",fSize=11
	Button Map2,title="Y+",fSize=10
//	Button Map03,pos={353,326},size={46,14},proc=ButtonProc_selectlinenorm
	Button Map03,pos={304,300},size={39,13},proc=ButtonProc_selectlinenorm
//	Button Map03,title="all",fSize=11
	Button Map03,title="all",fSize=10
//	Button Map01,pos={416,499},size={91,17},proc=ButtonProc_Areacurve
	Button Map01,pos={358,459},size={78,15},proc=ButtonProc_Areacurve
//	Button Map01,title="Area All",fSize=12
	Button Map01,title="Area All",fSize=11
//	Button Map02,pos={416,539},size={184,17},proc=ButtonProc_summul
	Button Map02,pos={358,496},size={158,15},proc=ButtonProc_summul
//	Button Map02,title="SumTrace",fSize=12
	Button Map02,title="SumTrace",fSize=11
//	Button Map07,pos={416,519},size={184,17},proc=ButtonProc_2ndDall
	Button Map07,pos={358,478},size={158,15},proc=ButtonProc_2ndDall
//	Button Map07,title="2ndDif All",fSize=12
	Button Map07,title="2ndDif All",fSize=11
//	Button Map10,pos={308,359},size={91,15},proc=ButtonProc_normwavemulti2
	Button Map10,pos={265,330},size={78,14},proc=ButtonProc_normwavemulti2,font="Arial"
//	Button Map10,title="NormNum_TR",fSize=11
	Button Map10,title="NormNum_TR",fSize=10
//	Button Map11,pos={416,629},size={184,17},proc=ButtonProc_sigma
	Button Map11,pos={358,579},size={158,15},proc=ButtonProc_sigma
//	Button Map11,title="Data_sigma",fSize=12
	Button Map11,title="Data_sigma",fSize=11
//	Button Map12,pos={215,482},size={184,14},proc=ButtonProc_savefitdata
	Button Map12,pos={185,444},size={158,13},proc=ButtonProc_savefitdata
//	Button Map12,title="Reader_Mpk2.0",fSize=11
	Button Map12,title="Reader_Mpk2.0",fSize=10
//	Button Map14,pos={416,608},size={184,17},proc=ButtonProc_comparea
	Button Map14,pos={358,560},size={158,15},proc=ButtonProc_comparea
//	Button Map14,title="Comp_MultiSet",fSize=12
	Button Map14,title="Comp_MultiSet",fSize=11
//	Button Map15,pos={416,420},size={91,17},proc=ButtonProc_renameall
	Button Map15,pos={358,387},size={78,15},proc=ButtonProc_renameall
//	Button Map15,title="Rename",fSize=12
	Button Map15,title="Rename",fSize=11
//	Button Symx9,pos={215,106},size={91,14},proc=ButtonProc_interpavedata
	Button Symx9,pos={185,98},size={78,12},proc=ButtonProc_interpavedata
//	Button Symx9,title="Intra",fSize=11
	Button Symx9,title="Intra",fSize=10
//	Button Map16,pos={355,248},size={44,15},proc=ButtonProc_myall
	Button Map16,pos={305,228},size={38,14},proc=ButtonProc_myall
//	Button Map16,title="Y*",fSize=11
	Button Map16,title="Y*",fSize=10
//	Button Map20,pos={215,575},size={136,15},proc=ButtonProc_ExtractSTS
	Button Map20,pos={185,529},size={117,14},proc=ButtonProc_ExtractSTS
//	Button Map20,title="ExtractSTS",fSize=11
	Button Map20,title="ExtractSTS",fSize=10
//	Button Map21,pos={215,592},size={184,14},proc=ButtonProc_2DSTS
	Button Map21,pos={185,545},size={158,13},proc=ButtonProc_2DSTS
//	Button Map21,title="2D STS",fSize=11
	Button Map21,title="2D STS",fSize=10
//	Button Map22,pos={215,559},size={184,14},proc=ButtonProc_IExyf
	Button Map22,pos={185,515},size={158,12},proc=ButtonProc_IExyf
//	Button Map22,title="dI/dV(E,x,y)",fSize=11
	Button Map22,title="dI/dV(E,x,y)",fSize=10
//	Button Map23,pos={215,652},size={184,15},proc=ButtonProc_exwidth
	Button Map23,pos={185,600},size={158,13},proc=ButtonProc_exwidth
//	Button Map23,title="Extract_Width",fSize=11
	Button Map23,title="Extract_Width",fSize=10
//	Button Map24,pos={416,649},size={184,17},proc=ButtonProc_autoclbzero
	Button Map24,pos={358,597},size={158,16},proc=ButtonProc_autoclbzero
//	Button Map24,title="Individual Shift",fSize=12
	Button Map24,title="Individual Shift",fSize=11
//	Button Map19,pos={215,636},size={184,14},proc=ButtonProc_extracnumfromstr
	Button Map19,pos={185,585},size={158,13},proc=ButtonProc_extracnumfromstr
//	Button Map19,title="Extract_dI/dV",fSize=11
	Button Map19,title="Extract_dI/dV",fSize=10
//	Button Symx0,pos={215,122},size={90,15},proc=ButtonProc_Loadnewmk
	Button Symx0,pos={185,112},size={77,14},proc=ButtonProc_Loadnewmk
//	Button Symx0,title="Ld_Nnis",fSize=11,fColor=(65535,59881,38293)
	Button Symx0,title="Ld_Nnis",fSize=10,fColor=(65535,59881,38293)
//	Button Symx01,pos={363,122},size={36,15},proc=ButtonProc_dataplotersts
	Button Symx01,pos={312,112},size={31,14},proc=ButtonProc_dataplotersts
//	Button Symx01,title="P",fSize=11
	Button Symx01,title="P",fSize=10
//	Button Map30,pos={215,139},size={146,14},proc=ButtonProc_addper
	Button Map30,pos={185,128},size={126,13},proc=ButtonProc_addper
//	Button Map30,title="AverSlice (R9)",fSize=11
	Button Map30,title="AverSlice (R9)",fSize=10
//	Button Map31,pos={308,232},size={91,14},proc=ButtonProc_shift
	Button Map31,pos={265,214},size={78,12},proc=ButtonProc_shift
//	Button Map31,title="Offset",fSize=11
	Button Map31,title="Offset",fSize=10
//	Button Map32,pos={277,404},size={60,15},proc=ButtonProc_gapdiis,fColor=(62451,52685,56540)
	Button Map32,pos={238,372},size={52,13},proc=ButtonProc_gapdiis,fColor=(62451,52685,56540)
//	Button Map32,title="2D_LS",fSize=11
	Button Map32,title="2D_LS",fSize=10
//	Button Map33,pos={416,587},size={184,17},proc=ButtonProc_twosetdifference
	Button Map33,pos={358,540},size={158,15},proc=ButtonProc_twosetdifference
//	Button Map33,title="Two set Diffe",fSize=12
	Button Map33,title="Two set Diffe",fSize=11
//	Button Normline2p1,pos={215,498},size={184,15},proc=ButtonProc_DyneFit
	Button Normline2p1,pos={185,458},size={158,14},proc=ButtonProc_DyneFit
//	Button Normline2p1,title="Empirical SC Fit",fSize=11
	Button Normline2p1,title="Empirical SC Fit",fSize=10
//	Button Symx03,pos={363,139},size={36,14},proc=ButtonProc_autodisplay
	Button Symx03,pos={312,128},size={31,13},proc=ButtonProc_autodisplay
//	Button Symx03,title="A",fSize=11
	Button Symx03,title="A",fSize=10
//	Button Normline2p2,pos={215,515},size={184,14},proc=ButtonProc_DyneFitS
	Button Normline2p2,pos={185,474},size={158,13},proc=ButtonProc_DyneFitS
//	Button Normline2p2,title="Empirical SC-SC Fit",fSize=11
	Button Normline2p2,title="Empirical SC-SC Fit",fSize=10
//	Button Map37,pos={509,420},size={91,17},proc=ButtonProc_renamep
	Button Map37,pos={438,387},size={78,15},proc=ButtonProc_renamep
//	Button Map37,title="Partial",fSize=12
	Button Map37,title="Partial",fSize=11
//	Button Symx06,pos={307,122},size={54,15},proc=ButtonProc_Loadnewmkfab
	Button Symx06,pos={264,112},size={47,14},proc=ButtonProc_Loadnewmkfab
//	Button Symx06,title="Ave",fSize=11
	Button Symx06,title="Ave",fSize=10
//	Button Map4,pos={509,460},size={91,17},proc=ButtonProc_duplicatepart
	Button Map4,pos={438,423},size={78,16},proc=ButtonProc_duplicatepart
//	Button Map4,title="x1~x2",fSize=12
	Button Map4,title="x1~x2",fSize=11
//	Button Map57,pos={353,575},size={46,15},proc=ButtonProc_ExtractSTSall
	Button Map57,pos={304,529},size={39,14},proc=ButtonProc_ExtractSTSall
//	Button Map57,title="all",fSize=11
	Button Map57,title="all",fSize=10
//	Button Map0,pos={416,479},size={91,17},proc=ButtonProc_smoothall
	Button Map0,pos={358,441},size={78,15},proc=ButtonProc_smoothall
//	Button Map0,title="Smt All",fSize=12
	Button Map0,title="Smt All",fSize=11
//	Button Map04,pos={509,499},size={91,17},proc=ButtonProc_rescaleallpr
	Button Map04,pos={438,459},size={78,15},proc=ButtonProc_rescaleallpr
//	Button Map04,title="Rsclall",fSize=12
	Button Map04,title="Rsclall",fSize=11
//	Button Map61,pos={14,443},size={91,26},proc=ButtonProc_extract3dslinecut,fSize=11
	Button Map61,pos={12,403},size={78,26},proc=ButtonProc_extract3dslinecut,fSize=10,font="Arial"
	Button Map61,title="Reorder 2D\r(Grid Linecut)"
//	Button Map62,pos={107,443},size={91,26},proc=ButtonProc_slice1ddpro,fSize=11
	Button Map62,pos={92,403},size={78,26},proc=ButtonProc_slice1ddpro,fSize=10,font="Arial"
	Button Map62,title="2D to 1Ds\r(Grid Linecut)"
//	Button Map63,pos={215,421},size={91,14},proc=ButtonProc_linecutgapdistrpp
	Button Map63,pos={185,388},size={78,12},proc=ButtonProc_linecutgapdistrpp
//	Button Map63,title="1D_LS",fSize=11
	Button Map63,title="1D_LS",fSize=10
//	Button KMExist,pos={14,471},size={184,15},proc=ButtonProc_exitkm,fSize=11
	Button KMExist,pos={12,432},size={158,16},proc=ButtonProc_exitkm,fSize=11
	Button KMExist,title="Clean"
//	Button buttonhelptools3,pos={8,686},size={66,18},disable=1,fSize=12
	Button buttonhelptools3,pos={7,631},size={57,17},disable=1,fSize=11
//	Button Map75,pos={215,404},size={60,15},proc=ButtonProc_gapdiisGuassian,fColor=(62451,52685,56540)
	Button Map75,pos={185,372},size={52,13},proc=ButtonProc_gapdiisGuassian,fColor=(62451,52685,56540)
//	Button Map75,title="2D_G",fSize=11
	Button Map75,title="2D_G",fSize=10
//	Button Map76,pos={339,404},size={60,15},proc=ButtonProc_gapdiisGuassian2,fColor=(62451,52685,56540)
	Button Map76,pos={292,372},size={51,13},proc=ButtonProc_gapdiisGuassian2,fColor=(62451,52685,56540),font="Arial Narrow"
//	Button Map76,title="2D_GCB ",fSize=11
	Button Map76,title="2D_GCB ",fSize=10
//	Button Map69,pos={990,129},size={46,18},proc=ButtonProc_Makelatticedata
	Button Map69,pos={852,119},size={39,16},proc=ButtonProc_Makelatticedata
//	Button Map69,title="Old",fSize=12
	Button Map69,title="Old",fSize=11
//	Button Map70,pos={308,421},size={91,14},proc=ButtonProc_gapdiisGuassian3
	Button Map70,pos={265,388},size={78,12},proc=ButtonProc_gapdiisGuassian3
//	Button Map70,title="1D_GCB",fSize=11
	Button Map70,title="1D_GCB",fSize=10
//	Button SMap,pos={215,199},size={90,15},proc=ButtonProc_map
	Button SMap,pos={185,183},size={77,13},proc=ButtonProc_map
//	Button SMap,title="Linecut",fSize=11
	Button SMap,title="Linecut",fSize=10
//	Button SMap1,pos={307,199},size={54,15},proc=ButtonProc_mapaa
	Button SMap1,pos={264,183},size={47,13},proc=ButtonProc_mapaa
//	Button SMap1,title="Lc1",fSize=11
	Button SMap1,title="Lc1",fSize=10
//	Button Map3,pos={215,216},size={91,14},proc=ButtonProc_InterpSTS
	Button Map3,pos={185,199},size={78,13},proc=ButtonProc_InterpSTS
//	Button Map3,title="InterpL",fSize=11
	Button Map3,title="InterpL",fSize=10
//	Button SMap2,pos={363,199},size={36,15},proc=ButtonProc_mapaa2
	Button SMap2,pos={312,183},size={31,13},proc=ButtonProc_mapaa2
//	Button SMap2,title="2",fSize=11
	Button SMap2,title="2",fSize=10
//	Button Line2D2,pos={617,111},size={162,18},proc=ButtonProc_linecutFFT
	Button Line2D2,pos={531,102},size={139,16},proc=ButtonProc_linecutFFT
//	Button Line2D2,title="Line@2D(2)",fSize=12
	Button Line2D2,title="Line@2D(2)",fSize=11
//	Button Rotate4,pos={781,111},size={54,18},proc=ButtonProc_linecutFFT2
	Button Rotate4,pos={672,102},size={47,16},proc=ButtonProc_linecutFFT2
//	Button Rotate4,title="(1)",fSize=12
	Button Rotate4,title="(1)",fSize=11
//	Button Line2D3,pos={765,87},size={70,17},proc=ButtonProc_FFTr
	Button Line2D3,pos={658,80},size={61,15},proc=ButtonProc_FFTr
//	Button Line2D3,title="FFT",fSize=12
	Button Line2D3,title="FFT",fSize=11
//	Button Map45,pos={509,479},size={91,17},proc=ButtonProc_smoothallmatrix
	Button Map45,pos={438,441},size={78,15},proc=ButtonProc_smoothallmatrix
//	Button Map45,title="(2D)",fSize=12
	Button Map45,title="(2D)",fSize=11
//	Button Map78,pos={619,180},size={124,22},proc=ButtonProc_ffc,fSize=13,fColor=(53456,58082,63736)
//	Button Map78,pos={619,169},size={105,20},proc=ButtonProc_ffc,fSize=11,fColor=(53456,58082,63736)
	Button Map78,pos={533,156},size={90,17},proc=ButtonProc_ffc,fSize=10,fColor=(53456,58082,63736)
//	Button Map78,title="Launch"
	Button Map78,title="Launch C4"
//	Button Map79,pos={746,171},size={86,18},proc=ButtonProc_GPAc
//	Button Map79,pos={619,192},size={51,19},proc=ButtonProc_GPAc
	Button Map79,pos={533,177},size={44,17},proc=ButtonProc_GPAc
//	Button Map79,title="getA",fSize=12
//	Button Map79,title="getA",fSize=11
	Button Map79,title="getA",fSize=10
//	Button Map80,pos={746,194},size={86,18},proc=ButtonProc_GpBc
//	Button Map80,pos={672,192},size={52,19},proc=ButtonProc_GpBc
	Button Map80,pos={578,177},size={45,17},proc=ButtonProc_GpBc
//	Button Map80,title="getB",fSize=12
//	Button Map80,title="getB",fSize=11
	Button Map80,title="getB",fSize=10
//	Button Map84,pos={622,328},size={60,18},proc=ButtonProc_C4sheargetparac
//	Button Map84,pos={621,321},size={51,16},proc=ButtonProc_C4sheargetparac
	Button Map84,pos={534,295},size={44,15},proc=ButtonProc_C4sheargetparac
//	Button Map84,title="Coef",fSize=12
//	Button Map84,title="Coef 4",fSize=10
	Button Map84,title="Coef 4",fSize=9
//	Button button96,pos={108,758},size={43,18},proc=ButtonProc_colorFFT,fSize=12
	Button button96,pos={93,698},size={37,16},proc=ButtonProc_colorFFT,fSize=11
	Button button96,title="FFT"
//	SetVariable setvargrnum1,pos={226,715},size={80,18},proc=SetVarProc_changeds
	SetVariable setvargrnum1,pos={195,656},size={69,17},proc=SetVarProc_changeds,fSize=11
	SetVariable setvargrnum1,title="\\Z10σ",labelBack=(56797,60138,63479)
	SetVariable setvargrnum1,limits={0.1,inf,0.5},value=timesg
//	PopupMenu popuptest,pos={245,750},size={161,22},bodyWidth=161,disable=1,proc=PopMenuProc_more2
	PopupMenu popuptest,pos={211,691},size={139,20},bodyWidth=139,disable=1,proc=PopMenuProc_more2,fSize=11
	PopupMenu popuptest,mode=6,popvalue="Viridis",value=#"WaveList(\"*\",\";\",\"\",root:Packages:NewColortable:)"
//	Button C,pos={415,751},size={56,18},disable=1,proc=ButtonProc_color_edc_more2,fSize=12
	Button C,pos={357,691},size={48,16},disable=1,proc=ButtonProc_color_edc_more2,fSize=11
	Button C,title="Color"
//	PopupMenu popuptest1,pos={163,756},size={281,22},bodyWidth=281,proc=PopMenuProc_colormatmore2
	PopupMenu popuptest1,pos={140,697},size={242,20},bodyWidth=242,proc=PopMenuProc_colormatmore2,fSize=11
	PopupMenu popuptest1,mode=1,popvalue="Cividis",value=#"WaveList(\"*\",\";\",\"\",root:Packages:NewColortable:)"
//	Button button62,pos={14,225},size={184,15},proc=ButtonProc_Smart2DEMDC,fColor=(63736,54741,54741)
	Button button62,pos={12,207},size={158,13},proc=ButtonProc_Smart2DEMDC,fColor=(63736,54741,54741)
//	Button button62,title="2D Multifunc. Displayer",fSize=11
	Button button62,title="2D Multifunc. Displayer",fSize=10
//	Button Symx07,pos={852,224},size={90,18},proc=ButtonProc_dddautoremovejump1DC
	Button Symx07,pos={733,206},size={78,16},proc=ButtonProc_dddautoremovejump1DC
//	Button Symx07,title="Jump1D",fSize=12
	Button Symx07,title="Jump1D",fSize=11
//	Button Symx02,pos={944,224},size={45,18},proc=ButtonProc_fix_map
	Button Symx02,pos={812,206},size={39,16},proc=ButtonProc_fix_map
//	Button Symx02,title="Pt",fSize=12
	Button Symx02,title="Pt",fSize=11
//	Button Symx08,pos={852,245},size={121,18},proc=ButtonProc_cnfyjc
	Button Symx08,pos={733,226},size={104,16},proc=ButtonProc_cnfyjc
//	Button Symx08,title="Jump 2D",fSize=12
	Button Symx08,title="Jump 2D",fSize=11
//	Button Symx04,pos={975,245},size={61,18},proc=ButtonProc_fixline
	Button Symx04,pos={839,226},size={52,16},proc=ButtonProc_fixline
//	Button Symx04,title="Line",fSize=12
	Button Symx04,title="Line",fSize=11
//	Button Symx10,pos={852,267},size={184,18},proc=ButtonProc_correct2Dmapc
	Button Symx10,pos={733,246},size={158,16},proc=ButtonProc_correct2Dmapc
//	Button Symx10,title="Fix Gate Leak",fSize=12
	Button Symx10,title="Fix Gate Leak",fSize=11
//	Button Normline2p4,pos={215,342},size={184,15},proc=ButtonProc_linenorm2pongraphc
	Button Normline2p4,pos={185,315},size={158,13},proc=ButtonProc_linenorm2pongraphc
//	Button Normline2p4,title="LnBkg (frm graph)",fSize=11
	Button Normline2p4,title="LnBkg (frm graph)",fSize=10
//	Button Symx11,pos={852,289},size={184,18},proc=ButtonProc_Conslevel
	Button Symx11,pos={733,266},size={158,16},proc=ButtonProc_Conslevel
//	Button Symx11,title="Rmv.  Fig Trend",fSize=12
	Button Symx11,title="Rmv.  Fig Trend",fSize=11
//	Button DeletePoints5,pos={130,145},size={68,29},proc=ButtonProc_killags
	Button DeletePoints5,pos={112,133},size={58,30},proc=ButtonProc_killags
//	Button DeletePoints5,title="KILL\rGraphs",labelBack=(56797,60138,63479),fSize=11
	Button DeletePoints5,title="KILL\rGraphs",labelBack=(56797,60138,63479),fSize=10
	Button DeletePoints5,fStyle=1,fColor=(63479,47545,46517)
//	Button Jumpcal,pos={14,633},size={184,16},proc=ButtonProc_stepmove
	Button Jumpcal,pos={12,583},size={158,14},proc=ButtonProc_stepmove
//	Button Jumpcal,title="Jump Cal",labelBack=(56797,60138,63479),fSize=13,fStyle=1
	Button Jumpcal,title="Jump Cal",labelBack=(56797,60138,63479),fSize=12,fStyle=1
	Button Jumpcal,fColor=(65535,39064,47288)
//	Button Map77,pos={14,651},size={91,16},proc=ButtonProc_convertG
	Button Map77,pos={12,599},size={78,14},proc=ButtonProc_convertG
//	Button Map77,title="CtG",fSize=12
	Button Map77,title="CtG",fSize=11
//	Button Map82,pos={107,651},size={91,16},proc=ButtonProc_reorg2ndd
	Button Map82,pos={92,599},size={78,14},proc=ButtonProc_reorg2ndd
//	Button Map82,title="LtE",fSize=12
	Button Map82,title="LtE",fSize=11
//	SetVariable setvarsetciu,pos={312,716},size={268,16},proc=SetVarProc_colormatmorevv
	SetVariable setvarsetciu,pos={269,656},size={230,17},proc=SetVarProc_colormatmorevv,fSize=11
	SetVariable setvarsetciu,title="\\JLdvg_bwr_20_95_c54"
	SetVariable setvarsetciu,labelBack=(56797,60138,63479)
	SetVariable setvarsetciu,limits={0,107,1},value=colorindexuser,textAlign=1
//	SetVariable setvarsetciu1,pos={249,774},size={268,16},disable=1,proc=SetVarProc_colormatmorevvline
	SetVariable setvarsetciu1,pos={214,712},size={231,15},disable=1,proc=SetVarProc_colormatmorevvline,fSize=11
	SetVariable setvarsetciu1,title="\\JLSpectrumBlack"
	SetVariable setvarsetciu1,labelBack=(56797,60138,63479)
	SetVariable setvarsetciu1,limits={0,97,1},value=colorsetedc3,textAlign=2
//	Button button73,pos={277,836},size={228,18},disable=1,proc=ButtonProc_RGBimagetoIntensity2
	Button button73,pos={238,770},size={197,16},disable=1,proc=ButtonProc_RGBimagetoIntensity2
//	Button button73,title="Extract Image Data From Paper",fSize=9
	Button button73,title="Extract Image Data From Paper",fSize=8
//	Button Map88,pos={14,242},size={184,16},proc=ButtonProc_Cons3dplot,fColor=(63736,54741,54741)
	Button Map88,pos={12,223},size={158,14},proc=ButtonProc_Cons3dplot,fColor=(63736,54741,54741)
//	Button Map88,title="3D Multifunc. Displayer",fSize=12
	Button Map88,title="3D Multifunc. Displayer",fSize=11
//	Button Map85,pos={622,353},size={50,18},proc=ButtonProc_C4shearcorrectc
//	Button Map85,pos={621,357},size={23,16},proc=ButtonProc_C4shearcorrectc
	Button Map85,pos={534,329},size={20,14},proc=ButtonProc_C4shearcorrectc,font="Arial Narrow"
//	Button Map85,title="Go",fSize=12
	Button Map85,title="Go",fSize=9
//	Button Map89,pos={674,353},size={50,18},proc=ButtonProc_Shearmat3d
//	Button Map89,pos={646,357},size={26,16},proc=ButtonProc_Shearmat3d
	Button Map89,pos={556,329},size={22,14},proc=ButtonProc_Shearmat3d
//	Button Map89,title="Go3D",fSize=12
	Button Map89,title="3D",fSize=9
//	Button Symx15,pos={215,265},size={91,14},proc=ButtonProc_renormcuts_k
	Button Symx15,pos={185,244},size={78,13},proc=ButtonProc_renormcuts_k
//	Button Symx15,title="Rscl.*/",fSize=11
	Button Symx15,title="Rscl.*/",fSize=10
//	Button button97,pos={852,738},size={91,18},proc=ButtonProc_EMDC
	Button button97,pos={733,679},size={78,16},proc=ButtonProc_EMDC
//	Button button97,title="EMDC",fSize=12
	Button button97,title="EMDC",fSize=11
//	Button Symx17,pos={308,265},size={91,14},proc=ButtonProc_rescale_pi
	Button Symx17,pos={265,244},size={78,13},proc=ButtonProc_rescale_pi
//	Button Symx17,title="Rscl.+-",fSize=11
	Button Symx17,title="Rscl.+-",fSize=10
//	Button button28,pos={215,437},size={184,15},proc=ButtonProc_t2nddpeakc
	Button button28,pos={185,402},size={158,14},proc=ButtonProc_t2nddpeakc
//	Button button28,title="MultiPeak 1D",fSize=11,fColor=(65535,59881,38293)
	Button button28,title="MultiPeak 1D",fSize=10,fColor=(65535,59881,38293)
//	Button Symx18,pos={991,224},size={45,18},proc=ButtonProc_ddd
	Button Symx18,pos={853,206},size={38,16},proc=ButtonProc_ddd
//	Button Symx18,title="Sgl.",fSize=12
	Button Symx18,title="Sgl.",fSize=11
//	Button Map81,pos={622,242},size={38,18},proc=ButtonProc_FTc
//	Button Map81,pos={622,241},size={28,19},proc=ButtonProc_FTc
	Button Map81,pos={534,222},size={23,17},proc=ButtonProc_FTc
//	Button Map81,title="Q\\BC4",fSize=12
//	Button Map81,title="Q4",fSize=10
	Button Map81,title="Q4",fSize=9
//	TitleBox title0,pos={852,106},size={184,20}
	TitleBox title0,pos={733,98},size={158,18}
	TitleBox title0,title="Try Latt.  Segregation",labelBack=(61937,62965,64250)
//	TitleBox title0,fSize=10,fixedSize=1
	TitleBox title0,fSize=9,fixedSize=1
//	Button Map54,pos={1053,656},size={218,18},proc=ButtonProc_MZMscaling_poison
	Button Map54,pos={906,604},size={188,16},proc=ButtonProc_MZMscaling_poison
//	Button Map54,title="Scal.+Poison",fSize=12
	Button Map54,title="Scal.+Poison",fSize=11
//	Button Map55,pos={1212,633},size={59,17},proc=ButtonProc_Batchscalingoure
	Button Map55,pos={1043,583},size={51,15},proc=ButtonProc_Batchscalingoure
//	Button Map55,title="2D",fSize=12
	Button Map55,title="2D",fSize=11
//	Button Theo1,pos={1053,327},size={130,18},proc=ButtonProc_automatrixTC
	Button Theo1,pos={906,301},size={112,16},proc=ButtonProc_automatrixTC
//	Button Theo1,title="Cal.  Matrix H(k)",fSize=12
	Button Theo1,title="Cal.  Matrix H(k)",fSize=11
//	Button Map97,pos={662,242},size={30,18},proc=ButtonProc_FTclp
//	Button Map97,pos={682,241},size={20,19},proc=ButtonProc_FTclp
	Button Map97,pos={584,222},size={20,17},proc=ButtonProc_FTclp,font="Arial Narrow"
//	Button Map97,title="LP",fSize=12,fColor=(65535,60652,39321)
	Button Map97,title="LP",fSize=9,fColor=(65535,60652,39321)
//	Button Map90,pos={694,242},size={30,18},proc=ButtonProc_FTlinecutc
//	Button Map90,pos={704,241},size={20,19},proc=ButtonProc_FTlinecutc
	Button Map90,pos={606,222},size={17,17},proc=ButtonProc_FTlinecutc
//	Button Map90,title="Y",labelBack=(56797,60138,63479),fSize=12
	Button Map90,title="Y",labelBack=(56797,60138,63479),fSize=9
	Button Map90,fColor=(65535,60652,39321)
//	Button Map09,pos={1053,483},size={108,18},proc=ButtonProc_LFuModel
	Button Map09,pos={906,445},size={93,16},proc=ButtonProc_LFuModel
//	Button Map09,title="Profile",fSize=12
	Button Map09,title="Profile",fSize=11
//	Button Map17,pos={1053,436},size={108,18},proc=ButtonProc_intereractionMBS
	Button Map17,pos={906,401},size={93,16},proc=ButtonProc_intereractionMBS
//	Button Map17,title="MBS Split",fSize=12
	Button Map17,title="MBS Split",fSize=11
//	Button Map18,pos={1053,531},size={43,18},proc=ButtonProc_predictLL
	Button Map18,pos={906,489},size={37,16},proc=ButtonProc_predictLL
//	Button Map18,title="LL",fSize=12
	Button Map18,title="LL",fSize=11
//	Button Map25,pos={1174,507},size={47,18},proc=ButtonProc_dscgap
	Button Map25,pos={1010,467},size={41,16},proc=ButtonProc_dscgap
//	Button Map25,title="dSC",fSize=12
	Button Map25,title="dSC",fSize=11
//	Button Map26,pos={1163,436},size={108,18},proc=ButtonProc_tbmodel
	Button Map26,pos={1001,401},size={93,16},proc=ButtonProc_tbmodel
//	Button Map26,title="TB_Cprt",fSize=12
	Button Map26,title="TB_Cprt",fSize=11
//	Button Map27,pos={1053,555},size={218,18},proc=ButtonProc_Svortex
	Button Map27,pos={906,511},size={188,16},proc=ButtonProc_Svortex
//	Button Map27,title="BCSVortex line",fSize=12
	Button Map27,title="BCSVortex line",fSize=11
//	Button Map28,pos={1163,578},size={108,18},proc=ButtonProc_S_Svortex
	Button Map28,pos={1001,532},size={93,16},proc=ButtonProc_S_Svortex
//	Button Map28,title="S/Vortex Ln",fSize=12
	Button Map28,title="S/Vortex Ln",fSize=11
//	Button Map29,pos={1053,578},size={108,18},proc=ButtonProc_S_Svortexindiv
	Button Map29,pos={906,532},size={93,16},proc=ButtonProc_S_Svortexindiv
//	Button Map29,title="Ind. S/Vortex",fSize=12
	Button Map29,title="Ind. S/Vortex",fSize=11
//	Button Map36,pos={1053,507},size={119,18},proc=ButtonProc_calculateband
	Button Map36,pos={906,467},size={102,16},proc=ButtonProc_calculateband
//	Button Map36,title="Band abinitio",fSize=12
	Button Map36,title="Band abinitio",fSize=11
//	Button Map47,pos={1098,531},size={64,18},proc=ButtonProc_LLDOS
	Button Map47,pos={945,489},size={55,16},proc=ButtonProc_LLDOS
//	Button Map47,title="LL DOS",fSize=12
	Button Map47,title="LL DOS",fSize=11
//	Button Map48,pos={1163,483},size={108,18},proc=ButtonProc_CdGMDirac
	Button Map48,pos={1001,445},size={93,16},proc=ButtonProc_CdGMDirac
//	Button Map48,title="CdGM",fSize=12
	Button Map48,title="CdGM",fSize=11
//	Button Map49,pos={1053,459},size={108,18},proc=ButtonProc_tbmodelIBSC
	Button Map49,pos={906,422},size={93,17},proc=ButtonProc_tbmodelIBSC
//	Button Map49,title="TB_FeSC",fSize=12
	Button Map49,title="TB_FeSC",fSize=11
//	Button Map50,pos={1163,459},size={108,18},proc=ButtonProc_fanoline
	Button Map50,pos={1001,422},size={93,17},proc=ButtonProc_fanoline
//	Button Map50,title="Fano",fSize=12
	Button Map50,title="Fano",fSize=11
//	Button Jump1,pos={1053,412},size={218,18},proc=ButtonProc_Demoautormjump2DPro
	Button Jump1,pos={906,379},size={188,16},proc=ButtonProc_Demoautormjump2DPro,font="Arial"
//	Button Jump1,title="Demo: Trace Slanted Jumping Line",fSize=12
	Button Jump1,title="Demo: Trace Slanted Jumping Line",fSize=11
//	Button Map60cpr5,pos={1053,711},size={218,18},proc=ButtonProc_HaldaneCons
	Button Map60cpr5,pos={906,654},size={188,17},proc=ButtonProc_HaldaneCons
//	Button Map60cpr5,title="Haldane Model",fSize=12
	Button Map60cpr5,title="Haldane Model",fSize=11
//	Button Map60cpr3,pos={1053,737},size={108,18},proc=ButtonProc_HaldaneA
	Button Map60cpr3,pos={906,678},size={93,16},proc=ButtonProc_HaldaneA
//	Button Map60cpr3,title="A(k,ω)",fSize=12
	Button Map60cpr3,title="A(k,ω)",fSize=11
//	Button Map60cpr4,pos={1163,737},size={108,18},proc=ButtonProc_HaldaneBC
	Button Map60cpr4,pos={1001,678},size={93,16},proc=ButtonProc_HaldaneBC
//	Button Map60cpr4,title="Ω(k)",fSize=12
	Button Map60cpr4,title="Ω(k)",fSize=11
//	Button Map60cpr1,pos={1053,602},size={108,18},proc=ButtonProc_PRB_98_214503_n
	Button Map60cpr1,pos={906,554},size={93,16},proc=ButtonProc_PRB_98_214503_n
//	Button Map60cpr1,title="FeSC(M k.p)",fSize=11
	Button Map60cpr1,title="FeSC(M k.p)",fSize=10
//	Button Map60cpr2,pos={1163,602},size={108,18},proc=ButtonProc_fourbandkpFeSC
	Button Map60cpr2,pos={1001,554},size={93,16},proc=ButtonProc_fourbandkpFeSC
//	Button Map60cpr2,title="FeSC(Γ k.p)",fSize=11
	Button Map60cpr2,title="FeSC(Γ k.p)",fSize=10
//	Button Map60cpr,pos={1223,507},size={48,18},proc=ButtonProc_nonsinodal
	Button Map60cpr,pos={1052,467},size={42,16},proc=ButtonProc_nonsinodal
//	Button Map60cpr,title="CPR",fSize=12
	Button Map60cpr,title="CPR",fSize=11
//	Button KMExist3,pos={14,518},size={45,28},proc=ButtonProc_autogatemap,fSize=10
	Button KMExist3,pos={12,477},size={39,26},proc=ButtonProc_autogatemap,fSize=10,font="Arial Narrow"
	Button KMExist3,title="Auto\rGateMp"
//	Button KMExist2,pos={152,518},size={45,28},proc=ButtonProc_autoloadgrid,fSize=10
	Button KMExist2,pos={131,477},size={39,26},proc=ButtonProc_autoloadgrid,fSize=10,font="Arial Narrow"
	Button KMExist2,title="Auto\rGridMp"
//	Button Map60cpr6,pos={1176,812},size={95,18},proc=ButtonProc_QWZCons
	Button Map60cpr6,pos={1012,747},size={82,16},proc=ButtonProc_QWZCons
//	Button Map60cpr6,title="Qi-Wu-Zhang",fSize=11
	Button Map60cpr6,title="Qi-Wu-Zhang",fSize=10
//	Button Map60cpr7,pos={1053,812},size={121,18},proc=ButtonProc_QHZ
	Button Map60cpr7,pos={906,747},size={104,16},proc=ButtonProc_QHZ
//	Button Map60cpr7,title="Qi-Hughes-Zhang",fSize=11
	Button Map60cpr7,title="Qi-Hughes-Zhang",fSize=10
//	Button Map60cpr9,pos={1111,842},size={60,18},proc=ButtonProc_QHZLDOSCall
	Button Map60cpr9,pos={956,775},size={52,16},proc=ButtonProc_QHZLDOSCall,font="Arial"
//	Button Map60cpr9,title="*(LDOS)",fSize=12
	Button Map60cpr9,title="*(LDOS)",fSize=11
//	Button Map60cpr8,pos={1053,842},size={56,18},proc=ButtonProc_Solveedgestate_QHZc
	Button Map60cpr8,pos={906,775},size={48,16},proc=ButtonProc_Solveedgestate_QHZc
//	Button Map60cpr8,title="*(Slab)",fSize=12
	Button Map60cpr8,title="*(Slab)",fSize=11
//	Button Map60cpr0,pos={1173,842},size={98,18},proc=ButtonProc_QHZslabcutc
	Button Map60cpr0,pos={1009,775},size={85,16},proc=ButtonProc_QHZslabcutc
//	Button Map60cpr0,title="*(A[k,ω,L])",fSize=12
	Button Map60cpr0,title="*(A[k,ω,L])",fSize=11
//	Button KMExist1,pos={60,518},size={45,28},proc=ButtonProc_AutoNanislinecut,fSize=10
	Button KMExist1,pos={52,477},size={38,26},proc=ButtonProc_AutoNanislinecut,fSize=10,font="Arial Narrow"
	Button KMExist1,title="Auto\rLinecut"
//	Button KMExist4,pos={106,516},size={45,15},proc=ButtonProc_autotopo
	Button KMExist4,pos={91,475},size={39,13},proc=ButtonProc_autotopo
//	Button KMExist4,title="Topo",fSize=10
	Button KMExist4,title="Topo",fSize=9
//	Button KMExist5,pos={106,533},size={45,15},proc=ButtonProc_Z_R_Rhomapc
	Button KMExist5,pos={91,491},size={39,13},proc=ButtonProc_Z_R_Rhomapc
//	Button KMExist5,title="ZR\\$WMTEX$ \rho\\$/WMTEX$",fSize=10
	Button KMExist5,title="ZR\\$WMTEX$ \rho\\$/WMTEX$",fSize=9
//	Button Symx23,pos={737,242},size={46,18},proc=ButtonProc_LF
//	Button Symx23,pos={737,231},size={46,16},proc=ButtonProc_LF
	Button Symx23,pos={634,213},size={40,14},proc=ButtonProc_LF,font="Arial"
//	Button Symx23,title="2D",fSize=12
//	Button Symx23,title="C4  2D",fSize=10
	Button Symx23,title="C4  2D",fSize=9
//	Button Symx22,pos={785,242},size={45,18},proc=ButtonProc_LFtc
//	Button Symx22,pos={785,231},size={45,16},proc=ButtonProc_LFtc
	Button Symx22,pos={675,213},size={39,14},proc=ButtonProc_LFtc
//	Button Symx22,title="3D",fSize=12
//	Button Symx22,title="3D",fSize=10
	Button Symx22,title="3D",fSize=9
//	Button Map71,pos={617,685},size={86,18},proc=ButtonProc_doampfftforphase
	Button Map71,pos={531,631},size={74,16},proc=ButtonProc_doampfftforphase
//	Button Map71,title="PreFFT",fSize=12
	Button Map71,title="PreFFT",fSize=11
//	Button Map72,pos={705,685},size={64,18},proc=ButtonProc_pickupPA
	Button Map72,pos={607,631},size={55,16},proc=ButtonProc_pickupPA
//	Button Map72,title="getA",fSize=12
	Button Map72,title="getA",fSize=11
//	Button Map73,pos={771,685},size={64,18},proc=ButtonProc_pickupPB
	Button Map73,pos={663,631},size={56,16},proc=ButtonProc_pickupPB
//	Button Map73,title="getB",fSize=12
	Button Map73,title="getB",fSize=11
//	Button Map74,pos={617,714},size={144,18},proc=ButtonProc_PhaseMap
	Button Map74,pos={531,657},size={124,16},proc=ButtonProc_PhaseMap
//	Button Map74,title="Phase DIF of 2",fSize=12
	Button Map74,title="Phase DIF of 2",fSize=11
//	Button Map83,pos={763,714},size={72,18},proc=ButtonProc_PhaseMapcorrectbd
	Button Map83,pos={657,657},size={62,16},proc=ButtonProc_PhaseMapcorrectbd
//	Button Map83,title="FixBnd",fSize=12
	Button Map83,title="FixBnd",fSize=11
//	Button Map60cpr10,pos={617,796},size={130,18},proc=ButtonProc_SIMUtopodefectc
	Button Map60cpr10,pos={531,733},size={112,16},proc=ButtonProc_SIMUtopodefectc
//	Button Map60cpr10,title="Topo. Defect",fSize=12
	Button Map60cpr10,title="Topo. Defect",fSize=11
//	Button Map60cpr11,pos={617,821},size={108,18},proc=ButtonProc_FeSC_normal
	Button Map60cpr11,pos={531,756},size={93,16},proc=ButtonProc_FeSC_normal
//	Button Map60cpr11,title="FeSC FS",fSize=12
	Button Map60cpr11,title="FeSC FS",fSize=11
//	Button Map60,pos={617,638},size={218,18},proc=ButtonProc_findpolarizationc,fColor=(48316,60652,59110)
	Button Map60,pos={531,587},size={188,16},proc=ButtonProc_findpolarizationc,fColor=(48316,60652,59110)
//	Button Map60,title="Calculate Polarization",fSize=12
	Button Map60,title="Calculate Polarization",fSize=11
//	Button Symx24,pos={737,328},size={93,18},proc=ButtonProc_t2dlockinandFilter,fColor=(65535,59881,43690)
//	Button Symx24,pos={737,321},size={93,16},proc=ButtonProc_t2dlockinandFilter,fColor=(65535,59881,43690)
	Button Symx24,pos={634,295},size={80,15},proc=ButtonProc_t2dlockinandFilter,fColor=(65535,59881,43690)
//	Button Symx24,title="Lckin/Ftd",fSize=12
//	Button Symx24,title="C4  Lckin/Ftd",fSize=10
	Button Symx24,title="C4  Lckin/Ftd",fSize=9
//	Button Symx12,pos={737,353},size={46,18},proc=ButtonProc_t2dlockin
//	Button Symx12,pos={737,357},size={22,16},proc=ButtonProc_t2dlockin
	Button Symx12,pos={633,329},size={21,14},proc=ButtonProc_t2dlockin,font="Arial Narrow"
//	Button Symx12,title="Old",fSize=12
	Button Symx12,title="Old",fSize=9
//	Button Symx25,pos={785,353},size={45,18},proc=ButtonProc_Correct2DlockinampcoutInd
//	Button Symx25,pos={761,357},size={21,16},proc=ButtonProc_Correct2DlockinampcoutInd
	Button Symx25,pos={656,329},size={17,14},proc=ButtonProc_Correct2DlockinampcoutInd,font="Arial Narrow"
//	Button Symx25,title="Cr",fSize=12
	Button Symx25,title="Cr",fSize=9
//	Button Map60cpr12,pos={852,129},size={136,18},proc=ButtonProc_SumCompOrder
	Button Map60cpr12,pos={733,119},size={117,16},proc=ButtonProc_SumCompOrder
//	Button Map60cpr12,title="Multi.Order",fSize=12
	Button Map60cpr12,title="Multi.Order",fSize=11
//	Button Map60cpr09,pos={617,771},size={144,18},proc=ButtonProc_SimuPDW1Dc
	Button Map60cpr09,pos={531,710},size={124,16},proc=ButtonProc_SimuPDW1Dc
//	Button Map60cpr09,title="PDW Linecut",fSize=12
	Button Map60cpr09,title="PDW Linecut",fSize=11
//	Button Map60cpr13,pos={763,771},size={72,18},proc=ButtonProc_simupdwwithw
	Button Map60cpr13,pos={657,710},size={62,16},proc=ButtonProc_simupdwwithw
//	Button Map60cpr13,title="OLD",fSize=12
	Button Map60cpr13,title="OLD",fSize=11
//	Button Symx5,pos={852,472},size={60,18},proc=ButtonProc_legend_dIdV_vs_V
	Button Symx5,pos={733,434},size={52,17},proc=ButtonProc_legend_dIdV_vs_V
//	Button Symx5,title="dI/dV",fSize=12
	Button Symx5,title="dI/dV",fSize=11
//	Button Symx6,pos={914,472},size={60,18},proc=ButtonProc_legend_distance_vs_V
	Button Symx6,pos={786,434},size={52,17},proc=ButtonProc_legend_distance_vs_V
//	Button Symx6,title="d/V",fSize=12
	Button Symx6,title="d/V",fSize=11
//	Button Map06,pos={976,472},size={60,18},proc=ButtonProc_sizedos
	Button Map06,pos={840,434},size={51,17},proc=ButtonProc_sizedos
//	Button Map06,title="2e²/h",fSize=12
	Button Map06,title="2e²/h",fSize=11
//	Button Map39,pos={852,503},size={184,18},proc=ButtonProc_sizecurve
	Button Map39,pos={733,463},size={158,16},proc=ButtonProc_sizecurve
//	Button Map39,title="Format",fSize=12
	Button Map39,title="Format",fSize=11
//	Button Map91,pos={945,524},size={91,18},proc=ButtonProc_sizecurvenone
	Button Map91,pos={813,482},size={78,16},proc=ButtonProc_sizecurvenone
//	Button Map91,title="None",fSize=12
	Button Map91,title="None",fSize=11
//	Button Map92,pos={852,524},size={91,18},proc=ButtonProc_sizecurvelableon
	Button Map92,pos={733,482},size={78,16},proc=ButtonProc_sizecurvelableon
//	Button Map92,title="Label on",fSize=12
	Button Map92,title="Label on",fSize=11
//	Button Map93,pos={852,571},size={60,18},proc=ButtonProc_sizecurveplan
	Button Map93,pos={733,526},size={52,16},proc=ButtonProc_sizecurveplan
//	Button Map93,title="Plan",fSize=12
	Button Map93,title="Plan",fSize=11
//	Button Map94,pos={914,571},size={60,18},proc=ButtonProc_sizecurveauto
	Button Map94,pos={786,526},size={52,16},proc=ButtonProc_sizecurveauto
//	Button Map94,title="Auto",fSize=12
	Button Map94,title="Auto",fSize=11
//	Button Map95,pos={976,571},size={60,18},proc=ButtonProc_sizecurverect
	Button Map95,pos={840,526},size={51,16},proc=ButtonProc_sizecurverect
//	Button Map95,title="Rect",fSize=12
	Button Map95,title="Rect",fSize=11
//	Button Map00,pos={852,550},size={91,18},proc=ButtonProc_sizemapauto
	Button Map00,pos={733,506},size={78,16},proc=ButtonProc_sizemapauto
//	Button Map00,title="Topo",fSize=12
	Button Map00,title="Topo",fSize=11
//	Button DeletePoints,pos={416,107},size={184,17},proc=ButtonProc_deletepoint
	Button DeletePoints,pos={358,98},size={158,16},proc=ButtonProc_deletepoint
//	Button DeletePoints,title="DeletePoints",fSize=12
	Button DeletePoints,title="DeletePoints",fSize=11
//	Button Symx,pos={416,270},size={60,17},proc=ButtonProc_symbands
	Button Symx,pos={358,249},size={52,15},proc=ButtonProc_symbands
//	Button Symx,title="Symx",fSize=12
	Button Symx,title="Symx",fSize=11
//	Button Symx7,pos={416,148},size={90,17},proc=ButtonProc_Rflwaves
	Button Symx7,pos={358,136},size={77,15},proc=ButtonProc_Rflwaves
//	Button Symx7,title="Reflection",fSize=12
	Button Symx7,title="Reflection",fSize=11
//	Button DeletePoints1,pos={416,127},size={44,17},proc=ButtonProc_cutksmall
	Button DeletePoints1,pos={358,117},size={38,15},proc=ButtonProc_cutksmall
//	Button DeletePoints1,title="k-",fSize=12
	Button DeletePoints1,title="k-",fSize=11
//	Button DeletePoints2,pos={462,127},size={45,17},proc=ButtonProc_cutklarge
	Button DeletePoints2,pos={398,117},size={38,15},proc=ButtonProc_cutklarge
//	Button DeletePoints2,title="k+",fSize=12
	Button DeletePoints2,title="k+",fSize=11
//	Button DeletePoints3,pos={509,127},size={45,17},proc=ButtonProc_cutEsmall
	Button DeletePoints3,pos={438,117},size={39,15},proc=ButtonProc_cutEsmall
//	Button DeletePoints3,title="E-",fSize=12
	Button DeletePoints3,title="E-",fSize=11
//	Button DeletePoints4,pos={556,127},size={44,17},proc=ButtonProc_cutElarge
	Button DeletePoints4,pos={478,117},size={38,15},proc=ButtonProc_cutElarge
//	Button DeletePoints4,title="E+",fSize=12
	Button DeletePoints4,title="E+",fSize=11
//	Button PAD_1D,pos={497,168},size={39,17},proc=ButtonProc_extending1D
	Button PAD_1D,pos={428,155},size={33,15},proc=ButtonProc_extending1D
//	Button PAD_1D,title="1D",fSize=12
	Button PAD_1D,title="1D",fSize=11
//	Button Map56,pos={508,148},size={54,17},proc=ButtonProc_slopedata
	Button Map56,pos={437,136},size={47,15},proc=ButtonProc_slopedata
//	Button Map56,title="Slope",fSize=12
	Button Map56,title="Slope",fSize=11
//	Button Map58,pos={478,270},size={60,17},proc=ButtonProc_tdtodc
	Button Map58,pos={411,249},size={52,15},proc=ButtonProc_tdtodc
//	Button Map58,title="2to1",fSize=12
	Button Map58,title="2to1",fSize=11
//	Button Map40,pos={416,209},size={108,17},proc=ButtonProc_twoDinterpolatel
	Button Map40,pos={358,192},size={93,16},proc=ButtonProc_twoDinterpolatel
//	Button Map40,title="Interp NxN",fSize=12
	Button Map40,title="Interp NxN",fSize=11
//	Button Map41,pos={416,188},size={120,17},proc=ButtonProc_Complextoreal
	Button Map41,pos={358,173},size={103,15},proc=ButtonProc_Complextoreal
//	Button Map41,title="Cmplx2Rl",fSize=12
	Button Map41,title="Cmplx2Rl",fSize=11
//	Button Map53,pos={564,209},size={36,17},proc=ButtonProc_twoDinterpy
	Button Map53,pos={485,192},size={31,16},proc=ButtonProc_twoDinterpy
//	Button Map53,title="Y",fSize=12
	Button Map53,title="Y",fSize=11
//	Button Map6,pos={416,249},size={73,17},proc=ButtonProc_SmoothMat_k23
	Button Map6,pos={358,229},size={63,15},proc=ButtonProc_SmoothMat_k23
//	Button Map6,title="Smooth",fSize=12
	Button Map6,title="Smooth",fSize=11
//	Button Map64,pos={416,229},size={90,17},proc=ButtonProc_rescalemapasa1dcurve
	Button Map64,pos={358,211},size={77,15},proc=ButtonProc_rescalemapasa1dcurve
//	Button Map64,title="UnevenY",fSize=12
	Button Map64,title="UnevenY",fSize=11
//	Button Map65,pos={564,148},size={36,17},proc=ButtonProc_slopedataall
	Button Map65,pos={485,136},size={31,15},proc=ButtonProc_slopedataall
//	Button Map65,title="all",fSize=12
	Button Map65,title="all",fSize=11
//	Button Map68,pos={526,209},size={36,17},proc=ButtonProc_twoDlinterp2Dall
	Button Map68,pos={453,192},size={31,16},proc=ButtonProc_twoDlinterp2Dall
//	Button Map68,title="all",fSize=12
	Button Map68,title="all",fSize=11
//	Button Map05,pos={540,270},size={60,17},proc=ButtonProc_rescale
	Button Map05,pos={465,249},size={51,15},proc=ButtonProc_rescale
//	Button Map05,title="Resl.",fSize=12
	Button Map05,title="Resl.",fSize=11
//	Button Rotate2,pos={508,229},size={54,17},proc=ButtonProc_Newrotateproc
	Button Rotate2,pos={437,211},size={47,15},proc=ButtonProc_Newrotateproc
//	Button Rotate2,title="Rot",fSize=12
	Button Rotate2,title="Rot",fSize=11
//	Button Pad2D,pos={416,168},size={79,17},proc=ButtonProc_padmc
	Button Pad2D,pos={358,155},size={68,15},proc=ButtonProc_padmc
//	Button Pad2D,title="Pad 2D",fSize=12
	Button Pad2D,title="Pad 2D",fSize=11
//	Button Map86,pos={541,188},size={58,16},proc=ButtonProc_rotatedsheard,fColor=(65535,60909,46774)
	Button Map86,pos={466,173},size={49,14},proc=ButtonProc_rotatedsheard,fColor=(65535,60909,46774)
//	Button Map86,title="Demo",fSize=12
	Button Map86,title="Demo",fSize=11
//	Button Map87,pos={541,169},size={58,16},proc=ButtonProc_rotatedshearc,fColor=(65535,60909,46774)
	Button Map87,pos={466,156},size={49,14},proc=ButtonProc_rotatedshearc,fColor=(65535,60909,46774)
//	Button Map87,title="Shear",fSize=12
	Button Map87,title="Shear",fSize=11
//	Button Rotate3,pos={564,229},size={36,17},proc=ButtonProc_Controtate
	Button Rotate3,pos={485,211},size={31,15},proc=ButtonProc_Controtate
//	Button Rotate3,title="adj",fSize=12
	Button Rotate3,title="adj",fSize=11
//	Button Symx05,pos={416,372},size={91,17},proc=ButtonProc_sEDC
	Button Symx05,pos={358,342},size={78,16},proc=ButtonProc_sEDC
//	Button Symx05,title="EDC",fSize=12
	Button Symx05,title="EDC",fSize=11
//	Button Symx09,pos={509,372},size={91,17},proc=ButtonProc_sMDC
	Button Symx09,pos={438,342},size={78,16},proc=ButtonProc_sMDC
//	Button Symx09,title="MDC",fSize=12
	Button Symx09,title="MDC",fSize=11
//	Button Symx13,pos={416,311},size={60,17},proc=ButtonProc_sumonedc
	Button Symx13,pos={358,286},size={52,15},proc=ButtonProc_sumonedc
//	Button Symx13,title="It3/1",fSize=12
	Button Symx13,title="It3/1",fSize=11
//	Button Symx14,pos={491,249},size={109,17},proc=ButtonProc_Normalinecut
	Button Symx14,pos={422,229},size={94,15},proc=ButtonProc_Normalinecut
//	Button Symx14,title="Norm Matrix",fSize=12
	Button Symx14,title="Norm Matrix",fSize=11
//	Button Symx21,pos={416,290},size={184,17},proc=ButtonProc_Fmarqueegetsub
	Button Symx21,pos={358,267},size={158,15},proc=ButtonProc_Fmarqueegetsub
//	Button Symx21,title="Partial by Marquee",fSize=12
	Button Symx21,title="Partial by Marquee",fSize=11
//	Button Symx27,pos={540,311},size={60,17},proc=ButtonProc_sum2dlinecutc
	Button Symx27,pos={465,286},size={51,15},proc=ButtonProc_sum2dlinecutc
//	Button Symx27,title="It2/1",fSize=12
	Button Symx27,title="It2/1",fSize=11
//	Button Symx29,pos={478,311},size={60,17},proc=ButtonProc_SumlayerFFT3Dc2
	Button Symx29,pos={411,286},size={52,15},proc=ButtonProc_SumlayerFFT3Dc2
//	Button Symx29,title="It3/2",fSize=12
	Button Symx29,title="It3/2",fSize=11
//	Button Symx19,pos={622,406},size={50,18},proc=ButtonProc_LS
	Button Symx19,pos={535,374},size={43,16},proc=ButtonProc_LS
//	Button Symx19,title="Self",fSize=12
	Button Symx19,title="Self",fSize=11
//	Button Symx20,pos={674,406},size={50,18},proc=ButtonProc_LS2
	Button Symx20,pos={580,374},size={43,16},proc=ButtonProc_LS2
//	Button Symx20,title="Other",fSize=12
	Button Symx20,title="Other",fSize=11
//	Button Symx28,pos={737,406},size={93,18},proc=ButtonProc_DBD_PRQPI,fColor=(65535,56540,48573)
	Button Symx28,pos={634,374},size={80,16},proc=ButtonProc_DBD_PRQPI,fColor=(65535,56540,48573)
//	Button Symx28,title="Do it",fSize=12
	Button Symx28,title="Do it",fSize=11
//	Button Symx30,pos={770,442},size={59,18},proc=ButtonProc_makelatticec
	Button Symx30,pos={663,407},size={50,16},proc=ButtonProc_makelatticec
//	Button Symx30,title="Go",fSize=12
	Button Symx30,title="Go",fSize=11
//	Button Map60cpr14,pos={1053,247},size={218,18},proc=ButtonProc_FFTTwistanglemap
	Button Map60cpr14,pos={906,227},size={188,16},proc=ButtonProc_FFTTwistanglemap
//	Button Map60cpr14,title="TBG Twist angle Map",fSize=12
	Button Map60cpr14,title="TBG Twist angle Map",fSize=11
//	Button Symx31,pos={684,328},size={40,18},proc=ButtonProc_cal_strainbyshearc
//	Button Symx31,pos={621,339},size={51,16},proc=ButtonProc_cal_strainbyshearc
	Button Symx31,pos={534,312},size={44,14},proc=ButtonProc_cal_strainbyshearc,font="Arial Narrow"
//	Button Symx31,title="ε",fSize=12
	Button Symx31,title="Strain 4",fSize=10
//	Button Map52,pos={852,621},size={91,18},proc=ButtonProc_Consmoo
	Button Map52,pos={733,572},size={78,16},proc=ButtonProc_Consmoo
//	Button Map52,title="Smooth",fSize=12
	Button Map52,title="Smooth",fSize=11
//	Button Map99,pos={945,621},size={91,18},proc=ButtonProc_Zcoloro
	Button Map99,pos={813,572},size={78,16},proc=ButtonProc_Zcoloro
//	Button Map99,title="Z_color",fSize=12
	Button Map99,title="Z_color",fSize=11
//	Button Map96,pos={945,643},size={91,18},proc=ButtonProc_Conslinethick
	Button Map96,pos={813,592},size={78,16},proc=ButtonProc_Conslinethick
//	Button Map96,title="LThick",fSize=12
	Button Map96,title="LThick",fSize=11
//	Button Map67,pos={852,643},size={91,18},proc=ButtonProc_Consoffset
	Button Map67,pos={733,592},size={78,16},proc=ButtonProc_Consoffset
//	Button Map67,title="OffsetXY",fSize=12
	Button Map67,title="OffsetXY",fSize=11
//	Button Map98,pos={852,665},size={184,18},proc=ButtonProc_Consactiveall
	Button Map98,pos={733,612},size={158,16},proc=ButtonProc_Consactiveall
//	Button Map98,title="active all",fSize=12
	Button Map98,title="active all",fSize=11
//	Button Map60cpr15,pos={852,688},size={184,18},proc=ButtonProc_makevectorfield
	Button Map60cpr15,pos={733,633},size={158,16},proc=ButtonProc_makevectorfield
//	Button Map60cpr15,title="Vector Field Plot",fSize=12
	Button Map60cpr15,title="Vector Field Plot",fSize=11
//	Button Symx32,pos={416,351},size={184,17},proc=ButtonProc_shrinkmatrixbysteps
	Button Symx32,pos={358,323},size={158,15},proc=ButtonProc_shrinkmatrixbysteps
//	Button Symx32,title="CoarseM",fSize=12
	Button Symx32,title="CoarseM",fSize=11
//	Button b98,pos={449,757},size={87,18},proc=ButtonProc_cyclecolorwavec
	Button b98,pos={386,699},size={75,16},proc=ButtonProc_cyclecolorwavec
//	Button b98,title="Cycle Color",fSize=9
	Button b98,title="Cycle Color",fSize=10
//	Button Map60cpr16,pos={749,796},size={86,18},proc=ButtonProc_vortexantivortexsimuc
	Button Map60cpr16,pos={645,733},size={74,16},proc=ButtonProc_vortexantivortexsimuc
//	Button Map60cpr16,title="vortex pair",fSize=12
	Button Map60cpr16,title="vortex pair",fSize=11
//	Button Theo2,pos={1053,352},size={218,29},proc=ButtonProc_QPISIMUNew
	Button Theo2,pos={906,324},size={188,27},proc=ButtonProc_QPISIMUNew
//	Button Theo2,title="FeSC-A(ω,k)+LDOS+QPI\rTwo bands TB",fSize=11,fStyle=0
	Button Theo2,title="FeSC-A(ω,k)+LDOS+QPI\rTwo bands TB",fSize=10,fStyle=0
	Button Theo2,fColor=(65535,50886,51143),valueColor=(5654,11822,17219)
//	Button buttoncg,pos={27,758},size={70,18},proc=ButtonProc_Capturename_child
	Button buttoncg,pos={23,698},size={60,16},proc=ButtonProc_Capturename_child
//	Button buttoncg,title="Cap#G*",fSize=12
	Button buttoncg,title="Cap#G*",fSize=11
//	Button Theo3,pos={1185,327},size={86,18},proc=ButtonProc_d3dsimu
	Button Theo3,pos={1020,301},size={74,16},proc=ButtonProc_d3dsimu
	Button Theo3,title="\\$WMTEX$Plot_{A(k,ω)} \\$/WMTEX$"
//	Button Theo3,labelBack=(56797,60138,63479),fSize=12,fColor=(59881,53970,65535)
	Button Theo3,labelBack=(56797,60138,63479),fSize=11,fColor=(59881,53970,65535)
	Button Theo3,valueColor=(5654,11822,17219)
//	Button Map60cpr17,pos={1164,531},size={107,18},proc=ButtonProc_FFTstripesimulationc
	Button Map60cpr17,pos={1002,489},size={92,16},proc=ButtonProc_FFTstripesimulationc
//	Button Map60cpr17,title="Stripe@FFT",fSize=11
	Button Map60cpr17,title="Stripe@FFT",fSize=10
//	Button Map60cpr18,pos={1053,273},size={218,18},proc=ButtonProc_calculateMoireLc
	Button Map60cpr18,pos={906,251},size={188,16},proc=ButtonProc_calculateMoireLc
//	Button Map60cpr18,title="Moiré λ",fSize=12
	Button Map60cpr18,title="Moiré λ",fSize=11
//	Button Map60cpr19,pos={727,821},size={108,18},proc=ButtonProc_simuCDWc
	Button Map60cpr19,pos={626,756},size={93,16},proc=ButtonProc_simuCDWc
//	Button Map60cpr19,title="\\$WMTEX$ {\rm NbSe}_{2} \\$/WMTEX$",fSize=12
	Button Map60cpr19,title="\\$WMTEX$ {\rm NbSe}_{2} \\$/WMTEX$",fSize=11
//	Button Map60cpr20,pos={1053,388},size={218,18},proc=ButtonProc_oneUCFeSegapsimu
	Button Map60cpr20,pos={906,357},size={188,16},proc=ButtonProc_oneUCFeSegapsimu
//	Button Map60cpr20,title="∆(1UC-FeSe)",fSize=12
	Button Map60cpr20,title="∆(1UC-FeSe)",fSize=11
//	Button Symx33,pos={945,550},size={91,18},proc=ButtonProc_Drawarrowy
	Button Symx33,pos={813,506},size={78,16},proc=ButtonProc_Drawarrowy
//	Button Symx33,title="axis",fSize=12
	Button Symx33,title="axis",fSize=11
//	Button Symx34,pos={734,276},size={96,18},proc=ButtonProc_Strainanalysisc
//	Button Symx34,pos={707,276},size={60,18},proc=ButtonProc_Strainanalysisc
	Button Symx34,pos={608,254},size={52,16},proc=ButtonProc_Strainanalysisc,font="Arial"
//	Button Symx34,title="Cal. Tensor",fSize=12
//	Button Symx34,title="Tensor 4",fSize=10
	Button Symx34,title="Tensor 4",fSize=9
//	Button Symx35,pos={784,146},size={49,17},proc=ButtonProc_peakIndi
	Button Symx35,pos={675,134},size={42,16},proc=ButtonProc_peakIndi
//	Button Symx35,title="Q",fSize=12
	Button Symx35,title="Q",fSize=11
//	Button SMap3,pos={1053,110},size={108,18},proc=ButtonProc_convolvetempc
	Button SMap3,pos={906,101},size={93,16},proc=ButtonProc_convolvetempc
//	Button SMap3,title="Temp convolve",fSize=11
	Button SMap3,title="Temp convolve",fSize=10
//	Button Map60cpr21,pos={617,847},size={218,18},proc=ButtonProc_choiceparameterc
	Button Map60cpr21,pos={531,780},size={188,16},proc=ButtonProc_choiceparameterc
//	Button Map60cpr21,title="2D PDM with 2 Gaps",fSize=12,fStyle=0
	Button Map60cpr21,title="2D PDM with 2 Gaps",fSize=11,fStyle=0
	Button Map60cpr21,fColor=(57311,51657,63479),valueColor=(5654,11822,17219)
//	Button SMap4,pos={1163,110},size={108,18},proc=ButtonProc_convallc
	Button SMap4,pos={1001,101},size={93,16},proc=ButtonProc_convallc
//	Button SMap4,title="T-conv batch",fSize=12
	Button SMap4,title="T-conv batch",fSize=11
//	Button sym_c4,pos={623,523},size={45,18},proc=ButtonProc_C4_symc
//	Button sym_c4,pos={622,512},size={50,19},proc=ButtonProc_C4_symc
	Button sym_c4,pos={535,471},size={43,17},proc=ButtonProc_C4_symc
//	Button sym_c4,title="C4",fSize=12,fStyle=0,fColor=(38293,44975,65535)
//	Button sym_c4,title="C4",fSize=10,fStyle=0,fColor=(38293,44975,65535)
	Button sym_c4,title="C4",fSize=9,fStyle=0,fColor=(38293,44975,65535)
//	Button sym_c5,pos={623,496},size={205,18},proc=ButtonProc_calculateRCc
//	Button sym_c5,pos={622,492},size={208,17},proc=ButtonProc_calculateRCc
	Button sym_c5,pos={535,453},size={179,15},proc=ButtonProc_calculateRCc
//	Button sym_c5,title="\\$WMTEX$ R\nu_{\rm i}= \nu_{\rm j} \\$/WMTEX$",fSize=12
//	Button sym_c5,title="\\$WMTEX$ R\nu_{\rm i}= \nu_{\rm j} \\$/WMTEX$",fSize=11
	Button sym_c5,title="\\$WMTEX$ R\nu_{\rm i}= \nu_{\rm j} \\$/WMTEX$",fSize=10
	Button sym_c5,fStyle=0
//	Button sym_c6,pos={670,523},size={68,18},proc=ButtonProc_Mdiag_symc
//	Button sym_c6,pos={622,533},size={50,19},proc=ButtonProc_Mdiag_symc
	Button sym_c6,pos={535,491},size={43,17},proc=ButtonProc_Mdiag_symc
//	Button sym_c6,title="M_dia",fSize=12,fStyle=0,fColor=(49601,61166,39064)
//	Button sym_c6,title="M_dia",fSize=10,fStyle=0,fColor=(49601,61166,39064)
	Button sym_c6,title="M_dia",fSize=9,fStyle=0,fColor=(49601,61166,39064)
//	Button sym_c7,pos={740,523},size={88,18},proc=ButtonProc_Moffdiag_symc
//	Button sym_c7,pos={674,533},size={50,19},proc=ButtonProc_Moffdiag_symc
	Button sym_c7,pos={580,491},size={43,17},proc=ButtonProc_Moffdiag_symc,font="Arial Narrow"
//	Button sym_c7,title="M_offdia",fSize=12,fStyle=0
	Button sym_c7,title="M_offdia",fSize=10,fStyle=0
//	Button sym_c8,pos={740,550},size={88,18},proc=ButtonProc_My_symc
//	Button sym_c8,pos={674,554},size={50,19},proc=ButtonProc_My_symc
	Button sym_c8,pos={580,510},size={43,17},proc=ButtonProc_My_symc
//	Button sym_c8,title="My",fSize=12,fStyle=0
//	Button sym_c8,title="My",fSize=10,fStyle=0
	Button sym_c8,title="My",fSize=9,fStyle=0
//	Button sym_c9,pos={670,550},size={68,18},proc=ButtonProc_Mx_symc
//	Button sym_c9,pos={622,554},size={50,19},proc=ButtonProc_Mx_symc
	Button sym_c9,pos={535,510},size={43,17},proc=ButtonProc_Mx_symc
//	Button sym_c9,title="Mx",fSize=12,fStyle=0,fColor=(49601,61166,39064)
//	Button sym_c9,title="Mx",fSize=10,fStyle=0,fColor=(49601,61166,39064)
	Button sym_c9,title="Mx",fSize=9,fStyle=0,fColor=(49601,61166,39064)
//	Button sym_c0,pos={623,550},size={45,18},proc=ButtonProc_D4_symc
//	Button sym_c0,pos={674,512},size={50,19},proc=ButtonProc_D4_symc
	Button sym_c0,pos={580,471},size={43,17},proc=ButtonProc_D4_symc
//	Button sym_c0,title="D4",fSize=12,fStyle=0,fColor=(65535,52428,36751)
//	Button sym_c0,title="D4",fSize=10,fStyle=0,fColor=(65535,52428,36751)
	Button sym_c0,title="D4",fSize=9,fStyle=0,fColor=(65535,52428,36751)
//	Button sym_c1,pos={623,576},size={205,18},proc=ButtonProc_symmetrizeQPIdallc
//	Button sym_c1,pos={622,575},size={102,19},proc=ButtonProc_symmetrizeQPIdallc
	Button sym_c1,pos={535,529},size={88,17},proc=ButtonProc_symmetrizeQPIdallc
//	Button sym_c1,title="Sym.  All",fSize=12,fStyle=0,fColor=(58339,60395,62708)
//	Button sym_c1,title="Sym. All  4",fSize=10,fStyle=0,fColor=(58339,60395,62708)
	Button sym_c1,title="Sym. All  4",fSize=9,fStyle=0,fColor=(58339,60395,62708)
//	Button buttonpntreader,pos={14,288},size={184,16},proc=ButtonProc_showpntreader
	Button buttonpntreader,pos={12,265},size={158,14},proc=ButtonProc_showpntreader
//	Button buttonpntreader,title="Point reader",fSize=12,fStyle=0
	Button buttonpntreader,title="Point reader",fSize=11,fStyle=0
//	Button Getp,pos={14,306},size={91,26},proc=ButtonProc_GPc
	Button Getp,pos={12,282},size={78,24},proc=ButtonProc_GPc
//	Button Getp,title="Get Peak\r2D Gaussian ",fSize=11
	Button Getp,title="Get Peak\r2D Gaussian ",fSize=10
//	Button Getp1,pos={107,306},size={91,26},proc=ButtonProc_getpeakfromwfc
	Button Getp1,pos={92,282},size={78,24},proc=ButtonProc_getpeakfromwfc
//	Button Getp1,title="Get Peak\r1D multi",fSize=11
	Button Getp1,title="Get Peak\r1D multi",fSize=10
//	Button Getp2,pos={14,334},size={184,16},proc=ButtonProc_Conshist
	Button Getp2,pos={12,307},size={158,15},proc=ButtonProc_Conshist
//	Button Getp2,title="Auto Histogram",fSize=12
	Button Getp2,title="Auto Histogram",fSize=11
//	Button Symx26,pos={14,352},size={60,16},proc=ButtonProc_Showfigind
	Button Symx26,pos={12,324},size={52,14},proc=ButtonProc_Showfigind
//	Button Symx26,title="d(*)",fSize=12
	Button Symx26,title="d(*)",fSize=11
//	Button Symx16,pos={76,352},size={60,16},proc=ButtonProc_RDF
	Button Symx16,pos={65,324},size={52,14},proc=ButtonProc_RDF
//	Button Symx16,title="RDF",fSize=12
	Button Symx16,title="RDF",fSize=11
//	Button Symx8,pos={138,352},size={60,16},proc=ButtonProc_length
	Button Symx8,pos={119,324},size={51,14},proc=ButtonProc_length
//	Button Symx8,title="Length",fSize=12
	Button Symx8,title="Length",fSize=11
//	Button Getp3,pos={14,370},size={184,16},proc=ButtonProc_Csrtracor1
	Button Getp3,pos={12,341},size={158,14},proc=ButtonProc_Csrtracor1
//	Button Getp3,title="Csr Tracer",fSize=12
	Button Getp3,title="Csr Tracer",fSize=11
//	Button SMap5,pos={1053,137},size={108,18},proc=ButtonProc_TBGsimu
	Button SMap5,pos={906,126},size={93,16},proc=ButtonProc_TBGsimu
//	Button SMap5,title="TBG",fSize=12
	Button SMap5,title="TBG",fSize=11
//	Button SMap6,pos={1163,137},size={108,18},proc=ButtonProc_TTGsimu
	Button SMap6,pos={1001,126},size={93,16},proc=ButtonProc_TTGsimu
//	Button SMap6,title="TTG",fSize=12
	Button SMap6,title="TTG",fSize=11
//	Button SMap7,pos={1053,164},size={108,18},proc=ButtonProc_Honeycomb
	Button SMap7,pos={906,151},size={93,16},proc=ButtonProc_Honeycomb
//	Button SMap7,title="A(honeycomb)",fSize=11
	Button SMap7,title="A(honeycomb)",fSize=10
//	Button SMap8,pos={1163,164},size={108,18},proc=ButtonProc_GenerateMoireSquareFastc
	Button SMap8,pos={1001,151},size={93,16},proc=ButtonProc_GenerateMoireSquareFastc
//	Button SMap8,title="Moiré STM",fSize=12
	Button SMap8,title="Moiré STM",fSize=11
//	Button Map66,pos={852,152},size={184,18},proc=ButtonProc_appendVline
	Button Map66,pos={733,140},size={158,16},proc=ButtonProc_appendVline
//	Button Map66,title="Draw lines",fSize=12
	Button Map66,title="Draw lines",fSize=11
//	Button Map08,pos={852,174},size={72,18},proc=ButtonProc_Fitimagehoneycombc
	Button Map08,pos={733,160},size={62,16},proc=ButtonProc_Fitimagehoneycombc
//	Button Map08,title="Gr-lat",fSize=12
	Button Map08,title="Gr-lat",fSize=11
//	Button Map34,pos={926,174},size={54,18},proc=ButtonProc_Fitimagetriangularc
	Button Map34,pos={797,160},size={46,16},proc=ButtonProc_Fitimagetriangularc
//	Button Map34,title="Tri",fSize=12
	Button Map34,title="Tri",fSize=11
//	Button Map35,pos={982,174},size={54,18},proc=ButtonProc_Fitimagesquarec
	Button Map35,pos={845,160},size={46,16},proc=ButtonProc_Fitimagesquarec
//	Button Map35,title="Sq",fSize=12
	Button Map35,title="Sq",fSize=11
//	Button Symx36,pos={416,331},size={184,17},proc=ButtonProc_Gridtolinecutc
	Button Symx36,pos={358,305},size={158,15},proc=ButtonProc_Gridtolinecutc
//	Button Symx36,title="It3 to linecut",fSize=12
	Button Symx36,title="It3 to linecut",fSize=11
//	Button Map38,pos={852,338},size={184,18},proc=ButtonProc_diffeall
	Button Map38,pos={733,311},size={158,16},proc=ButtonProc_diffeall
//	Button Map38,title="Differentiate I/V",fSize=12
	Button Map38,title="Differentiate I/V",fSize=11
//	Button Map42,pos={852,359},size={184,18},proc=ButtonProc_scalewave
	Button Map42,pos={733,330},size={158,17},proc=ButtonProc_scalewave
//	Button Map42,title="Apply divider (single)",fSize=12
	Button Map42,title="Apply divider (single)",fSize=11
//	Button Map43,pos={852,380},size={184,18},proc=ButtonProc_rescalegroupc
	Button Map43,pos={733,350},size={158,16},proc=ButtonProc_rescalegroupc
//	Button Map43,title="Linecut with divider",fSize=12,fColor=(46517,60652,60395)
	Button Map43,title="Linecut with divider",fSize=11,fColor=(46517,60652,60395)
//	Button Map44,pos={852,423},size={184,18},proc=ButtonProc_unevenlinep
	Button Map44,pos={733,389},size={158,16},proc=ButtonProc_unevenlinep
//	Button Map44,title="Linecut from Random",fSize=12,fColor=(46517,60652,60395)
	Button Map44,title="Linecut from Random",fSize=11,fColor=(46517,60652,60395)
//	Button Map46,pos={852,402},size={184,18},proc=ButtonProc_madewavebytemplate
	Button Map46,pos={733,370},size={158,16},proc=ButtonProc_madewavebytemplate
//	Button Map46,title="Format wave A as B",fSize=12
	Button Map46,title="Format wave A as B",fSize=11
//	Button SMap9,pos={1053,192},size={108,18},proc=ButtonProc_RCSJ
	Button SMap9,pos={906,177},size={93,16},proc=ButtonProc_RCSJ
//	Button SMap9,title="RCSJ Model",fSize=12,fColor=(56540,62708,47288)
	Button SMap9,title="RCSJ Model",fSize=11,fColor=(56540,62708,47288)
//	Button SMap0,pos={1163,192},size={108,18},proc=ButtonProc_CalculateP0Ec
	Button SMap0,pos={1001,177},size={93,16},proc=ButtonProc_CalculateP0Ec
//	Button SMap0,title="P(E) Theory",fSize=12,fColor=(56540,62708,47288)
	Button SMap0,title="P(E) Theory",fSize=11,fColor=(56540,62708,47288)
//	Button r6Launch,pos={728,169},size={105,20},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6Launch,pos={626,156},size={91,17},proc=R6Btn,fColor=(47489,59110,58981)
//	Button r6Launch,title="Launch C6",fSize=11
	Button r6Launch,title="Launch C6",fSize=10
//	Button r6PickA,pos={728,192},size={33,19},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6PickA,pos={626,177},size={29,17},proc=R6Btn,fColor=(47489,59110,58981),font="Arial"
//	Button r6PickA,title="getA",fSize=10
	Button r6PickA,title="getA",fSize=9
//	Button r6PickB,pos={764,192},size={33,19},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6PickB,pos={657,177},size={29,17},proc=R6Btn,fColor=(47489,59110,58981),font="Arial"
//	Button r6PickB,title="getB",fSize=10
	Button r6PickB,title="getB",fSize=9
//	Button r6PickC,pos={800,192},size={33,19},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6PickC,pos={688,177},size={29,17},proc=R6Btn,fColor=(47489,59110,58981),font="Arial"
//	Button r6PickC,title="getC",fSize=10
	Button r6PickC,title="getC",fSize=9
//	Button r6Filter,pos={652,241},size={28,19},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6Filter,pos={559,222},size={23,17},proc=R6Btn,fColor=(47489,59110,58981)
//	Button r6Filter,title="Q6",fSize=10
	Button r6Filter,title="Q6",fSize=9
//	Button r6DriftBtn,pos={737,249},size={46,16},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6DriftBtn,pos={634,229},size={40,14},proc=R6Btn,fColor=(47489,59110,58981),font="Arial"
//	Button r6DriftBtn,title="C6  2D",fSize=10
	Button r6DriftBtn,title="C6  2D",fSize=9
//	Button r6StackBtn,pos={785,249},size={45,16},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6StackBtn,pos={675,229},size={39,14},proc=R6Btn,fColor=(47489,59110,58981)
//	Button r6StackBtn,title="3D",fSize=10
	Button r6StackBtn,title="3D",fSize=9
//	Button r6Tensor,pos={769,276},size={61,18},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6Tensor,pos={662,254},size={52,16},proc=R6Btn,fColor=(47489,59110,58981),font="Arial"
//	Button r6Tensor,title="Tensor 6",fSize=10
	Button r6Tensor,title="Tensor 6",fSize=9
//	Button r6Coef,pos={674,321},size={51,16},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6Coef,pos={580,295},size={44,15},proc=R6Btn,fColor=(47489,59110,58981)
//	Button r6Coef,title="Coef 6",fSize=10
	Button r6Coef,title="Coef 6",fSize=9
//	Button r6Def,pos={674,339},size={51,16},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6Def,pos={580,312},size={44,14},proc=R6Btn,fColor=(47489,59110,58981),font="Arial Narrow"
	Button r6Def,title="Strain 6",fSize=10
//	Button r6Warp,pos={674,357},size={23,16},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6Warp,pos={580,329},size={20,14},proc=R6Btn,fColor=(47489,59110,58981),font="Arial Narrow"
	Button r6Warp,title="Go",fSize=9
//	Button r6Warp3,pos={699,357},size={26,16},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6Warp3,pos={601,329},size={23,14},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6Warp3,title="3D",fSize=9
//	Button r6Both,pos={737,339},size={93,16},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6Both,pos={634,312},size={80,14},proc=R6Btn,fColor=(47489,59110,58981)
//	Button r6Both,title="C6  Lckin/Ftd",fSize=10
	Button r6Both,title="C6  Lckin/Ftd",fSize=9
//	Button r6Only,pos={784,357},size={22,16},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6Only,pos={675,329},size={21,14},proc=R6Btn,fColor=(47489,59110,58981),font="Arial Narrow"
	Button r6Only,title="Old",fSize=9
//	Button r6Correct,pos={808,357},size={22,16},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6Correct,pos={698,329},size={17,14},proc=R6Btn,fColor=(47489,59110,58981),font="Arial Narrow"
	Button r6Correct,title="Cr",fSize=9
//	Button r6Rot,pos={730,512},size={49,19},proc=R6Btn,fColor=(38293,44975,65535)
	Button r6Rot,pos={628,471},size={42,17},proc=R6Btn,fColor=(38293,44975,65535)
//	Button r6Rot,title="C6",fSize=11
	Button r6Rot,title="C6",fSize=10
//	Button r6Dih,pos={781,512},size={49,19},proc=R6Btn,fColor=(65535,52428,36751)
	Button r6Dih,pos={672,471},size={42,17},proc=R6Btn,fColor=(65535,52428,36751)
//	Button r6Dih,title="D6",fSize=11
	Button r6Dih,title="D6",fSize=10
//	Button r6M0,pos={730,533},size={32,19},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6M0,pos={628,491},size={28,17},proc=R6Btn,fColor=(47489,59110,58981),font="Arial Narrow"
	Button r6M0,title="M0",fSize=9
//	Button r6M1,pos={764,533},size={32,19},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6M1,pos={657,491},size={28,17},proc=R6Btn,fColor=(47489,59110,58981),font="Arial Narrow"
	Button r6M1,title="M30",fSize=9
//	Button r6M2,pos={798,533},size={32,19},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6M2,pos={687,491},size={27,17},proc=R6Btn,fColor=(47489,59110,58981),font="Arial Narrow"
	Button r6M2,title="M60",fSize=9
//	Button r6M3,pos={730,554},size={32,19},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6M3,pos={628,510},size={28,17},proc=R6Btn,fColor=(47489,59110,58981),font="Arial Narrow"
	Button r6M3,title="M90",fSize=9
//	Button r6M4,pos={764,554},size={32,19},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6M4,pos={657,510},size={28,17},proc=R6Btn,fColor=(47489,59110,58981),font="Arial Narrow"
	Button r6M4,title="M120",fSize=9
//	Button r6M5,pos={798,554},size={32,19},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6M5,pos={687,510},size={27,17},proc=R6Btn,fColor=(47489,59110,58981),font="Arial Narrow"
	Button r6M5,title="M150",fSize=9
//	Button r6DemoBtn,pos={730,575},size={100,19},proc=R6Btn,fColor=(47489,59110,58981)
	Button r6DemoBtn,pos={628,529},size={86,17},proc=R6Btn,fColor=(47489,59110,58981)
//	Button r6DemoBtn,title="Sym. All  6",fSize=10
	Button r6DemoBtn,title="Sym. All  6",fSize=9
	Execute/P/Q "RQS_PanelRight()"
	Execute/P/Q "DoWindow/F Kong_Igor_panel"
EndMacro

// Used by the loader to distinguish an older installation in the include path.
Function/S RQS_PanelBuild()
//	return "9.04.37"
//	return "9.04.38"
//	return "9.04.39"
//	return "9.04.40"
//	return "9.04.41"
	return "9.04.43"
End

// The November template saved a second panel under this macro name.
// Restore it only on explicit request. Do not open two panels at startup.
Function Kong_Igor_panel_1()
	if (WinType("Kong_Igor_panel_1") == 7)
		DoWindow/F Kong_Igor_panel_1
		return 1
	endif
	if (WinType("Kong_Igor_panel_1") != 0)
		return 0
	endif
	Variable originalIsOpen = WinType("Kong_Igor_panel")
	Execute "Kong_Igor_panel()"
	if (!originalIsOpen && WinType("Kong_Igor_panel") == 7)
		// Let Igor name the second instance. A manual rename collides with this function.
		Execute "Kong_Igor_panel()"
		if (WinType("Kong_Igor_panel_1") == 7)
			DoWindow/K Kong_Igor_panel
		endif
	endif
	return WinType("Kong_Igor_panel_1") == 7
End

// Position the panel on the right of the main screen, using the native window size.
Function RQS_PanelRight()
    if (WinType("Kong_Igor_panel")!=7)
        return 0
    endif
    String limits=StringFromList(2,StringByKey("SCREEN1",IgorInfo(0)),"=")
    Variable dp=72/ScreenResolution
    Variable leftEdge=str2num(StringFromList(0,limits,","))*dp
    Variable rightEdge=str2num(StringFromList(2,limits,","))*dp
    if (rightEdge>leftEdge)
        GetWindow Kong_Igor_panel wsize
        Variable wPanel=V_right-V_left,hPanel=V_bottom-V_top,yPanel=V_top
        Variable xPanel=max(leftEdge,round(rightEdge-wPanel-20))
        MoveWindow/W=Kong_Igor_panel xPanel,yPanel,xPanel+wPanel,yPanel+hPanel
    endif
End
