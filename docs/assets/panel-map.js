// Map the 1104 x 858 logical points of the rqScope screenshot, including its title bar.
(() => {
  'use strict';
  const host = document.getElementById('panel-map');
  if (!host) return;
  const rows = [
[12,125,158,14,"buttonini","Initialize","Workspace","Load data","ButtonProc_mainpanelinitalize","load-data-buttonini-1011","buttonproc-mainpanelinitalize-pierre-s-template-ipf-735","Initialize the panel variables and refresh the controls."],
[12,140,158,20,"Data_type","txt (A1) · Data format","Workspace","Load data","PopMenuProc","load-data-data-type-874","popmenuproc-pierre-s-template-ipf-621","Select the input format for the file loader."],
[12,161,98,14,"button_LoadAll","LD 2D","Workspace","Load data","ButtonProc_Loaddata2","load-data-button-loadall-1248","buttonproc-loaddata2-miscellaneous-codes-ipf-12584","Load a two-dimensional data set using the selected format."],
[112,161,58,30,"DeletePoints5","KILL Graphs","Workspace","Load data","ButtonProc_killags","load-data-deletepoints5-1604","buttonproc-killags-smartdisplay-ipf-603","Close graph windows. Save any graphs you need first."],
[12,177,98,14,"button_LoadDA30SSRF","LDA30","Workspace","Load data","ButtonProc_LoadDA30","load-data-button-loadda30ssrf-1251","buttonproc-loadda30-miscellaneous-codes-ipf-674","Load DA30 data."],
[12,193,78,15,"button3","Plotter","Workspace","Load data","ButtonProc_dataploter","load-data-button3-1254","buttonproc-dataploter-pierre-s-template-ipf-909","Plot the loaded data."],
[92,193,78,15,"button05","P2","Workspace","Load data","ButtonProc_dataploter2","load-data-button05-1257","buttonproc-dataploter2-miscellaneous-codes-ipf-10062","Open the alternative plotting tool."],
[12,235,158,13,"button62","2D Multifunc. Displayer","Workspace","Smart Displayer","ButtonProc_Smart2DEMDC","smart-displayer-button62-1572","buttonproc-smart2demdc-smartdisplay-ipf-2640","Inspect a 2D wave with linked row and column profiles."],
[12,251,158,14,"Map88","3D Multifunc. Displayer","Workspace","Smart Displayer","ButtonProc_Cons3dplot","smart-displayer-map88-1636","buttonproc-cons3dplot-smart-3d-viewer-new-ipf-4","Browse a 3D grid by bias. Use Launch Linecut to sample a path or GapMap to inspect fitted peaks."],
[12,293,158,14,"buttonpntreader","Point reader","Workspace","Get Information","ButtonProc_showpntreader","get-information-buttonpntreader-2220","buttonproc-showpntreader-pierre-s-template-ipf-649","Read individual data values on the active plot."],
[12,310,78,24,"Getp","Get Peak 2D Gaussian","Workspace","Get Information","ButtonProc_GPc","get-information-getp-2224","buttonproc-gpc-fft-ipf-1800","Fit a two-dimensional Gaussian to locate a peak."],
[92,310,78,24,"Getp1","Get Peak 1D multi","Workspace","Get Information","ButtonProc_getpeakfromwfc","get-information-getp1-2228","buttonproc-getpeakfromwfc-miscellaneous-codes-ipf-11377","Locate several peaks along a one-dimensional trace."],
[12,335,158,15,"Getp2","Auto Histogram","Workspace","Get Information","ButtonProc_Conshist","get-information-getp2-2232","buttonproc-conshist-smartdisplay-ipf-2309","Build a histogram from the selected data."],
[12,352,52,14,"Symx26","d(*)","Workspace","Get Information","ButtonProc_Showfigind","get-information-symx26-2236","buttonproc-showfigind-smartdisplay-ipf-4205","Display the active image with a color scale."],
[65,352,52,14,"Symx16","RDF","Workspace","Get Information","ButtonProc_RDF","get-information-symx16-2240","buttonproc-rdf-miscellaneous-codes-ipf-3523","Average the signal radially about cursor A."],
[119,352,51,14,"Symx8","Length","Workspace","Get Information","ButtonProc_length","get-information-symx8-2244","buttonproc-length-miscellaneous-codes-ipf-3361","Measure the straight-line distance between cursors A and B."],
[12,369,158,14,"Getp3","Csr Tracer","Workspace","Get Information","ButtonProc_Csrtracor1","get-information-getp3-2248","buttonproc-csrtracor1-smartdisplay-ipf-5795","Trace a contour using the graph cursor."],
[12,411,158,17,"Map59","3D to 2Ds (Grid Map)","Workspace","Convert Nanonis","ButtonProc_getslicerData","convert-nanonis-map59-1272","buttonproc-getslicerdata-miscellaneous-codes-ipf-10132","Extract two-dimensional slices from a Nanonis grid."],
[12,431,78,26,"Map61","Reorder 2D (Grid Linecut)","Workspace","Convert Nanonis","ButtonProc_extract3dslinecut","convert-nanonis-map61-1470","buttonproc-extract3dslinecut-unisoku3dscutextract-ipf-4","Reorder a Nanonis linecut into a two-dimensional wave."],
[92,431,78,26,"Map62","2D to 1Ds (Grid Linecut)","Workspace","Convert Nanonis","ButtonProc_slice1ddpro","convert-nanonis-map62-1473","buttonproc-slice1ddpro-unisoku3dscutextract-ipf-25","Extract individual spectra from a two-dimensional linecut."],
[12,460,158,16,"KMExist","Clean","Workspace","Convert Nanonis","ButtonProc_exitkm","convert-nanonis-kmexist-1480","buttonproc-exitkm-miscellaneous-codes-ipf-10688","Clean up the Nanonis import workspace. Keep a copy of the source waves."],
[91,503,39,13,"KMExist4","Topo","Workspace","Automatic loading","ButtonProc_autotopo","automatic-loading-kmexist4-1813","buttonproc-autotopo-unisoku3dscutextract-ipf-1313","Extract a topograph from a Nanonis scan."],
[12,505,39,26,"KMExist3","Auto GateMp","Workspace","Automatic loading","ButtonProc_autogatemap","automatic-loading-kmexist3-1784","buttonproc-autogatemap-unisoku3dscutextract-ipf-1139","Build a gate map from numbered gate traces and spectra."],
[52,505,38,26,"KMExist1","Auto Linecut","Workspace","Automatic loading","ButtonProc_AutoNanislinecut","automatic-loading-kmexist1-1810","buttonproc-autonanislinecut-unisoku3dscutextract-ipf-83","Import a Nanonis line scan and assemble a linecut."],
[131,505,39,26,"KMExist2","Auto GridMp","Workspace","Automatic loading","ButtonProc_autoloadgrid","automatic-loading-kmexist2-1787","buttonproc-autoloadgrid-unisoku3dscutextract-ipf-833","Choose a Nanonis .3ds grid with scan height, Current and LI Demod 1 Y. Inspect the Y signal in the 3D viewer."],
[91,519,39,13,"KMExist5","ZR ρ","Workspace","Automatic loading","ButtonProc_Z_R_Rhomapc","automatic-loading-kmexist5-1817","buttonproc-z-r-rhomapc-unisoku3dscutextract-ipf-943","Calculate Z, signed R, ρ and L maps from signal and current waves."],
[12,560,78,14,"PeakvsGate","PeakvsGate","Workspace","Utilities","ButtonProc_gatemapextractpeak","utilities-peakvsgate-1260","buttonproc-gatemapextractpeak-miscellaneous-codes-ipf-12458","Track two spectral peaks as a function of gate voltage."],
[92,560,78,14,"PKvsGrid","PeakvsGrid","Workspace","Utilities","ButtonProc_gridextractpeak","utilities-pkvsgrid-1264","buttonproc-gridextractpeak-miscellaneous-codes-ipf-13052","Assemble energy layers for a grid peak analysis."],
[12,577,78,14,"button04","µ-shift LFA","Workspace","Utilities","ButtonProc_LiFeAsfindmiushift","utilities-button04-1290","buttonproc-lifeasfindmiushift-miscellaneous-codes-ipf-9892","Estimate a chemical potential shift in the LiFeAs workflow."],
[92,577,78,14,"Map51","Max in Batch","Workspace","Utilities","ButtonProc_findmaxBatch","utilities-map51-1244","buttonproc-findmaxbatch-miscellaneous-codes-ipf-9782","Find each spectrum’s maximum in a selected interval."],
[12,593,78,15,"Normline2p3","Subtset","Workspace","Utilities","ButtonProc_subsc","utilities-normline2p3-1282","buttonproc-subsc-miscellaneous-codes-ipf-9633","Subtract the first trace from copies of the subsequent traces."],
[92,593,78,15,"button03","Offset The","Workspace","Utilities","ButtonProc_Constofftheset","utilities-button03-1286","buttonproc-constofftheset-miscellaneous-codes-ipf-6268","Apply successive vertical offsets to a series of traces."],
[12,611,158,14,"Jumpcal","Jump Cal","Workspace","Utilities","ButtonProc_stepmove","utilities-jumpcal-1609","buttonproc-stepmove-miscellaneous-codes-ipf-13155","Estimate step counts for a signed displacement in nanometres."],
[12,627,78,14,"Map77","CtG","Workspace","Utilities","ButtonProc_convertG","utilities-map77-1614","buttonproc-convertg-miscellaneous-codes-ipf-11510","Convert spectra using the setpoint voltage and current wave."],
[92,627,78,14,"Map82","LtE","Workspace","Utilities","ButtonProc_reorg2ndd","utilities-map82-1618","buttonproc-reorg2ndd-miscellaneous-codes-ipf-10991","Reorganize the matrix into momentum distribution curves."],
[185,126,78,12,"Symx9","Intra","Spectroscopy","Load individual STS","ButtonProc_interpavedata","load-individual-sts-symx9-1378","buttonproc-interpavedata-miscellaneous-codes-ipf-7487","Interpolate and average spectra."],
[265,126,78,12,"Symx2","ExSTS","Spectroscopy","Load individual STS","ButtonProc_extractfromdos","load-individual-sts-symx2-1306","buttonproc-extractfromdos-miscellaneous-codes-ipf-5307","Extract spectra from a density of states data set."],
[185,140,77,14,"Symx0","Ld_Nnis","Spectroscopy","Load individual STS","ButtonProc_Loadnewmk","load-individual-sts-symx0-1410","buttonproc-loadnewmk-miscellaneous-codes-ipf-310","Choose the bias and signal columns in a Nanonis .dat file."],
[264,140,47,14,"Symx06","Ave","Spectroscopy","Load individual STS","ButtonProc_Loadnewmkfab","load-individual-sts-symx06-1450","buttonproc-loadnewmkfab-miscellaneous-codes-ipf-569","Combine two aligned signal columns. Check the first-sample normalization before interpreting the result."],
[312,140,31,14,"Symx01","P","Spectroscopy","Load individual STS","ButtonProc_dataplotersts","load-individual-sts-symx01-1414","buttonproc-dataplotersts-miscellaneous-codes-ipf-391","Plot individual tunneling spectra."],
[185,156,126,13,"Map30","AverSlice (R9)","Spectroscopy","Load individual STS","ButtonProc_addper","load-individual-sts-map30-1418","buttonproc-addper-miscellaneous-codes-ipf-8545","Average consecutive groups of numbered spectra."],
[312,156,31,13,"Symx03","A","Spectroscopy","Load individual STS","ButtonProc_autodisplay","load-individual-sts-symx03-1438","buttonproc-autodisplay-miscellaneous-codes-ipf-9397","Group and display spectra from a linecut."],
[185,196,158,13,"Symx1","Display Waterfall","Spectroscopy","Basic Display","ButtonProc_displaymulti","basic-display-symx1-1302","buttonproc-displaymulti-miscellaneous-codes-ipf-5261","Display a sequence of spectra with vertical offsets."],
[185,211,77,13,"SMap","Linecut","Spectroscopy","Basic Display","ButtonProc_map","basic-display-smap-1501","buttonproc-map-miscellaneous-codes-ipf-5302","Build a linecut from a set of spectra."],
[264,211,47,13,"SMap1","Lc1","Spectroscopy","Basic Display","ButtonProc_mapaa","basic-display-smap1-1505","buttonproc-mapaa-miscellaneous-codes-ipf-10772","Build a linecut and specify the first spectrum where the sweep range narrows."],
[312,211,31,13,"SMap2","2","Spectroscopy","Basic Display","ButtonProc_mapaa2","basic-display-smap2-1513","buttonproc-mapaa2-miscellaneous-codes-ipf-10866","Build a linecut with two changes in the sweep range."],
[185,227,78,13,"Map3","InterpL","Spectroscopy","Basic Display","ButtonProc_InterpSTS","basic-display-map3-1509","buttonproc-interpsts-miscellaneous-codes-ipf-5915","Interpolate midpoint spectra between neighboring positions."],
[265,227,78,13,"Map13","VMap","Spectroscopy","Basic Display","ButtonProc_Layoutmap","basic-display-map13-1298","buttonproc-layoutmap-miscellaneous-codes-ipf-7020","Lay out the voltage map."],
[185,242,78,12,"Map8","Ratio","Spectroscopy","Basic Display","ButtonProc_Isolate2C","basic-display-map8-1330","buttonproc-isolate2c-miscellaneous-codes-ipf-6084","Compare a matrix with a reference and optionally isolate regions."],
[265,242,78,12,"Map31","Offset","Spectroscopy","Basic Display","ButtonProc_shift","basic-display-map31-1422","buttonproc-shift-miscellaneous-codes-ipf-8583","Set the horizontal and vertical offsets and colors of a series of traces."],
[185,256,38,14,"Symx3","V+","Spectroscopy","Basic Display","ButtonProc_xplusall","basic-display-symx3-1294","buttonproc-xplusall-miscellaneous-codes-ipf-5438","Shift the bias-axis origin of numbered spectra."],
[225,256,38,14,"Symx4","V*","Spectroscopy","Basic Display","ButtonProc_xmultisall","basic-display-symx4-1310","buttonproc-xmultisall-miscellaneous-codes-ipf-5444","Scale the bias-axis origin and step of numbered spectra."],
[265,256,39,14,"Map2","Y+","Spectroscopy","Basic Display","ButtonProc_addyall","basic-display-map2-1338","buttonproc-addyall-miscellaneous-codes-ipf-6486","Add a constant to the signal of a series of waves."],
[305,256,38,14,"Map16","Y*","Spectroscopy","Basic Display","ButtonProc_myall","basic-display-map16-1382","buttonproc-myall-miscellaneous-codes-ipf-6450","Multiply a series of signals by a common factor."],
[185,272,78,13,"Symx15","Rscl.*/","Spectroscopy","Basic Display","ButtonProc_renormcuts_k","basic-display-symx15-1650","buttonproc-renormcuts-k-miscellaneous-codes-ipf-680","Rescale the axis with a multiplicative factor."],
[265,272,78,13,"Symx17","Rscl.+-","Spectroscopy","Basic Display","ButtonProc_rescale_pi","basic-display-symx17-1658","buttonproc-rescale-pi-pierre-s-template-ipf-1033","Rescale the axis with an additive shift."],
[185,312,158,14,"Map1","LnNorm FitAll","Spectroscopy","Normalization","ButtonProc_Linenorm","normalization-map1-1314","buttonproc-linenorm-miscellaneous-codes-ipf-5757","Fit a linear background to each numbered spectrum."],
[185,328,117,13,"Normline2p","Old LnNorm2P","Spectroscopy","Normalization","ButtonProc_line2p","normalization-normline2p-1318","buttonproc-line2p-miscellaneous-codes-ipf-5967","Normalize a curve using a two-point background."],
[304,328,39,13,"Map03","all","Spectroscopy","Normalization","ButtonProc_selectlinenorm","normalization-map03-1342","buttonproc-selectlinenorm-miscellaneous-codes-ipf-6521","Apply line normalization to a series of spectra."],
[185,343,158,13,"Normline2p4","LnBkg (frm graph)","Spectroscopy","Normalization","ButtonProc_linenorm2pongraphc","normalization-normline2p4-1596","buttonproc-linenorm2pongraphc-miscellaneous-codes-ipf-11456","Set a linear background from the active graph."],
[185,358,78,14,"Map5","NumNorm_SR","Spectroscopy","Normalization","ButtonProc_normwavemulti","normalization-map5-1322","buttonproc-normwavemulti-miscellaneous-codes-ipf-5985","Normalize spectra using a numerical reference."],
[265,358,78,14,"Map10","NormNum_TR","Spectroscopy","Normalization","ButtonProc_normwavemulti2","normalization-map10-1358","buttonproc-normwavemulti2-miscellaneous-codes-ipf-6715","Normalize a set of traces with a numerical reference."],
[185,400,52,13,"Map75","2D_G","Spectroscopy","Gap Map","ButtonProc_gapdiisGuassian","gap-map-map75-1485","buttonproc-gapdiisguassian-miscellaneous-codes-ipf-8741","Estimate a gap map from Gaussian peak fits."],
[238,400,52,13,"Map32","2D_LS","Spectroscopy","Gap Map","ButtonProc_gapdiis","gap-map-map32-1426","buttonproc-gapdiis-miscellaneous-codes-ipf-8629","Estimate a gap map after linear background subtraction."],
[292,400,51,13,"Map76","2D_GCB","Spectroscopy","Gap Map","ButtonProc_gapdiisGuassian2","gap-map-map76-1489","buttonproc-gapdiisguassian2-miscellaneous-codes-ipf-8881","Combine Gaussian fits and background estimates. Use the 3D viewer’s GapMap for per-pixel QC and fit waves."],
[185,416,78,12,"Map63","1D_LS","Spectroscopy","Gap Map","ButtonProc_linecutgapdistrpp","gap-map-map63-1476","buttonproc-linecutgapdistrpp-miscellaneous-codes-ipf-9061","Estimate gap positions along a linecut after background subtraction."],
[265,416,78,12,"Map70","1D_GCB","Spectroscopy","Gap Map","ButtonProc_gapdiisGuassian3","gap-map-map70-1497","buttonproc-gapdiisguassian3-miscellaneous-codes-ipf-9148","Estimate gaps along a linecut with Gaussian fitting and background handling."],
[185,430,158,14,"button28","MultiPeak 1D","Spectroscopy","Gap Map","ButtonProc_t2nddpeakc","gap-map-button28-1662","buttonproc-t2nddpeakc-multipeakforlinecut-ipf-15","Locate and fit multiple peaks on a one-dimensional trace."],
[185,472,158,13,"Map12","Reader_Mpk2.0","Spectroscopy","Complex Fit","ButtonProc_savefitdata","complex-fit-map12-1366","buttonproc-savefitdata-miscellaneous-codes-ipf-6826","Read fit results from Multi-peak Fit 2.0."],
[185,486,158,14,"Normline2p1","Empirical SC Fit","Spectroscopy","Complex Fit","ButtonProc_DyneFit","complex-fit-normline2p1-1434","buttonproc-dynefit-miscellaneous-codes-ipf-12675","Fit an empirical superconducting spectrum. Its line shape differs from the Dynes density of states."],
[185,502,158,13,"Normline2p2","Empirical SC-SC Fit","Spectroscopy","Complex Fit","ButtonProc_DyneFitS","complex-fit-normline2p2-1442","buttonproc-dynefits-miscellaneous-codes-ipf-12863","Fit the empirical two-superconductor spectrum."],
[185,543,158,12,"Map22","dI/dV(E,x,y)","Spectroscopy","Cube","ButtonProc_IExyf","cube-map22-1394","buttonproc-iexyf-miscellaneous-codes-ipf-10279","Assemble a spectroscopic cube indexed by energy and position."],
[185,557,117,14,"Map20","ExtractSTS","Spectroscopy","Cube","ButtonProc_ExtractSTS","cube-map20-1386","buttonproc-extractsts-miscellaneous-codes-ipf-7621","Extract a local spectrum from the cube."],
[304,557,39,14,"Map57","all","Spectroscopy","Cube","ButtonProc_ExtractSTSall","cube-map57-1458","buttonproc-extractstsall-miscellaneous-codes-ipf-13258","Extract a set of spectra from the cube."],
[185,573,158,13,"Map21","2D STS","Spectroscopy","Cube","ButtonProc_2DSTS","cube-map21-1390","buttonproc-2dsts-miscellaneous-codes-ipf-7664","Display a two-dimensional STS slice."],
[185,613,158,13,"Map19","Extract_dI/dV","Spectroscopy","Curve Info Extraction","ButtonProc_extracnumfromstr","curve-info-extraction-map19-1406","buttonproc-extracnumfromstr-miscellaneous-codes-ipf-8419","Extract currents from the original filenames and supply a nonzero setpoint voltage."],
[185,628,158,13,"Map23","Extract_Width","Spectroscopy","Curve Info Extraction","ButtonProc_exwidth","curve-info-extraction-map23-1398","buttonproc-exwidth-miscellaneous-codes-ipf-8454","Fit the spectra with Gaussians over a chosen point interval and extract their widths."],
[358,126,158,16,"DeletePoints","DeletePoints","Matrices","Matrix Engineer","ButtonProc_deletepoint","matrix-engineer-deletepoints-1933","buttonproc-deletepoint-miscellaneous-codes-ipf-1934","Select points to remove from the wave. Work on a copy."],
[358,145,38,15,"DeletePoints1","k-","Matrices","Matrix Engineer","ButtonProc_cutksmall","matrix-engineer-deletepoints1-1945","buttonproc-cutksmall-miscellaneous-codes-ipf-2129","Trim the low-momentum end of the matrix."],
[398,145,38,15,"DeletePoints2","k+","Matrices","Matrix Engineer","ButtonProc_cutklarge","matrix-engineer-deletepoints2-1949","buttonproc-cutklarge-miscellaneous-codes-ipf-2143","Trim the high-momentum end of the matrix."],
[438,145,39,15,"DeletePoints3","E-","Matrices","Matrix Engineer","ButtonProc_cutEsmall","matrix-engineer-deletepoints3-1953","buttonproc-cutesmall-miscellaneous-codes-ipf-2171","Trim the low-energy end of the matrix."],
[478,145,38,15,"DeletePoints4","E+","Matrices","Matrix Engineer","ButtonProc_cutElarge","matrix-engineer-deletepoints4-1957","buttonproc-cutelarge-miscellaneous-codes-ipf-2157","Trim the high-energy end of the matrix."],
[358,164,77,15,"Symx7","Reflection","Matrices","Matrix Engineer","ButtonProc_Rflwaves","matrix-engineer-symx7-1941","buttonproc-rflwaves-miscellaneous-codes-ipf-3252","Reflect a trace or mirror a matrix along X, Y or both axes."],
[437,164,47,15,"Map56","Slope","Matrices","Matrix Engineer","ButtonProc_slopedata","matrix-engineer-map56-1965","buttonproc-slopedata-miscellaneous-codes-ipf-9959","Remove the slope of a topograph on a duplicate wave."],
[485,164,31,15,"Map65","all","Matrices","Matrix Engineer","ButtonProc_slopedataall","matrix-engineer-map65-1993","buttonproc-slopedataall-miscellaneous-codes-ipf-9965","Apply slope processing to a numbered series of matrices."],
[358,183,68,15,"Pad2D","Pad 2D","Matrices","Matrix Engineer","ButtonProc_padmc","matrix-engineer-pad2d-2009","buttonproc-padmc-miscellaneous-codes-ipf-3379","Pad a two-dimensional wave before Fourier analysis."],
[428,183,33,15,"PAD_1D","1D","Matrices","Matrix Engineer","ButtonProc_extending1D","matrix-engineer-pad-1d-1961","buttonproc-extending1d-miscellaneous-codes-ipf-2190","Extend a one-dimensional trace."],
[358,201,103,15,"Map41","Cmplx2Rl","Matrices","Matrix Engineer","ButtonProc_Complextoreal","matrix-engineer-map41-1977","buttonproc-complextoreal-fft-ipf-585","Convert a complex wave to a real-valued representation."],
[358,220,93,16,"Map40","Interp NxN","Matrices","Matrix Engineer","ButtonProc_twoDinterpolatel","matrix-engineer-map40-1973","buttonproc-twodinterpolatel-fft-ipf-347","Interpolate a matrix onto a square grid."],
[453,220,31,16,"Map68","all","Matrices","Matrix Engineer","ButtonProc_twoDlinterp2Dall","matrix-engineer-map68-1997","buttonproc-twodlinterp2dall-fft-ipf-323","Interpolate a series of two-dimensional waves."],
[485,220,31,16,"Map53","Y","Matrices","Matrix Engineer","ButtonProc_twoDinterpy","matrix-engineer-map53-1981","buttonproc-twodinterpy-fft-ipf-512","Interpolate the matrix along Y."],
[358,239,77,15,"Map64","UnevenY","Matrices","Matrix Engineer","ButtonProc_rescalemapasa1dcurve","matrix-engineer-map64-1989","buttonproc-rescalemapasa1dcurve-miscellaneous-codes-ipf-10508","Rescale a matrix using a one-dimensional coordinate wave."],
[437,239,47,15,"Rotate2","Rot","Matrices","Matrix Engineer","ButtonProc_Newrotateproc","matrix-engineer-rotate2-2005","buttonproc-newrotateproc-miscellaneous-codes-ipf-26","Rotate a two-dimensional wave."],
[485,239,31,15,"Rotate3","adj","Matrices","Matrix Engineer","ButtonProc_Controtate","matrix-engineer-rotate3-2021","buttonproc-controtate-miscellaneous-codes-ipf-165","Adjust the rotation interactively."],
[358,257,63,15,"Map6","Smooth","Matrices","Matrix Engineer","ButtonProc_SmoothMat_k23","matrix-engineer-map6-1985","buttonproc-smoothmat-k23-pierre-s-template-ipf-8150","Smooth a matrix over the chosen neighborhood."],
[422,257,94,15,"Symx14","Norm Matrix","Matrices","Matrix Engineer","ButtonProc_Normalinecut","matrix-engineer-symx14-2037","buttonproc-normalinecut-smart-3d-viewer-new-ipf-1735","Normalize along a selected axis. Along Y, each column is divided by its finite mean."],
[358,277,52,15,"Symx","Symx","Matrices","Matrix Engineer","ButtonProc_symbands","matrix-engineer-symx-1937","buttonproc-symbands-miscellaneous-codes-ipf-3018","Choose a reference point and reflect real or complex band data toward the left or right."],
[411,277,52,15,"Map58","2to1","Matrices","Matrix Engineer","ButtonProc_tdtodc","matrix-engineer-map58-1969","buttonproc-tdtodc-miscellaneous-codes-ipf-1911","Extract a one-dimensional curve from a matrix."],
[465,277,51,15,"Map05","Resl.","Matrices","Matrix Engineer","ButtonProc_rescale","matrix-engineer-map05-2001","buttonproc-rescale-miscellaneous-codes-ipf-10469","Rescale the matrix axes."],
[358,295,158,15,"Symx21","Partial by Marquee","Matrices","Matrix Engineer","ButtonProc_Fmarqueegetsub","matrix-engineer-symx21-2041","buttonproc-fmarqueegetsub-smart-3d-viewer-new-ipf-10291","Extract the rectangle marked by the graph marquee."],
[358,314,52,15,"Symx13","It3/1","Matrices","Matrix Engineer","ButtonProc_sumonedc","matrix-engineer-symx13-2033","buttonproc-sumonedc-smart-3d-viewer-new-ipf-2448","Reduce a three-dimensional wave to a one-dimensional curve."],
[411,314,52,15,"Symx29","It3/2","Matrices","Matrix Engineer","ButtonProc_SumlayerFFT3Dc2","matrix-engineer-symx29-2049","buttonproc-sumlayerfft3dc2-smart-3d-viewer-new-ipf-10773","Average a selected layer range into a 2D wave. The two endpoints are included."],
[465,314,51,15,"Symx27","It2/1","Matrices","Matrix Engineer","ButtonProc_sum2dlinecutc","matrix-engineer-symx27-2045","buttonproc-sum2dlinecutc-models-ipf-12298","Average a linecut along a selected axis to obtain a trace."],
[358,333,158,15,"Symx36","It3 to linecut","Matrices","Matrix Engineer","ButtonProc_Gridtolinecutc","matrix-engineer-symx36-2284","buttonproc-gridtolinecutc-smartdisplay-ipf-5847","Convert a three-dimensional grid to a linecut."],
[358,351,158,15,"Symx32","CoarseM","Matrices","Matrix Engineer","ButtonProc_shrinkmatrixbysteps","matrix-engineer-symx32-2102","buttonproc-shrinkmatrixbysteps-smartdisplay-ipf-5152","Reduce the matrix resolution using a chosen step."],
[358,370,78,16,"Symx05","EDC","Matrices","Matrix Engineer","ButtonProc_sEDC","matrix-engineer-symx05-2025","buttonproc-sedc-miscellaneous-codes-ipf-3470","Extract an energy distribution curve."],
[438,370,78,16,"Symx09","MDC","Matrices","Matrix Engineer","ButtonProc_sMDC","matrix-engineer-symx09-2029","buttonproc-smdc-miscellaneous-codes-ipf-3435","Extract a momentum distribution curve."],
[466,184,49,14,"Map87","Shear","Matrices","Shear","ButtonProc_rotatedshearc","shear-map87-2017","buttonproc-rotatedshearc-shear-correction-for-c4-ipf-493","Apply a rotated shear transformation."],
[466,201,49,14,"Map86","Demo","Matrices","Shear","ButtonProc_rotatedsheard","shear-map86-2013","buttonproc-rotatedsheard-shear-correction-for-c4-ipf-474","Explore the effect of a shear transformation on a test image."],
[358,415,78,15,"Map15","Rename","Matrices","Matrix Operation (old)","ButtonProc_renameall","matrix-operation-old-map15-1374","buttonproc-renameall-miscellaneous-codes-ipf-6014","Rename waves in a numbered series."],
[438,415,78,15,"Map37","Partial","Matrices","Matrix Operation (old)","ButtonProc_renamep","matrix-operation-old-map37-1446","buttonproc-renamep-miscellaneous-codes-ipf-9581","Rename a subset of the series."],
[358,433,158,15,"Map7","Interpolate All","Matrices","Matrix Operation (old)","ButtonProc_Interpoint","matrix-operation-old-map7-1326","buttonproc-interpoint-miscellaneous-codes-ipf-6047","Interpolate the traces in a series."],
[358,451,78,16,"Map9","Dup All","Matrices","Matrix Operation (old)","ButtonProc_duplicateall","matrix-operation-old-map9-1334","buttonproc-duplicateall-miscellaneous-codes-ipf-6319","Duplicate a numbered set of waves."],
[438,451,78,16,"Map4","x1~x2","Matrices","Matrix Operation (old)","ButtonProc_duplicatepart","matrix-operation-old-map4-1454","buttonproc-duplicatepart-miscellaneous-codes-ipf-6288","Copy the interval between two specified coordinates."],
[358,469,78,15,"Map0","Smt All","Matrices","Matrix Operation (old)","ButtonProc_smoothall","matrix-operation-old-map0-1462","buttonproc-smoothall-miscellaneous-codes-ipf-6416","Smooth a series of curves."],
[438,469,78,15,"Map45","(2D)","Matrices","Matrix Operation (old)","ButtonProc_smoothallmatrix","matrix-operation-old-map45-1529","buttonproc-smoothallmatrix-miscellaneous-codes-ipf-6391","Smooth a series of two-dimensional matrices."],
[358,487,78,15,"Map01","Area All","Matrices","Matrix Operation (old)","ButtonProc_Areacurve","matrix-operation-old-map01-1346","buttonproc-areacurve-miscellaneous-codes-ipf-6557","Measure areas for a series of curves."],
[438,487,78,15,"Map04","Rsclall","Matrices","Matrix Operation (old)","ButtonProc_rescaleallpr","matrix-operation-old-map04-1466","buttonproc-rescaleallpr-miscellaneous-codes-ipf-10427","Rescale a series of waves."],
[358,506,158,15,"Map07","2ndDif All","Matrices","Matrix Operation (old)","ButtonProc_2ndDall","matrix-operation-old-map07-1354","buttonproc-2nddall-miscellaneous-codes-ipf-6351","Compute second derivatives for the series."],
[358,524,158,15,"Map02","SumTrace","Matrices","Matrix Operation (old)","ButtonProc_summul","matrix-operation-old-map02-1350","buttonproc-summul-miscellaneous-codes-ipf-6594","Average consecutive traces from a numbered series."],
[358,568,158,15,"Map33","Two set Diffe","Matrices","MultiSet (old)","ButtonProc_twosetdifference","multiset-old-map33-1430","buttonproc-twosetdifference-miscellaneous-codes-ipf-9332","Take the difference between two sets of waves."],
[358,588,158,15,"Map14","Comp_MultiSet","Matrices","MultiSet (old)","ButtonProc_comparea","multiset-old-map14-1370","buttonproc-comparea-miscellaneous-codes-ipf-7289","Compare spectra from multiple batches."],
[358,607,158,15,"Map11","Data_sigma","Matrices","MultiSet (old)","ButtonProc_sigma","multiset-old-map11-1362","buttonproc-sigma-miscellaneous-codes-ipf-6767","Calculate the spread of the data."],
[358,625,158,16,"Map24","Individual Shift","Matrices","MultiSet (old)","ButtonProc_autoclbzero","multiset-old-map24-1402","buttonproc-autoclbzero-miscellaneous-codes-ipf-8494","Fit each spectrum with a Gaussian and constant background. Shift a copy to center the fitted peak at zero."],
[658,108,61,15,"Line2D3","FFT","Fourier analysis","FFT Smart","ButtonProc_FFTr","fft-smart-line2d3-1525","buttonproc-fftr-fft-ipf-983","Fourier transform the active wave, with an optional window function."],
[531,130,139,16,"Line2D2","Line@2D(2)","Fourier analysis","FFT Smart","ButtonProc_linecutFFT","fft-smart-line2d2-1517","buttonproc-linecutfft-fft-ipf-823","Choose X or Y for a line transform with a Hann window."],
[672,130,47,16,"Rotate4","(1)","Fourier analysis","FFT Smart","ButtonProc_linecutFFT2","fft-smart-rotate4-1521","buttonproc-linecutfft2-fft-ipf-872","Fourier transform a linecut along its first dimension."],
[675,162,42,16,"Symx35","Q","Fourier analysis","FFT Engineer","ButtonProc_peakIndi","fft-engineer-symx35-2155","buttonproc-peakindi-fft-ipf-2967","Measure a Fourier peak inside a marquee."],
[533,184,90,17,"Map78","Launch C4","Fourier analysis","FFT Engineer","ButtonProc_ffc","fft-engineer-map78-1534","buttonproc-ffc-fft-ipf-1249","Start the two-direction Fourier workflow. Mark peaks A and B on the transform."],
[626,184,91,17,"r6Launch","Launch C6","Fourier analysis","FFT Engineer","R6Btn","fft-engineer-r6launch-2316","r6btn-rqscope-c6-ipf-2076","Start the three-direction Fourier workflow for a triangular or honeycomb lattice. Mark peaks A and B to derive C."],
[533,205,44,17,"Map79","getA","Fourier analysis","FFT Engineer","ButtonProc_GPAc","fft-engineer-map79-1539","buttonproc-gpac-fft-ipf-1470","Fit peak A inside the marquee for the C4 workflow."],
[578,205,45,17,"Map80","getB","Fourier analysis","FFT Engineer","ButtonProc_GpBc","fft-engineer-map80-1545","buttonproc-gpbc-fft-ipf-1544","Fit peak B inside the marquee for the C4 workflow."],
[626,205,29,17,"r6PickA","getA","Fourier analysis","FFT Engineer","R6Btn","fft-engineer-r6picka-2320","r6btn-rqscope-c6-ipf-2076","Select the first Fourier peak for the C6 workflow."],
[657,205,29,17,"r6PickB","getB","Fourier analysis","FFT Engineer","R6Btn","fft-engineer-r6pickb-2324","r6btn-rqscope-c6-ipf-2076","Select peak B in the C6 workflow to derive the third direction."],
[688,205,29,17,"r6PickC","getC","Fourier analysis","FFT Engineer","R6Btn","fft-engineer-r6pickc-2328","r6btn-rqscope-c6-ipf-2076","Measure the third Fourier peak directly for the C6 workflow."],
[634,241,40,14,"Symx23","C4 2D","Fourier analysis","LF drift","ButtonProc_LF","lf-drift-symx23-1822","buttonproc-lf-lawler-fujita-drift-correction-ipf-29","Correct drift using two Bragg peaks and amplitude-guided 2D phase unwrapping. Open Phase to see the QA and QB singularity counts and circles."],
[675,241,39,14,"Symx22","3D","Fourier analysis","LF drift","ButtonProc_LFtc","lf-drift-symx22-1828","buttonproc-lftc-lawler-fujita-drift-correction-ipf-2340","Apply the C4 registration to a cube on the same spatial grid."],
[634,257,40,14,"r6DriftBtn","C6 2D","Fourier analysis","LF drift","R6Btn","lf-drift-r6driftbtn-2336","r6btn-rqscope-c6-ipf-2076","Estimate drift from three directions and inspect phase, residual and Fourier maps."],
[675,257,39,14,"r6StackBtn","3D","Fourier analysis","LF drift","R6Btn","lf-drift-r6stackbtn-2340","r6btn-rqscope-c6-ipf-2076","Apply the C6 drift correction to a stack on the same spatial grid."],
[534,250,23,17,"Map81","Q4","Fourier analysis","FFT Filter","ButtonProc_FTc","fft-filter-map81-1671","buttonproc-ftc-fft-ipf-1610","Filter Fourier components around the C4 reference peaks."],
[559,250,23,17,"r6Filter","Q6","Fourier analysis","FFT Filter","R6Btn","fft-filter-r6filter-2332","r6btn-rqscope-c6-ipf-2076","Filter Fourier components around the C6 reference peaks."],
[584,250,20,17,"Map97","LP","Fourier analysis","FFT Filter","ButtonProc_FTclp","fft-filter-map97-1694","buttonproc-ftclp-fft-ipf-2334","Apply a low-pass filter to the Fourier transform."],
[606,250,17,17,"Map90","Y","Fourier analysis","FFT Filter","ButtonProc_FTlinecutc","fft-filter-map90-1699","buttonproc-ftlinecutc-fft-ipf-2034","Apply the linecut Fourier filter along Y."],
[608,282,52,16,"Symx34","Tensor 4","Fourier analysis","Nano. Strain","ButtonProc_Strainanalysisc","nano-strain-symx34-2150","buttonproc-strainanalysisc-lawler-fujita-drift-correction-ipf-4071","Evaluate strain components from the two-direction displacement field."],
[662,282,52,16,"r6Tensor","Tensor 6","Fourier analysis","Nano. Strain","R6Btn","nano-strain-r6tensor-2344","r6btn-rqscope-c6-ipf-2076","Evaluate strain components using the three-direction displacement field."],
[534,323,44,15,"Map84","Coef 4","Fourier analysis","Shearing","ButtonProc_C4sheargetparac","shearing-map84-1551","buttonproc-c4sheargetparac-shear-correction-for-c4-ipf-28","Calculate the C4 shear coefficients."],
[580,323,44,15,"r6Coef","Coef 6","Fourier analysis","Shearing","R6Btn","shearing-r6coef-2348","r6btn-rqscope-c6-ipf-2076","Inspect the C6 shear coefficients."],
[534,340,44,14,"Symx31","Strain 4","Fourier analysis","Shearing","ButtonProc_cal_strainbyshearc","shearing-symx31-2074","buttonproc-cal-strainbyshearc-shear-correction-for-c4-ipf-1142","Calculate strain associated with the C4 shear."],
[580,340,44,14,"r6Def","Strain 6","Fourier analysis","Shearing","R6Btn","shearing-r6def-2352","r6btn-rqscope-c6-ipf-2076","Inspect deformation from the C6 shear."],
[534,357,20,14,"Map85","Go","Fourier analysis","Shearing","ButtonProc_C4shearcorrectc","shearing-map85-1641","buttonproc-c4shearcorrectc-shear-correction-for-c4-ipf-257","Apply the C4 shear correction to a 2D image."],
[556,357,22,14,"Map89","3D","Fourier analysis","Shearing","ButtonProc_Shearmat3d","shearing-map89-1646","buttonproc-shearmat3d-shear-correction-for-c4-ipf-989","Apply the C4 shear correction to a stack."],
[580,357,20,14,"r6Warp","Go","Fourier analysis","Shearing","R6Btn","shearing-r6warp-2355","r6btn-rqscope-c6-ipf-2076","Apply the C6 shear correction to a 2D image."],
[601,357,23,14,"r6Warp3","3D","Fourier analysis","Shearing","R6Btn","shearing-r6warp3-2358","r6btn-rqscope-c6-ipf-2076","Apply the C6 shear correction to a stack."],
[634,323,80,15,"Symx24","C4 Lckin/Ftd","Fourier analysis","2D Lock-in","ButtonProc_t2dlockinandFilter","2d-lock-in-symx24-1866","buttonproc-t2dlockinandfilter-lawler-fujita-drift-correction-ipf-2488","Edit the two Q vectors and W to update lock-in amplitudes, phases and Fourier-filtered images. Open Correct Amp for calibration."],
[634,340,80,14,"r6Both","C6 Lckin/Ftd","Fourier analysis","2D Lock-in","R6Btn","2d-lock-in-r6both-2361","r6btn-rqscope-c6-ipf-2076","Inspect the three lock-in directions. Edit Q coordinates before comparing amplitude and phase."],
[633,357,21,14,"Symx12","Old","Fourier analysis","2D Lock-in","ButtonProc_t2dlockin","2d-lock-in-symx12-1872","buttonproc-t2dlockin-lawler-fujita-drift-correction-ipf-1592","Open the standalone C4 lock-in window with read-only Q vectors."],
[656,357,17,14,"Symx25","Cr","Fourier analysis","2D Lock-in","ButtonProc_Correct2DlockinampcoutInd","2d-lock-in-symx25-1877","buttonproc-correct2dlockinampcoutind-lawler-fujita-drift-correction-ipf-3394","Calibrate C4 lock-in amplitudes with a specified QA angle and a common period."],
[675,357,21,14,"r6Only","Old","Fourier analysis","2D Lock-in","R6Btn","2d-lock-in-r6only-2365","r6btn-rqscope-c6-ipf-2076","Open the standalone three-direction lock-in calculation."],
[698,357,17,14,"r6Correct","Cr","Fourier analysis","2D Lock-in","R6Btn","2d-lock-in-r6correct-2368","r6btn-rqscope-c6-ipf-2076","Calibrate the three C6 lock-in amplitudes and inspect the contrast scales."],
[535,402,43,16,"Symx19","Self","Fourier analysis","Segregation","ButtonProc_LS","segregation-symx19-2053","buttonproc-ls-lattice-segregation-ipf-35","Identify sublattices in the same image used for the lattice fit."],
[580,402,43,16,"Symx20","Other","Fourier analysis","Segregation","ButtonProc_LS2","segregation-symx20-2057","buttonproc-ls2-lattice-segregation-ipf-58","Use a registered topograph to locate sublattices in a second image."],
[634,402,80,16,"Symx28","Do it","Fourier analysis","PR-QPI","ButtonProc_DBD_PRQPI","pr-qpi-symx28-2061","buttonproc-dbd-prqpi-pr-qpi-ipf-9","Run phase-referenced quasiparticle interference on paired bias layers. Check the uniformity of the bias axis first."],
[663,435,50,16,"Symx30","Go","Fourier analysis","QPI Range Estimate","ButtonProc_makelatticec","qpi-range-estimate-symx30-2065","buttonproc-makelatticec-models-ipf-12530","Construct a lattice reference for estimating scattering vectors."],
[535,481,179,15,"sym_c5","R νᵢ = νⱼ","Fourier analysis","Symmetrization","ButtonProc_calculateRCc","symmetrization-sym-c5-2179","buttonproc-calculatercc-symmetrization-ipf-208","Calculate the transformation that maps one reference vector to another."],
[535,499,43,17,"sym_c4","C4","Fourier analysis","Symmetrization","ButtonProc_C4_symc","symmetrization-sym-c4-2173","buttonproc-c4-symc-symmetrization-ipf-128","Average the four rotations of a square lattice."],
[580,499,43,17,"sym_c0","D4","Fourier analysis","Symmetrization","ButtonProc_D4_symc","symmetrization-sym-c0-2209","buttonproc-d4-symc-symmetrization-ipf-528","Combine fourfold rotations and reflections."],
[628,499,42,17,"r6Rot","C6","Fourier analysis","Symmetrization","R6Btn","symmetrization-r6rot-2371","r6btn-rqscope-c6-ipf-2076","Average the six rotations of a hexagonal pattern."],
[672,499,42,17,"r6Dih","D6","Fourier analysis","Symmetrization","R6Btn","symmetrization-r6dih-2375","r6btn-rqscope-c6-ipf-2076","Combine sixfold rotations and reflections."],
[535,519,43,17,"sym_c6","M_dia","Fourier analysis","Symmetrization","ButtonProc_Mdiag_symc","symmetrization-sym-c6-2186","buttonproc-mdiag-symc-symmetrization-ipf-307","Mirror about the main diagonal."],
[580,519,43,17,"sym_c7","M_offdia","Fourier analysis","Symmetrization","ButtonProc_Moffdiag_symc","symmetrization-sym-c7-2192","buttonproc-moffdiag-symc-symmetrization-ipf-391","Mirror about the opposite diagonal."],
[628,519,28,17,"r6M0","M0","Fourier analysis","Symmetrization","R6Btn","symmetrization-r6m0-2379","r6btn-rqscope-c6-ipf-2076","Mirror about the 0° axis."],
[657,519,28,17,"r6M1","M30","Fourier analysis","Symmetrization","R6Btn","symmetrization-r6m1-2382","r6btn-rqscope-c6-ipf-2076","Mirror about the 30° axis."],
[687,519,27,17,"r6M2","M60","Fourier analysis","Symmetrization","R6Btn","symmetrization-r6m2-2385","r6btn-rqscope-c6-ipf-2076","Mirror about the 60° axis."],
[535,538,43,17,"sym_c9","Mx","Fourier analysis","Symmetrization","ButtonProc_Mx_symc","symmetrization-sym-c9-2203","buttonproc-mx-symc-symmetrization-ipf-338","Apply the X mirror operation."],
[580,538,43,17,"sym_c8","My","Fourier analysis","Symmetrization","ButtonProc_My_symc","symmetrization-sym-c8-2197","buttonproc-my-symc-symmetrization-ipf-474","Apply the Y mirror operation."],
[628,538,28,17,"r6M3","M90","Fourier analysis","Symmetrization","R6Btn","symmetrization-r6m3-2388","r6btn-rqscope-c6-ipf-2076","Mirror about the 90° axis."],
[657,538,28,17,"r6M4","M120","Fourier analysis","Symmetrization","R6Btn","symmetrization-r6m4-2391","r6btn-rqscope-c6-ipf-2076","Mirror about the 120° axis."],
[687,538,27,17,"r6M5","M150","Fourier analysis","Symmetrization","R6Btn","symmetrization-r6m5-2394","r6btn-rqscope-c6-ipf-2076","Mirror about the 150° axis."],
[535,557,88,17,"sym_c1","Sym. All 4","Fourier analysis","Symmetrization","ButtonProc_symmetrizeQPIdallc","symmetrization-sym-c1-2215","buttonproc-symmetrizeqpidallc-symmetrization-ipf-592","Compare the C4 symmetry operations."],
[628,557,86,17,"r6DemoBtn","Sym. All 6","Fourier analysis","Symmetrization","R6Btn","symmetrization-r6demobtn-2397","r6btn-rqscope-c6-ipf-2076","Compare the C6 symmetry operations."],
[531,615,188,16,"Map60","Calculate Polarization","Fourier analysis","PDW Domain Map","ButtonProc_findpolarizationc","pdw-domain-map-map60-1861","buttonproc-findpolarizationc-map-the-phase-difference-between-two-image-ipf-4","Calculate a polarization map from directional components."],
[531,659,74,16,"Map71","PreFFT","Fourier analysis","PDW Domain Map","ButtonProc_doampfftforphase","pdw-domain-map-map71-1833","buttonproc-doampfftforphase-map-the-phase-difference-between-two-image-ipf-65","Prepare a Fourier image for moving-window phase analysis."],
[607,659,55,16,"Map72","getA","Fourier analysis","PDW Domain Map","ButtonProc_pickupPA","pdw-domain-map-map72-1837","buttonproc-pickuppa-map-the-phase-difference-between-two-image-ipf-131","Fit the first reference peak for the phase map."],
[663,659,56,16,"Map73","getB","Fourier analysis","PDW Domain Map","ButtonProc_pickupPB","pdw-domain-map-map73-1841","buttonproc-pickuppb-map-the-phase-difference-between-two-image-ipf-187","Fit the second reference peak for the phase map."],
[531,685,124,16,"Map74","Phase DIF of 2","Fourier analysis","PDW Domain Map","ButtonProc_PhaseMap","pdw-domain-map-map74-1845","buttonproc-phasemap-map-the-phase-difference-between-two-image-ipf-251","Map the phase difference between two registered images."],
[657,685,62,16,"Map83","FixBnd","Fourier analysis","PDW Domain Map","ButtonProc_PhaseMapcorrectbd","pdw-domain-map-map83-1849","buttonproc-phasemapcorrectbd-map-the-phase-difference-between-two-image-ipf-517","Correct boundaries in the phase map."],
[531,738,124,16,"Map60cpr09","PDW Linecut","Fourier analysis","PDW Related Simu.","ButtonProc_SimuPDW1Dc","pdw-related-simu-map60cpr09-1885","buttonproc-simupdw1dc-models-ipf-12169","Simulate a one-dimensional pair-density-wave linecut."],
[657,738,62,16,"Map60cpr13","OLD","Fourier analysis","PDW Related Simu.","ButtonProc_simupdwwithw","pdw-related-simu-map60cpr13-1889","buttonproc-simupdwwithw-models-ipf-12134","Run the earlier pair-density-wave simulation."],
[531,761,112,16,"Map60cpr10","Topo. Defect","Fourier analysis","PDW Related Simu.","ButtonProc_SIMUtopodefectc","pdw-related-simu-map60cpr10-1853","buttonproc-simutopodefectc-models-ipf-10777","Simulate a topological defect in an ordered pattern."],
[645,761,74,16,"Map60cpr16","vortex pair","Fourier analysis","PDW Related Simu.","ButtonProc_vortexantivortexsimuc","pdw-related-simu-map60cpr16-2110","buttonproc-vortexantivortexsimuc-models-ipf-10978","Simulate a vortex and an antivortex."],
[531,784,93,16,"Map60cpr11","FeSC FS","Fourier analysis","PDW Related Simu.","ButtonProc_FeSC_normal","pdw-related-simu-map60cpr11-1857","buttonproc-fesc-normal-models-ipf-11425","Calculate the normal-state Fermi surface for the iron-based model."],
[626,784,93,16,"Map60cpr19","NbSe₂","Fourier analysis","PDW Related Simu.","ButtonProc_simuCDWc","pdw-related-simu-map60cpr19-2137","buttonproc-simucdwc-models-ipf-14037","Simulate a charge density wave in the NbSe₂ model."],
[531,808,188,16,"Map60cpr21","2D PDM with 2 Gaps","Fourier analysis","PDW Related Simu.","ButtonProc_choiceparameterc","pdw-related-simu-map60cpr21-2163","buttonproc-choiceparameterc-general-simu-ipf-17","Set up a two-gap pair-density modulation simulation."],
[733,147,117,16,"Map60cpr12","Multi.Order","Imaging and plots","Lattice Simu","ButtonProc_SumCompOrder","lattice-simu-map60cpr12-1881","buttonproc-sumcomporder-models-ipf-11863","Combine periodic components to explore competing orders."],
[852,147,39,16,"Map69","Old","Imaging and plots","Lattice Simu","ButtonProc_Makelatticedata","lattice-simu-map69-1493","buttonproc-makelatticedata-models-ipf-58","Open the original lattice generator."],
[733,168,158,16,"Map66","Draw lines","Imaging and plots","Lattice Simu","ButtonProc_appendVline","lattice-simu-map66-2268","buttonproc-appendvline-miscellaneous-codes-ipf-10630","Append reference lines to the graph."],
[733,188,62,16,"Map08","Gr-lat","Imaging and plots","Lattice Simu","ButtonProc_Fitimagehoneycombc","lattice-simu-map08-2272","buttonproc-fitimagehoneycombc-general-simu-ipf-2333","Fit a honeycomb lattice overlay to the image."],
[797,188,46,16,"Map34","Tri","Imaging and plots","Lattice Simu","ButtonProc_Fitimagetriangularc","lattice-simu-map34-2276","buttonproc-fitimagetriangularc-general-simu-ipf-2480","Fit a triangular lattice overlay."],
[845,188,46,16,"Map35","Sq","Imaging and plots","Lattice Simu","ButtonProc_Fitimagesquarec","lattice-simu-map35-2280","buttonproc-fitimagesquarec-general-simu-ipf-2605","Fit a square lattice overlay."],
[733,234,78,16,"Symx07","Jump1D","Imaging and plots","Fix Data","ButtonProc_dddautoremovejump1DC","fix-data-symx07-1576","buttonproc-dddautoremovejump1dc-miscellaneous-codes-ipf-10708","Remove jumps from a one-dimensional signal."],
[812,234,39,16,"Symx02","Pt","Imaging and plots","Fix Data","ButtonProc_fix_map","fix-data-symx02-1580","buttonproc-fix-map-miscellaneous-codes-ipf-7265","Correct selected points in a map."],
[853,234,38,16,"Symx18","Sgl.","Imaging and plots","Fix Data","ButtonProc_ddd","fix-data-symx18-1666","buttonproc-ddd-miscellaneous-codes-ipf-10726","Print the single-trace correction command in Igor History."],
[733,254,104,16,"Symx08","Jump 2D","Imaging and plots","Fix Data","ButtonProc_cnfyjc","fix-data-symx08-1584","buttonproc-cnfyjc-lawler-fujita-drift-correction-ipf-477","Correct jumps in a wave with the original cnfyj routine. For amplitude-guided phase unwrapping, use C4 2D under LF drift."],
[839,254,52,16,"Symx04","Line","Imaging and plots","Fix Data","ButtonProc_fixline","fix-data-symx04-1588","buttonproc-fixline-miscellaneous-codes-ipf-7230","Correct a selected line in the image."],
[733,274,158,16,"Symx10","Fix Gate Leak","Imaging and plots","Fix Data","ButtonProc_correct2Dmapc","fix-data-symx10-1592","buttonproc-correct2dmapc-miscellaneous-codes-ipf-11167","Correct a gate map along the bias direction while keeping gate rows independent."],
[733,294,158,16,"Symx11","Rmv. Fig Trend","Imaging and plots","Fix Data","ButtonProc_Conslevel","fix-data-symx11-1600","buttonproc-conslevel-smartdisplay-ipf-2501","Level the graph by removing the background trend."],
[733,339,158,16,"Map38","Differentiate I/V","Imaging and plots","Tip Height Experiment","ButtonProc_diffeall","tip-height-experiment-map38-2288","buttonproc-diffeall-miscellaneous-codes-ipf-13327","Differentiate current versus voltage to obtain differential conductance."],
[733,358,158,17,"Map42","Apply divider (single)","Imaging and plots","Tip Height Experiment","ButtonProc_scalewave","tip-height-experiment-map42-2292","buttonproc-scalewave-miscellaneous-codes-ipf-13358","Apply a voltage-divider correction to one curve."],
[733,378,158,16,"Map43","Linecut with divider","Imaging and plots","Tip Height Experiment","ButtonProc_rescalegroupc","tip-height-experiment-map43-2296","buttonproc-rescalegroupc-miscellaneous-codes-ipf-13430","Apply voltage-divider corrections across a regular linecut."],
[733,398,158,16,"Map46","Format wave A as B","Imaging and plots","Tip Height Experiment","ButtonProc_madewavebytemplate","tip-height-experiment-map46-2304","buttonproc-madewavebytemplate-miscellaneous-codes-ipf-13473","Reformat a wave using a second wave as the template."],
[733,417,158,16,"Map44","Linecut from Random","Imaging and plots","Tip Height Experiment","ButtonProc_unevenlinep","tip-height-experiment-map44-2300","buttonproc-unevenlinep-miscellaneous-codes-ipf-13548","Build a linecut from irregularly sampled curves."],
[733,462,52,17,"Symx5","dI/dV","Imaging and plots","Quick Format","ButtonProc_legend_dIdV_vs_V","quick-format-symx5-1893","buttonproc-legend-didv-vs-v-miscellaneous-codes-ipf-5494","Label a conductance versus bias graph."],
[786,462,52,17,"Symx6","d/V","Imaging and plots","Quick Format","ButtonProc_legend_distance_vs_V","quick-format-symx6-1897","buttonproc-legend-distance-vs-v-miscellaneous-codes-ipf-5748","Label a distance versus voltage graph."],
[840,462,51,17,"Map06","2e²/h","Imaging and plots","Quick Format","ButtonProc_sizedos","quick-format-map06-1901","buttonproc-sizedos-miscellaneous-codes-ipf-5531","Label conductance axes in units of 2e²/h."],
[733,491,158,16,"Map39","Format","Imaging and plots","Format","ButtonProc_sizecurve","format-map39-1905","buttonproc-sizecurve-miscellaneous-codes-ipf-5633","Set the dimensions of the active graph."],
[733,510,78,16,"Map92","Label on","Imaging and plots","Format","ButtonProc_sizecurvelableon","format-map92-1913","buttonproc-sizecurvelableon-miscellaneous-codes-ipf-5662","Format the graph with labels."],
[813,510,78,16,"Map91","None","Imaging and plots","Format","ButtonProc_sizecurvenone","format-map91-1909","buttonproc-sizecurvenone-miscellaneous-codes-ipf-5611","Hide labels and axes and remove drawings from the graph."],
[733,534,78,16,"Map00","Topo","Imaging and plots","Topo","ButtonProc_sizemapauto","topo-map00-1929","buttonproc-sizemapauto-miscellaneous-codes-ipf-5555","Apply the standard topography layout."],
[813,534,78,16,"Symx33","axis","Imaging and plots","Topo","ButtonProc_Drawarrowy","topo-symx33-2145","buttonproc-drawarrowy-smartdisplay-ipf-5655","Draw a reference arrow on the graph."],
[733,554,52,16,"Map93","Plan","Imaging and plots","Topo","ButtonProc_sizecurveplan","topo-map93-1917","buttonproc-sizecurveplan-miscellaneous-codes-ipf-5682","Match the graph aspect ratio to the axis scales."],
[786,554,52,16,"Map94","Auto","Imaging and plots","Topo","ButtonProc_sizecurveauto","topo-map94-1921","buttonproc-sizecurveauto-miscellaneous-codes-ipf-5703","Set graph dimensions automatically."],
[840,554,51,16,"Map95","Rect","Imaging and plots","Topo","ButtonProc_sizecurverect","topo-map95-1925","buttonproc-sizecurverect-miscellaneous-codes-ipf-5724","Use a rectangular plotting area."],
[733,600,78,16,"Map52","Smooth","Imaging and plots","Adjust on Graph","ButtonProc_Consmoo","adjust-on-graph-map52-2078","buttonproc-consmoo-smartdisplay-ipf-1304","Smooth traces in the active graph."],
[813,600,78,16,"Map99","Z_color","Imaging and plots","Adjust on Graph","ButtonProc_Zcoloro","adjust-on-graph-map99-2082","buttonproc-zcoloro-smartdisplay-ipf-1611","Color traces by a third variable."],
[733,620,78,16,"Map67","OffsetXY","Imaging and plots","Adjust on Graph","ButtonProc_Consoffset","adjust-on-graph-map67-2090","buttonproc-consoffset-smartdisplay-ipf-1401","Adjust horizontal and vertical offsets."],
[813,620,78,16,"Map96","LThick","Imaging and plots","Adjust on Graph","ButtonProc_Conslinethick","adjust-on-graph-map96-2086","buttonproc-conslinethick-smartdisplay-ipf-1461","Set trace thickness."],
[733,640,158,16,"Map98","active all","Imaging and plots","Adjust on Graph","ButtonProc_Consactiveall","adjust-on-graph-map98-2094","buttonproc-consactiveall-smartdisplay-ipf-1289","Activate all traces in the graph."],
[733,661,158,16,"Map60cpr15","Vector Field Plot","Imaging and plots","Adjust on Graph","ButtonProc_makevectorfield","adjust-on-graph-map60cpr15-2098","buttonproc-makevectorfield-smartdisplay-ipf-4572","Plot vector components as a field."],
[733,707,78,16,"button97","EMDC","Imaging and plots","ARPES","ButtonProc_EMDC","arpes-button97-1654","buttonproc-emdc-pierre-s-template-ipf-12169","Inspect energy and momentum distribution curves."],
[813,707,78,16,"lykongmap2","map kz","Imaging and plots","ARPES","ButtonProc_kly_Kzmap","arpes-lykongmap2-1223","buttonproc-kly-kzmap-miscellaneous-codes-ipf-710","Build an out-of-plane momentum map from photon-energy scans."],
[733,728,78,16,"lykongmap","map kxky","Imaging and plots","ARPES","ButtonProc_kly_mapping","arpes-lykongmap-1214","buttonproc-kly-mapping-miscellaneous-codes-ipf-686","Build an in-plane momentum map."],
[813,728,78,16,"AuFit","Au Fit","Imaging and plots","ARPES","ButtonProc_AuFitkly","arpes-aufit-1232","buttonproc-aufitkly-miscellaneous-codes-ipf-2220","Fit the gold reference for energy calibration."],
[733,748,78,16,"button02","kz/V before","Imaging and plots","ARPES","ButtonProc_Kz_predict","arpes-button02-1220","buttonproc-kz-predict-miscellaneous-codes-ipf-698","Preview the out-of-plane momentum conversion."],
[813,748,78,16,"MBEkly2","kz/V after","Imaging and plots","ARPES","ButtonProc_Kz_predict2","arpes-mbekly2-1229","buttonproc-kz-predict2-miscellaneous-codes-ipf-1624","Inspect the converted out-of-plane momentum."],
[733,769,78,16,"button00","Rescale k","Imaging and plots","ARPES","ButtonProc_renormcuts_k","arpes-button00-1217","buttonproc-renormcuts-k-miscellaneous-codes-ipf-680","Adjust momentum scaling across cuts."],
[813,769,78,16,"button01","θ to k","Imaging and plots","ARPES","ButtonProc_CVT2EK_pi_renorm","arpes-button01-1279","buttonproc-cvt2ek-pi-renorm-miscellaneous-codes-ipf-692","Convert emission angle to momentum."],
[733,789,78,16,"Normformap","Norm for map","Imaging and plots","ARPES","ButtonProc_Normdivide","arpes-normformap-1235","buttonproc-normdivide-miscellaneous-codes-ipf-2097","Normalize matrices before assembling a map."],
[813,789,78,16,"button116","CEM kz","Imaging and plots","ARPES","ButtonProc_CEM2DToKZ","arpes-button116-1238","buttonproc-cem2dtokz-miscellaneous-codes-ipf-1630","Convert a constant-energy map to out-of-plane momentum."],
[733,809,78,17,"MBEkly1","MBE_1MLTime","Imaging and plots","ARPES","ButtonProc_MBE1MLTime","arpes-mbekly1-1226","buttonproc-mbe1mltime-miscellaneous-codes-ipf-716","Estimate the deposition time for one monolayer."],
[813,809,78,17,"Normformap1","BKG remover","Imaging and plots","ARPES","ButtonProc_bkremover","arpes-normformap1-1241","buttonproc-bkremover-miscellaneous-codes-ipf-1399","Subtract a background from the selected data."],
[906,129,93,16,"SMap3","Temp convolve","Models","General Simu","ButtonProc_convolvetempc","general-simu-smap3-2159","buttonproc-convolvetempc-general-simu-ipf-1701","Apply thermal broadening to a spectrum."],
[1001,129,93,16,"SMap4","T-conv batch","Models","General Simu","ButtonProc_convallc","general-simu-smap4-2168","buttonproc-convallc-general-simu-ipf-1772","Apply thermal broadening to a batch of spectra."],
[906,154,93,16,"SMap5","TBG","Models","General Simu","ButtonProc_TBGsimu","general-simu-smap5-2252","buttonproc-tbgsimu-general-simu-ipf-1849","Simulate a twisted graphene bilayer."],
[1001,154,93,16,"SMap6","TTG","Models","General Simu","ButtonProc_TTGsimu","general-simu-smap6-2256","buttonproc-ttgsimu-general-simu-ipf-1983","Simulate a twisted graphene trilayer."],
[906,179,93,16,"SMap7","A(honeycomb)","Models","General Simu","ButtonProc_Honeycomb","general-simu-smap7-2260","buttonproc-honeycomb-general-simu-ipf-2266","Calculate the honeycomb lattice model."],
[1001,179,93,16,"SMap8","Moiré STM","Models","General Simu","ButtonProc_GenerateMoireSquareFastc","general-simu-smap8-2264","buttonproc-generatemoiresquarefastc-moire-stm-topography-simulator-ipf-107","Simulate the topograph and Fourier map of two rotated lattices."],
[906,205,93,16,"SMap9","RCSJ Model","Models","General Simu","ButtonProc_RCSJ","general-simu-smap9-2308","buttonproc-rcsj-modelingtunneling-ipf-632","Explore a resistively and capacitively shunted Josephson junction."],
[1001,205,93,16,"SMap0","P(E) Theory","Models","General Simu","ButtonProc_CalculateP0Ec","general-simu-smap0-2312","buttonproc-calculatep0ec-modelingtunneling-ipf-25","Open the P(E) junction model and examine the conductance spectrum."],
[906,255,188,16,"Map60cpr14","TBG Twist angle Map","Models","Triangle Lattice","ButtonProc_FFTTwistanglemap","triangle-lattice-map60cpr14-2069","buttonproc-ffttwistanglemap-triangle-lattice-graphene-like-ipf-19","Map local twist angles in twisted bilayer graphene."],
[906,279,188,16,"Map60cpr18","Moiré λ","Models","Triangle Lattice","ButtonProc_calculateMoireLc","triangle-lattice-map60cpr18-2133","buttonproc-calculatemoirelc-triangle-lattice-graphene-like-ipf-358","Calculate the moiré wavelength."],
[906,329,112,16,"Theo1","Cal. Matrix H(k)","Models","Modeling","ButtonProc_automatrixTC","modeling-theo1-1689","buttonproc-automatrixtc-matrixcalculation-ipf-79","Construct a symbolic or numerical Hamiltonian matrix."],
[1020,329,74,16,"Theo3","Plot A(k,ω)","Models","Modeling","ButtonProc_d3dsimu","modeling-theo3-2123","buttonproc-d3dsimu-smartdisplay-ipf-5269","Display slices of the simulated spectral function."],
[906,352,188,27,"Theo2","FeSC-A(ω,k)+LDOS+QPI Two bands TB","Models","Modeling","ButtonProc_QPISIMUNew","modeling-theo2-2114","buttonproc-qpisimunew-models-ipf-12744","Calculate the spectral function, local density of states and QPI in a two-band model."],
[906,385,188,16,"Map60cpr20","∆(1UC-FeSe)","Models","Modeling","ButtonProc_oneUCFeSegapsimu","modeling-map60cpr20-2141","buttonproc-oneucfesegapsimu-models-ipf-14180","Simulate a superconducting gap for monolayer FeSe."],
[906,407,188,16,"Jump1","Demo: Trace Slanted Jumping Line","Models","Modeling","ButtonProc_Demoautormjump2DPro","modeling-jump1-1756","buttonproc-demoautormjump2dpro-miscellaneous-codes-ipf-12347","Try tracing a slanted jump on a test image."],
[906,429,93,16,"Map17","MBS Split","Models","Modeling","ButtonProc_intereractionMBS","modeling-map17-1708","buttonproc-intereractionmbs-miscellaneous-codes-ipf-7519","Calculate the splitting of interacting Majorana bound states."],
[1001,429,93,16,"Map26","TB_Cprt","Models","Modeling","ButtonProc_tbmodel","modeling-map26-1720","buttonproc-tbmodel-models-ipf-795","Explore a tight-binding model for cuprates."],
[906,450,93,17,"Map49","TB_FeSC","Models","Modeling","ButtonProc_tbmodelIBSC","modeling-map49-1748","buttonproc-tbmodelibsc-models-ipf-874","Explore a tight-binding model for iron-based superconductors."],
[1001,450,93,17,"Map50","Fano","Models","Modeling","ButtonProc_fanoline","modeling-map50-1752","buttonproc-fanoline-models-ipf-761","Calculate a Fano line shape."],
[906,473,93,16,"Map09","Profile","Models","Modeling","ButtonProc_LFuModel","modeling-map09-1704","buttonproc-lfumodel-miscellaneous-codes-ipf-6619","Inspect the simulated spatial profile."],
[1001,473,93,16,"Map48","CdGM","Models","Modeling","ButtonProc_CdGMDirac","modeling-map48-1744","buttonproc-cdgmdirac-models-ipf-615","Simulate Caroli–de Gennes–Matricon vortex states."],
[906,495,102,16,"Map36","Band abinitio","Models","Modeling","ButtonProc_calculateband","modeling-map36-1736","buttonproc-calculateband-models-ipf-158","Calculate bands using the selected model parameters."],
[1010,495,41,16,"Map25","dSC","Models","Modeling","ButtonProc_dscgap","modeling-map25-1716","buttonproc-dscgap-models-ipf-654","Calculate the d-wave superconducting spectrum."],
[1052,495,42,16,"Map60cpr","CPR","Models","Modeling","ButtonProc_nonsinodal","modeling-map60cpr-1780","buttonproc-nonsinodal-models-ipf-944","Explore a nonsinusoidal current–phase relation."],
[906,517,37,16,"Map18","LL","Models","Modeling","ButtonProc_predictLL","modeling-map18-1712","buttonproc-predictll-models-ipf-4297","Predict Landau level energies."],
[945,517,55,16,"Map47","LL DOS","Models","Modeling","ButtonProc_LLDOS","modeling-map47-1740","buttonproc-lldos-models-ipf-4497","Calculate a Landau level density of states."],
[1002,517,92,16,"Map60cpr17","Stripe@FFT","Models","Modeling","ButtonProc_FFTstripesimulationc","modeling-map60cpr17-2129","buttonproc-fftstripesimulationc-models-ipf-13906","Simulate the Fourier signatures of stripe order."],
[906,539,188,16,"Map27","BCSVortex line","Models","Modeling","ButtonProc_Svortex","modeling-map27-1724","buttonproc-svortex-models-ipf-703","Simulate a line through a BCS vortex."],
[906,560,93,16,"Map29","Ind. S/Vortex","Models","Modeling","ButtonProc_S_Svortexindiv","modeling-map29-1732","buttonproc-s-svortexindiv-models-ipf-357","Calculate the individual superconducting vortex spectrum."],
[1001,560,93,16,"Map28","S/Vortex Ln","Models","Modeling","ButtonProc_S_Svortex","modeling-map28-1728","buttonproc-s-svortex-models-ipf-260","Calculate a superconducting vortex line profile."],
[906,582,93,16,"Map60cpr1","FeSC(M k.p)","Models","Modeling","ButtonProc_PRB_98_214503_n","modeling-map60cpr1-1772","buttonproc-prb-98-214503-n-models-ipf-1023","Run the iron-based k·p model near M."],
[1001,582,93,16,"Map60cpr2","FeSC(Γ k.p)","Models","Modeling","ButtonProc_fourbandkpFeSC","modeling-map60cpr2-1776","buttonproc-fourbandkpfesc-models-ipf-2338","Run the iron-based k·p model near Γ."],
[1043,611,51,15,"Map55","2D","Models","MZM Scaling","ButtonProc_Batchscalingoure","mzm-scaling-map55-1685","buttonproc-batchscalingoure-models-ipf-406","Map Majorana zero-mode scaling across tunneling conditions."],
[906,632,188,16,"Map54","Scal.+Poison","Models","MZM Scaling","ButtonProc_MZMscaling_poison","mzm-scaling-map54-1681","buttonproc-mzmscaling-poison-models-ipf-492","Explore Majorana zero-mode scaling with poisoning."],
[906,682,188,17,"Map60cpr5","Haldane Model","Models","Haldane Model","ButtonProc_HaldaneCons","haldane-model-map60cpr5-1760","buttonproc-haldanecons-models-ipf-3575","Explore the Haldane model interactively."],
[906,706,93,16,"Map60cpr3","A(k,ω)","Models","Haldane Model","ButtonProc_HaldaneA","haldane-model-map60cpr3-1764","buttonproc-haldanea-models-ipf-3259","Calculate the Haldane spectral function."],
[1001,706,93,16,"Map60cpr4","Ω(k)","Models","Haldane Model","ButtonProc_HaldaneBC","haldane-model-map60cpr4-1768","buttonproc-haldanebc-models-ipf-3357","Calculate the Berry curvature of the Haldane model."],
[906,775,104,16,"Map60cpr7","Qi-Hughes-Zhang","Models","Chiral Majorana mode","ButtonProc_QHZ","chiral-majorana-mode-map60cpr7-1794","buttonproc-qhz-models-ipf-5735","Explore the Qi–Hughes–Zhang model."],
[1012,775,82,16,"Map60cpr6","Qi-Wu-Zhang","Models","Chiral Majorana mode","ButtonProc_QWZCons","chiral-majorana-mode-map60cpr6-1790","buttonproc-qwzcons-models-ipf-5090","Explore the Qi–Wu–Zhang model."],
[906,803,48,16,"Map60cpr8","*(Slab)","Models","Chiral Majorana mode","ButtonProc_Solveedgestate_QHZc","chiral-majorana-mode-map60cpr8-1802","buttonproc-solveedgestate-qhzc-models-ipf-8736","Solve the Qi–Hughes–Zhang slab model for edge states."],
[956,803,52,16,"Map60cpr9","*(LDOS)","Models","Chiral Majorana mode","ButtonProc_QHZLDOSCall","chiral-majorana-mode-map60cpr9-1798","buttonproc-qhzldoscall-models-ipf-9195","Inspect the layer-resolved local density of states."],
[1009,803,85,16,"Map60cpr0","*(A[k,ω,L])","Models","Chiral Majorana mode","ButtonProc_QHZslabcutc","chiral-majorana-mode-map60cpr0-1806","buttonproc-qhzslabcutc-models-ipf-9719","Calculate a layer-resolved slab spectral function."],
[107.5,652,65,21,"tab-matrices","Matrices","Lower-left tabs","Tab selector","TabProc_main","matrices-tab","tabproc-main-pierre-s-template-ipf-2813","Smooth, rotate or resample a matrix, calculate derivatives and align spectra to a Fermi edge."],
[172.5,652,59,21,"tab-traces","Traces","Lower-left tabs","Tab selector","TabProc_main","traces-tab","tabproc-main-pierre-s-template-ipf-2813","Work with individual curves. Normalize a wave, copy traces from a graph or subtract a background."],
[231.5,652,61,21,"tab-pres-1","Pres. 1","Lower-left tabs","Tab selector","TabProc_main","pres-1-tab","tabproc-main-pierre-s-template-ipf-2813","Set axis labels, ticks and trace colors. Add a Fermi level marker or offset a group of curves."],
[292.5,652,31,21,"tab-2","2","Lower-left tabs","Tab selector","TabProc_main","2-tab","tabproc-main-pierre-s-template-ipf-2813","Adjust the matrix color scale. Capture an image from the front graph, then select a palette or set the display limits."],
[323.5,652,94,21,"tab-miscellaneous","Miscellaneous","Lower-left tabs","Tab selector","TabProc_main","miscellaneous-tab","tabproc-main-pierre-s-template-ipf-2813","Save and load waves, trace a dispersion, remove a background or recover values from a color image."],
[17,680,139,16,"button93","Peng's Curvature","Lower-left tabs","Matrices tab","ButtonProc_curv_Zhang","matrices-tab-button93-1187","buttonproc-curv-zhang-pierre-s-template-ipf-14758","Open the curvature panel to analyze EDCs, MDCs or the full 2D matrix.","tab-matrices"],
[159,681,62,16,"button36","Smooth","Lower-left tabs","Matrices tab","ButtonProc_smoothmat_k","matrices-tab-button36-842","buttonproc-smoothmat-k-pierre-s-template-ipf-837","Smooth a matrix vertically, horizontally or in both directions.","tab-matrices"],
[225,681,55,16,"button53","Sm_BS","Lower-left tabs","Matrices tab","ButtonProc_SmoothMat_k23","matrices-tab-button53-1268","buttonproc-smoothmat-k23-pierre-s-template-ipf-8150","Smooth a matrix vertically and then horizontally using the same box width and pass count.","tab-matrices"],
[287,681,53,16,"button8","Cb all","Lower-left tabs","Matrices tab","ButtonProc_combineall","matrices-tab-button8-765","buttonproc-combineall-pierre-s-template-ipf-1027","Average all spectra across the x axis and plot the resulting wave.","tab-matrices"],
[363,681,85,16,"button4","Equiv. mat","Lower-left tabs","Matrices tab","ButtonProc_trans2equiv_mat","matrices-tab-button4-1031","buttonproc-trans2equiv-mat-pierre-s-template-ipf-867","Resample a matrix in place to match the grid of a reference matrix.","tab-matrices"],
[472,681,28,16,"buttonhelptools1","?","Lower-left tabs","Matrices tab","Button_Help_tab_matrices","matrices-tab-buttonhelptools1-1016","button-help-tab-matrices-pierre-s-template-ipf-10713","Open the Matrices help window in Igor.","tab-matrices"],
[17,703,115,16,"button21","2nd derivative","Lower-left tabs","Matrices tab","ButtonProc_derivmat","matrices-tab-button21-794","buttonproc-derivmat-pierre-s-template-ipf-1046","Smooth the matrix and calculate vertical, horizontal or mixed second derivatives.","tab-matrices"],
[139,704,74,16,"button2001","0 to NaN","Lower-left tabs","Matrices tab","ButtonProc_zeronan","matrices-tab-button2001-833","buttonproc-zeronan-pierre-s-template-ipf-1082","Replace zero values in the matrix with NaN.","tab-matrices"],
[229,704,79,16,"button7","Cb krange","Lower-left tabs","Matrices tab","ButtonProc_comb_krange","matrices-tab-button7-762","buttonproc-comb-krange-pierre-s-template-ipf-1021","Average spectra over a momentum interval defined by its center and full width.","tab-matrices"],
[363,723,115,16,"button31","New-stepsize","Lower-left tabs","Matrices tab","ButtonProc_new_step","matrices-tab-button31-830","buttonproc-new-step-pierre-s-template-ipf-1316","Resample the matrix at a new vertical or horizontal step size.","tab-matrices"],
[17,725,103,16,"button23","Rotate image","Lower-left tabs","Matrices tab","ButtonProc_rot2d_pi","matrices-tab-button23-800","buttonproc-rot2d-pi-pierre-s-template-ipf-1003","Rotate the image clockwise by a specified angle about a chosen pivot.","tab-matrices"],
[139,727,74,16,"button20","NaN to 0","Lower-left tabs","Matrices tab","ButtonProc_nan0","matrices-tab-button20-791","buttonproc-nan0-pierre-s-template-ipf-1076","Replace NaN values in the matrix with zero.","tab-matrices"],
[229,727,79,16,"button6","Cb range","Lower-left tabs","Matrices tab","ButtonProc_combine_range","matrices-tab-button6-759","buttonproc-combine-range-pierre-s-template-ipf-1009","Average spectra between two x coordinates and save the result as a named wave.","tab-matrices"],
[349,747,68,16,"button16","E-comb","Lower-left tabs","Matrices tab","ButtonProc_new_eres_pi","matrices-tab-button16-777","buttonproc-new-eres-pi-pierre-s-template-ipf-1052","Average adjacent energy steps into wider bins, with the option to replace the original matrix.","tab-matrices"],
[427,747,68,16,"button17","M-comb","Lower-left tabs","Matrices tab","ButtonProc_new_kres_pi","matrices-tab-button17-780","buttonproc-new-kres-pi-pierre-s-template-ipf-1058","Average adjacent momentum steps into wider bins, with the option to replace the original matrix.","tab-matrices"],
[17,748,59,16,"button19","(mat)^n","Lower-left tabs","Matrices tab","ButtonProc_mat_n_pi","matrices-tab-button19-787","buttonproc-mat-n-pi-pierre-s-template-ipf-1070","Raise each matrix value to a chosen power and display the result.","tab-matrices"],
[78,748,59,16,"button18","Ln(mat)","Lower-left tabs","Matrices tab","ButtonProc_ln_mat_pi","matrices-tab-button18-783","buttonproc-ln-mat-pi-pierre-s-template-ipf-1088","Take the natural logarithm of each matrix value and display the result.","tab-matrices"],
[140,748,92,16,"button43","NaN0mat3d","Lower-left tabs","Matrices tab","ButtonProc_NaN0mat3d","matrices-tab-button43-858","buttonproc-nan0mat3d-pierre-s-template-ipf-789","In mat3d, set each spectrum to zero if its first value is NaN.","tab-matrices"],
[234,748,102,16,"button89","CutNaNedges","Lower-left tabs","Matrices tab","ButtonProcCutNaNedges","matrices-tab-button89-1174","buttonproccutnanedges-pierre-s-template-ipf-2456","Trim rows and columns of NaNs from the outer edges of the matrix in place.","tab-matrices"],
[17,772,103,16,"button41","Norm matrix","Lower-left tabs","Matrices tab","ButtonProc_normcut","matrices-tab-button41-975","buttonproc-normcut-pierre-s-template-ipf-1094","Divide each spectrum in the matrix by its mean over a specified index range.","tab-matrices"],
[123,772,62,16,"button42","Fermi P","Lower-left tabs","Matrices tab","ButtonProc_get_fermi_profile","matrices-tab-button42-978","buttonproc-get-fermi-profile-pierre-s-template-ipf-885","Trace the Fermi edge across the matrix within the energy range marked by cursors A and B.","tab-matrices"],
[189,772,62,16,"button91","Fix FP 1","Lower-left tabs","Matrices tab","Button_adjust_to_fp","matrices-tab-button91-1181","button-adjust-to-fp-pierre-s-template-ipf-609","Align one matrix to a chosen Fermi level using a measured Fermi profile.","tab-matrices"],
[254,772,27,16,"button92","All","Lower-left tabs","Matrices tab","Button_adjust_all_to_fp","matrices-tab-button92-1184","button-adjust-all-to-fp-pierre-s-template-ipf-615","Apply the same Fermi profile correction to a range of numbered data matrices.","tab-matrices"],
[391,793,79,16,"button72","ShiftNsym","Lower-left tabs","Matrices tab","ButtonProc_shiftNsym","matrices-tab-button72-1074","buttonproc-shiftnsym-pierre-s-template-ipf-1015","Shift the chosen Fermi level to zero and symmetrize each energy distribution curve.","tab-matrices"],
[17,796,97,16,"button50","Divide by FD","Lower-left tabs","Matrices tab","ButtonProc_dividematrixbyfermi","matrices-tab-button50-990","buttonproc-dividematrixbyfermi-pierre-s-template-ipf-1334","Divide the matrix by a Fermi–Dirac distribution using convolution or an effective temperature.","tab-matrices"],
[120,796,56,16,"button51","Keep +","Lower-left tabs","Matrices tab","ButtonProc_keep_positive","matrices-tab-button51-993","buttonproc-keep-positive-pierre-s-template-ipf-1310","Replace negative matrix values with NaN or zero.","tab-matrices"],
[181,796,56,16,"button52","Keep -","Lower-left tabs","Matrices tab","ButtonProc_keep_negative","matrices-tab-button52-996","buttonproc-keep-negative-pierre-s-template-ipf-1304","Replace positive matrix values with NaN or zero.","tab-matrices"],
[244,796,142,16,"button48","Symmetrize EDC mat","Lower-left tabs","Matrices tab","ButtonProc_sym_edc_matrix","matrices-tab-button48-984","buttonproc-sym-edc-matrix-pierre-s-template-ipf-1346","Symmetrize each energy distribution curve about zero energy and display the new matrix.","tab-matrices"],
[469,682,27,16,"buttonhelptools2","?","Lower-left tabs","Traces tab","Button_help_tab_traces","traces-tab-buttonhelptools2-1021","button-help-tab-traces-pierre-s-template-ipf-10407","Open the Traces help window in Igor.","tab-traces"],
[14,686,68,16,"but_sym_edc","Sym EDC","Lower-left tabs","Traces tab","ButtonProc_sym_one_edc","traces-tab-but-sym-edc-871","buttonproc-sym-one-edc-pierre-s-template-ipf-879","Symmetrize one energy distribution curve about a specified Fermi level.","tab-traces"],
[86,686,79,16,"button34","Normwave","Lower-left tabs","Traces tab","ButtonProc_normwave","traces-tab-button34-839","buttonproc-normwave-pierre-s-template-ipf-1100","Divide a wave by its mean over the selected x range.","tab-traces"],
[170,686,115,16,"button_copy_traces","Copy all traces","Lower-left tabs","Traces tab","ButtonProc_Copytraces","traces-tab-button-copy-traces-877","buttonproc-copytraces-pierre-s-template-ipf-741","Duplicate all traces from the front graph with a chosen name prefix and plot them in a new graph.","tab-traces"],
[289,686,57,16,"button47","Rotate","Lower-left tabs","Traces tab","ButtonProc_rot_vector","traces-tab-button47-981","buttonproc-rot-vector-pierre-s-template-ipf-1298","Rotate the trace coordinates counterclockwise about a chosen pivot, updating the waves in place.","tab-traces"],
[349,686,103,16,"button49","Divide by FD","Lower-left tabs","Traces tab","ButtonProc_dividewavebyfermi","traces-tab-button49-987","buttonproc-dividewavebyfermi-pierre-s-template-ipf-1340","Divide one wave by a Fermi–Dirac distribution using convolution or an effective temperature.","tab-traces"],
[14,711,154,16,"button58","Background remover","Lower-left tabs","Traces tab","ButtonProc_openbkgndremover","traces-tab-button58-1005","buttonproc-openbkgndremover-pierre-s-template-ipf-579","Open the background remover to mark background points and subtract a baseline from a trace.","tab-traces"],
[174,711,131,16,"button59","Equivalent waves","Lower-left tabs","Traces tab","ButtonProc_trans2equiv_waves","traces-tab-button59-1008","buttonproc-trans2equiv-waves-pierre-s-template-ipf-861","Resample a wave in place to match the x scale and point count of a reference wave.","tab-traces"],
[15,736,108,16,"button94","E-Resolution","Lower-left tabs","Traces tab","ButtonProc_findEres","traces-tab-button94-1192","buttonproc-finderes-pierre-s-template-ipf-8928","Estimate the energy resolution by fitting a Fermi edge at the specified temperature.","tab-traces"],
[211,697,139,20,"edccolorset","Trace color table","Lower-left tabs","Pres. 1 tab","PopMenuProc_1","pres-1-tab-edccolorset-919","popmenuproc-1-pierre-s-template-ipf-640","Choose an Igor color table for the traces. Apply it with the upper Color button.","tab-pres-1"],
[356,698,48,16,"coloredcnow","Color","Lower-left tabs","Pres. 1 tab","ButtonProc_color_edc","pres-1-tab-coloredcnow-913","buttonproc-color-edc-pierre-s-template-ipf-747","Apply the selected Igor color table across the traces in the front graph.","tab-pres-1"],
[114,699,80,16,"buttonintke","Int. vs KE","Lower-left tabs","Pres. 1 tab","ButtonProc_legend_int_vs_KE","pres-1-tab-buttonintke-931","buttonproc-legend-int-vs-ke-pierre-s-template-ipf-14806","Label the axes for intensity in arbitrary units versus kinetic energy in eV.","tab-pres-1"],
[22,701,79,16,"buttonintbe","Int. vs BE","Lower-left tabs","Pres. 1 tab","ButtonProc_legend_int_vs_BE","pres-1-tab-buttonintbe-928","buttonproc-legend-int-vs-be-pierre-s-template-ipf-14797","Label the axes for intensity versus energy in eV relative to the Fermi level.","tab-pres-1"],
[410,707,77,20,"inversecoloredc","Normal / inverse","Lower-left tabs","Pres. 1 tab","PopMenuProc_2","pres-1-tab-inversecoloredc-916","popmenuproc-2-pierre-s-template-ipf-631","Use the normal or reversed palette order the next time you color the traces.","tab-pres-1"],
[211,719,139,20,"popuptest","Custom trace palette","Lower-left tabs","Pres. 1 tab","PopMenuProc_more2","pres-1-tab-popuptest-1563","popmenuproc-more2-smartdisplay-ipf-958","Choose a custom palette for the traces. Apply it with the lower Color button.","tab-pres-1"],
[357,719,48,16,"C","Color","Lower-left tabs","Pres. 1 tab","ButtonProc_color_edc_more2","pres-1-tab-c-1566","buttonproc-color-edc-more2-smartdisplay-ipf-966","Apply the selected custom palette across the traces in the front graph.","tab-pres-1"],
[22,721,79,16,"buttonbeangle","BE vs θ","Lower-left tabs","Pres. 1 tab","ButtonProc_legend_BE_vs_angle","pres-1-tab-buttonbeangle-934","buttonproc-legend-be-vs-angle-pierre-s-template-ipf-14815","Label the axes for energy relative to the Fermi level in eV versus angle in degrees.","tab-pres-1"],
[114,721,80,16,"buttonKEangle","KE vs θ","Lower-left tabs","Pres. 1 tab","ButtonProc_legend_KE_vs_angle","pres-1-tab-buttonkeangle-937","buttonproc-legend-ke-vs-angle-pierre-s-template-ipf-14824","Label the axes for kinetic energy in eV versus angle in degrees.","tab-pres-1"],
[214,740,231,17,"setvarsetciu1","Trace color table number","Lower-left tabs","Pres. 1 tab","SetVarProc_colormatmorevvline","pres-1-tab-setvarsetciu1-1627","setvarproc-colormatmorevvline-smartdisplay-ipf-1020","Enter a color table number to recolor the traces and show the palette name.","tab-pres-1"],
[22,743,172,15,"buttonBEvsmom_pi","BE vs Momentum (π/a)","Lower-left tabs","Pres. 1 tab","ButtonProc_legendBEvsmompia","pres-1-tab-buttonbevsmom-pi-940","buttonproc-legendbevsmompia-pierre-s-template-ipf-14833","Label the axes for energy relative to the Fermi level in eV versus momentum in units of π/a.","tab-pres-1"],
[23,762,172,15,"buttonBEvsmom_pi1","BE vs Momentum (Å⁻¹)","Lower-left tabs","Pres. 1 tab","ButtonProc_legendBEvsmomang","pres-1-tab-buttonbevsmom-pi1-945","buttonproc-legendbevsmomang-pierre-s-template-ipf-14842","Label the axes for energy relative to the Fermi level in eV versus momentum in inverse ångströms.","tab-pres-1"],
[23,780,130,20,"popupthicks_inout","Tick direction","Lower-left tabs","Pres. 1 tab","PopMenuProc_6","pres-1-tab-popupthicks-inout-957","popmenuproc-6-pierre-s-template-ipf-1358","Point the graph’s tick marks inward or outward.","tab-pres-1"],
[211,787,114,16,"buttonEFimage","EF line (image)","Lower-left tabs","Pres. 1 tab","ButtonProc_put_fermi_image","pres-1-tab-buttonefimage-910","buttonproc-put-fermi-image-pierre-s-template-ipf-807","Draw a horizontal line at the specified Fermi energy across the image.","tab-pres-1"],
[326,787,103,16,"buttonefedc","EF line (EDC)","Lower-left tabs","Pres. 1 tab","ButtonProc_put_fermi_edc","pres-1-tab-buttonefedc-907","buttonproc-put-fermi-edc-pierre-s-template-ipf-801","Draw a vertical line of the chosen height at the specified Fermi energy on an EDC plot.","tab-pres-1"],
[431,787,74,16,"button14","ConstOff","Lower-left tabs","Pres. 1 tab","ButtonProc_ConstOffset","pres-1-tab-button14-747","buttonproc-constoffset-pierre-s-template-ipf-1250","Apply a fixed vertical offset between successive traces or groups of traces.","tab-pres-1"],
[23,803,105,20,"mirror_onoff","Mirror axes","Lower-left tabs","Pres. 1 tab","PopMenuProc_mirroronoff","pres-1-tab-mirror-onoff-954","popmenuproc-mirroronoff-pierre-s-template-ipf-1370","Show or hide mirrored axes on the opposite sides of the graph.","tab-pres-1"],
[134,805,63,16,"button90","Auto axes","Lower-left tabs","Pres. 1 tab","Button_set_auto_axis","pres-1-tab-button90-1178","button-set-auto-axis-pierre-s-template-ipf-10010","Restore automatic scaling for the left and bottom axes.","tab-pres-1"],
[195,684,69,17,"setvargrnum1","σ","Lower-left tabs","2 tab","SetVarProc_changeds","2-tab-setvargrnum1-1559","setvarproc-changeds-smartdisplay-ipf-663","Set the color range in standard deviations around the fitted center of the image histogram.","tab-2"],
[269,684,230,17,"setvarsetciu","Color table number","Lower-left tabs","2 tab","SetVarProc_colormatmorevv","2-tab-setvarsetciu-1622","setvarproc-colormatmorevv-smartdisplay-ipf-1159","Enter a color table number to recolor the captured image and show the palette name.","tab-2"],
[140,703,229,20,"popupmatcolor","Color table","Lower-left tabs","2 tab","PopMenuProc_colormat","2-tab-popupmatcolor-1118","popmenuproc-colormat-pierre-s-template-ipf-13001","Apply an Igor color table to the captured image.","tab-2"],
[375,703,89,20,"popupinvmatcolor","Normal / inverse","Lower-left tabs","2 tab","PopMenuProc_colormatinv","2-tab-popupinvmatcolor-1121","popmenuproc-colormatinv-pierre-s-template-ipf-13025","Switch the captured image between normal and reversed color order.","tab-2"],
[22,705,60,17,"button74","Capture","Lower-left tabs","2 tab","ButtonProc_Capturename","2-tab-button74-1080","buttonproc-capturename-pierre-s-template-ipf-783","Read the selected image’s color table and display limits from the front graph.","tab-2"],
[83,705,50,17,"setvargrnum","# · Image index","Lower-left tabs","2 tab","","2-tab-setvargrnum-1084","","Choose which image Capture reads from the front graph. The first image is 0.","tab-2"],
[140,725,242,20,"popuptest1","Palette","Lower-left tabs","2 tab","PopMenuProc_colormatmore2","2-tab-popuptest1-1569","popmenuproc-colormatmore2-smartdisplay-ipf-1132","Apply a custom palette to the captured image.","tab-2"],
[23,726,60,16,"buttoncg","Cap#G*","Lower-left tabs","2 tab","ButtonProc_Capturename_child","2-tab-buttoncg-2119","buttonproc-capturename-child-smartdisplay-ipf-5562","Read the image and its color limits from a child graph.","tab-2"],
[93,726,37,16,"button96","FFT","Lower-left tabs","2 tab","ButtonProc_colorFFT","2-tab-button96-1556","buttonproc-colorfft-smartdisplay-ipf-695","Apply the inverted VioletOrangeYellow color table and FFT display limits to the active image.","tab-2"],
[386,727,75,16,"b98","Cycle Color","Lower-left tabs","2 tab","ButtonProc_cyclecolorwavec","2-tab-b98-2106","buttonproc-cyclecolorwavec-smartdisplay-ipf-5195","Repeat a chosen color table across the image’s value range for the specified number of cycles.","tab-2"],
[458,749,20,14,"button_a_up","A","Lower-left tabs","2 tab","Button_image_auto_up","2-tab-button-a-up-1097","button-image-auto-up-pierre-s-template-ipf-12860","Set the upper color limit automatically.","tab-2"],
[479,749,20,14,"button_0_up","0","Lower-left tabs","2 tab","Button_image_0_up","2-tab-button-0-up-1105","button-image-0-up-pierre-s-template-ipf-12945","Set the upper color limit to zero.","tab-2"],
[22,751,431,24,"topimagetop","Upper limit","Lower-left tabs","2 tab","SliderProc_topmax","2-tab-topimagetop-1088","sliderproc-topmax-pierre-s-template-ipf-12808","Adjust the upper color limit while keeping the lower limit fixed.","tab-2"],
[458,772,39,16,"button_a_both","Auto","Lower-left tabs","2 tab","Button_image_auto_both","2-tab-button-a-both-1113","button-image-auto-both-pierre-s-template-ipf-12888","Set both color limits automatically.","tab-2"],
[458,795,20,14,"button_a_down","A","Lower-left tabs","2 tab","Button_image_auto_down","2-tab-button-a-down-1101","button-image-auto-down-pierre-s-template-ipf-12917","Set the lower color limit automatically.","tab-2"],
[479,795,20,14,"button_0_down","0","Lower-left tabs","2 tab","Button_image_0_down","2-tab-button-0-down-1109","button-image-0-down-pierre-s-template-ipf-12973","Set the lower color limit to zero.","tab-2"],
[22,797,431,17,"topimagebot","Lower limit","Lower-left tabs","2 tab","SliderProc_topmin","2-tab-topimagebot-1093","sliderproc-topmin-pierre-s-template-ipf-12834","Adjust the lower color limit while keeping the upper limit fixed.","tab-2"],
[466,680,28,16,"buttonhelptools4","?","Lower-left tabs","Miscellaneous tab","Button_Help_tab_Misc","miscellaneous-tab-buttonhelptools4-1026","button-help-tab-misc-pierre-s-template-ipf-10087","Open the Miscellaneous help window in Igor.","tab-miscellaneous"],
[390,699,79,16,"button37","Give area","Lower-left tabs","Miscellaneous tab","ButtonProc_give_area","miscellaneous-tab-button37-846","buttonproc-give-area-pierre-s-template-ipf-855","Estimate the area enclosed by x and y waves on a grid, closing the curve if needed.","tab-miscellaneous"],
[233,703,28,16,"button38","V-","Lower-left tabs","Miscellaneous tab","ButtonProc_finddispersion_min","miscellaneous-tab-button38-849","buttonproc-finddispersion-min-pierre-s-template-ipf-813","Trace the positions of minima along vertical cuts in the region between cursors A and B.","tab-miscellaneous"],
[266,703,27,16,"button39","H-","Lower-left tabs","Miscellaneous tab","ButtonProc_finddispersionHD_min","miscellaneous-tab-button39-852","buttonproc-finddispersionhd-min-pierre-s-template-ipf-819","Trace the positions of minima along horizontal cuts in the region between cursors A and B.","tab-miscellaneous"],
[305,703,28,16,"button55","V+","Lower-left tabs","Miscellaneous tab","ButtonProc_finddispersion_plus","miscellaneous-tab-button55-999","buttonproc-finddispersion-plus-pierre-s-template-ipf-825","Trace the positions of maxima along vertical cuts in the region between cursors A and B.","tab-miscellaneous"],
[337,703,28,16,"button56","H+","Lower-left tabs","Miscellaneous tab","ButtonProc_finddispersionHDplus","miscellaneous-tab-button56-1002","buttonproc-finddispersionhdplus-pierre-s-template-ipf-831","Trace the positions of maxima along horizontal cuts in the region between cursors A and B.","tab-miscellaneous"],
[22,704,85,16,"button12","File 2 wave","Lower-left tabs","Miscellaneous tab","ButtonProc_file2wave","miscellaneous-tab-button12-768","buttonproc-file2wave-pierre-s-template-ipf-28583","Load a named .ibw file from the experiment’s home folder, replacing any wave of the same name.","tab-miscellaneous"],
[114,704,93,16,"button13","Wave 2 file","Lower-left tabs","Miscellaneous tab","ButtonProc_wave2file","miscellaneous-tab-button13-771","buttonproc-wave2file-pierre-s-template-ipf-28571","Save the wave as an .ibw file in the experiment’s home folder, then remove it from memory.","tab-miscellaneous"],
[391,723,79,16,"button95","AVG_tool","Lower-left tabs","Miscellaneous tab","ButtonProcAVG_tool","miscellaneous-tab-button95-1196","buttonprocavg-tool-pierre-s-template-ipf-13592","Open the averaging tool to measure values inside or outside a circular image region.","tab-miscellaneous"],
[231,724,93,16,"button40","Bands table","Lower-left tabs","Miscellaneous tab","ButtonProc_showpntreader","miscellaneous-tab-button40-855","buttonproc-showpntreader-pierre-s-template-ipf-649","Open Point Reader to record band coordinates and edit the point table.","tab-miscellaneous"],
[22,728,138,17,"button15","Wave2file (no kill)","Lower-left tabs","Miscellaneous tab","ButtonProc_wave2filenokill","miscellaneous-tab-button15-774","buttonproc-wave2filenokill-pierre-s-template-ipf-28577","Save the wave as an .ibw file in the experiment’s home folder and keep it in memory.","tab-miscellaneous"],
[31,775,57,16,"but_rm_simpleedc","EDC","Lower-left tabs","Miscellaneous tab","ButtonProc_Rm_simplebgnd_edc","miscellaneous-tab-but-rm-simpleedc-865","buttonproc-rm-simplebgnd-edc-pierre-s-template-ipf-891","Subtract a flat or linear background from a single energy distribution curve.","tab-miscellaneous"],
[100,775,57,16,"but_rm_mat","Matrix","Lower-left tabs","Miscellaneous tab","ButtonProc_Rm_simplebgnd_mat","miscellaneous-tab-but-rm-mat-868","buttonproc-rm-simplebgnd-mat-pierre-s-template-ipf-903","Subtract a flat or linear background from each spectrum in the matrix.","tab-miscellaneous"],
[237,775,33,16,"button10","Flip","Lower-left tabs","Miscellaneous tab","ButtonProc_FlipRGBimage","miscellaneous-tab-button10-1034","buttonproc-fliprgbimage-pierre-s-template-ipf-687","Flip the RGB image vertically in place.","tab-miscellaneous"],
[273,775,92,16,"button60","Image2RGB","Lower-left tabs","Miscellaneous tab","ButtonProc_RGBimagetoRGB","miscellaneous-tab-button60-1037","buttonproc-rgbimagetorgb-pierre-s-template-ipf-693","Split an RGB image into separate red, green and blue matrices.","tab-miscellaneous"],
[373,775,62,16,"button61","RGB2Int","Lower-left tabs","Miscellaneous tab","ButtonProc_RGBimagetoIntensity","miscellaneous-tab-button61-1040","buttonproc-rgbimagetointensity-pierre-s-template-ipf-699","Estimate intensities from 0 to 1 by matching RGB pixels to an Igor color table.","tab-miscellaneous"],
[238,798,197,16,"button73","Extract Image Data From Paper","Lower-left tabs","Miscellaneous tab","ButtonProc_RGBimagetoIntensity2","miscellaneous-tab-button73-1632","buttonproc-rgbimagetointensity2-pierre-s-template-ipf-7060","Estimate data values from a figure’s RGB pixels using a supplied color table and color bar limits.","tab-miscellaneous"]
];
  host.innerHTML = `
    <div class="pm-tools">
      <div class="pm-query">
        <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><circle cx="10" cy="10" r="7"/><path d="m15 15 6 6"/></svg>
        <input id="pm-find" type="search" autocomplete="off" spellcheck="false" placeholder="Find a control, task or callback" aria-label="Find a control, task or callback" role="combobox" aria-autocomplete="list" aria-expanded="false" aria-controls="pm-results">
        <div id="pm-results" hidden role="listbox" aria-label="Matching controls"></div>
      </div>
      <div class="pm-zoom" role="group" aria-label="Magnification">
        <button type="button" aria-label="Zoom out">−</button><button type="button" title="Show the entire panel">Fit</button><button type="button" aria-label="Zoom in">+</button>
      </div>
    </div>
    <div class="pm-grid">
      <div class="pm-frame" tabindex="-1">
        <div class="pm-stage" role="group" aria-label="Main panel. Use arrow keys to move between controls.">
          <img width="2208" height="1716" src="assets/rqscope_main.png" alt="rqScope main panel with six work areas and five tabs at the lower left" draggable="false">
          <div class="pm-tabs" role="tablist" aria-label="Lower-left tabs"></div>
        </div>
      </div>
      <div class="pm-inspector">
        <div class="pm-detail" aria-live="polite" aria-atomic="true">
          <div class="pm-path"></div>
          <div class="pm-title"></div>
          <div class="pm-desc"></div>
          <div class="pm-id"></div>
          <a class="pm-action"></a>
          <a class="pm-link">Open in panel guide →</a>
        </div>
        <div class="pm-guide">Search across all five tabs or select a control on the panel. Use + to zoom, scroll to pan and the arrow keys to move between controls.</div>
      </div>
    </div>`;
  const $ = s => host.querySelector(s);
  const q = $('#pm-find'), list = $('#pm-results'), frame = $('.pm-frame'), stage = $('.pm-stage');
  const [less,fit,more] = host.querySelectorAll('.pm-zoom button');
  const norm = t => t.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'').replace(/[_.\s\/()–-]+/g,'');
  // The default "2" page is part of the main screenshot. The other four
  // screenshots cover only the tab area. All hit boxes use the same origin.
  const tabs = new Map();
  const sheet = [4,648,518,184];
  const place = (el, [x,y,w,h], [ox,oy,width,height]=[0,0,1104,858]) => {
    el.style.cssText = `left:${100*(x-ox)/width}%;top:${100*(y-oy)/height}%;width:${100*w/width}%;height:${100*h/height}%`;
  };
  const entries = rows.map(([x,y,w,h,id,title,col,group,fn,panel,book,desc,owner]) => {
    const b = document.createElement('button');
    b.type = 'button'; b.className='pm-key'; b.tabIndex=-1;
    place(b, [x,y,w,h], owner ? sheet : undefined);
    const isTab = group==='Tab selector';
    b.title = isTab ? title + ' · ' + desc : title + ' · ' + group + ' · ' + id;
    b.setAttribute('aria-label', isTab ? title : b.title);
    const entry = {x:x+w/2,y:y+h/2,b,id,title,col,group,fn,panel,book,desc,isTab,owner,
      label:norm(title), key:norm([title,id,col,group,fn,desc].join(' '))};
    if (isTab) {
      const pane = document.createElement('div');
      place(pane, sheet);
      pane.id = 'pm-page-' + id;
      pane.setAttribute('role','tabpanel');
      pane.hidden = true;
      b.id = 'pm-' + id;
      b.setAttribute('role','tab');
      b.setAttribute('aria-controls',pane.id);
      pane.setAttribute('aria-labelledby',b.id);
      if (id!=='tab-2') {
        const img = document.createElement('img');
        img.src = 'assets/'+id+'.png';
        img.alt = ''; img.draggable = false;
        pane.append(img);
      }
      $('.pm-tabs').append(b);
      stage.append(pane);
      tabs.set(id,{entry,pane});
    } else {
      b.setAttribute('aria-pressed','false');
      (owner ? tabs.get(owner).pane : stage).append(b);
    }
    b.addEventListener('click', () => select(entry,false));
    return entry;
  });
  const start = entries.find(e => e.id==='Map88');
  const byHash = () => {
    const id=location.hash.substring(1).toLowerCase();
    if(id==='tab_matrices') return tabs.get('tab-2').entry;
    return entries.find(e => e.id.toLowerCase()===id);
  };
  let active, currentTab, scale = 1, matches = [], pos = 0;
  function showTab(id) {
    if (id===currentTab) return;
    currentTab=id;
    for (const [key,{entry,pane}] of tabs) {
      pane.hidden=key!==id;
      entry.b.setAttribute('aria-selected',String(key===id));
      entry.b.tabIndex=key===id ? 0 : -1;
    }
  }
  const center = () => {
    if (!active) return;
    frame.scrollLeft = stage.offsetWidth*active.x/1104 - frame.clientWidth/2;
    frame.scrollTop = stage.offsetHeight*active.y/858 - frame.clientHeight/2;
  };
  function resize(n) {
    q.placeholder=frame.clientWidth<370?'Find a control':'Find a control, task or callback';
    scale = Math.max(1,Math.min(n, Math.max(2,2208/frame.clientWidth)));
    stage.style.width = scale*100+'%';
    frame.classList.toggle('pm-fit',scale===1);
    less.disabled = scale<=1; more.disabled = stage.offsetWidth>=2207;
    center();
  }
  function select(e, move=true, update=true) {
    closeList();
    if (active && !active.isTab) { active.b.tabIndex=-1; active.b.setAttribute('aria-pressed','false'); }
    showTab(e.isTab ? e.id : e.owner || currentTab || 'tab-2');
    active = e;
    if (!e.isTab) { e.b.tabIndex=0; e.b.setAttribute('aria-pressed','true'); }
    $('.pm-path').textContent = e.col+'  /  '+e.group;
    $('.pm-title').textContent=e.title;
    $('.pm-desc').textContent=e.desc;
    $('.pm-id').textContent='Control  ·  '+(e.isTab?'tab_matrices':e.id);
    const action=$('.pm-action');
    action.hidden=!e.fn;
    action.textContent=e.fn ? e.fn+'()' : '';
    if(e.fn) action.href='FUNCTION_BOOK.html#'+e.book;
    else action.removeAttribute('href');
    $('.pm-link').href='PANEL_GUIDE.html#'+e.panel;
    if (move) center();
    if (e.isTab) {
      // Reveal the controls when the tab strip is near the bottom of the frame.
      const unit=stage.offsetHeight/858;
      frame.scrollTop=Math.max(frame.scrollTop, Math.min(sheet[1]*unit,
        (sheet[1]+sheet[3])*unit-frame.clientHeight));
    }
    if (update) {
      try { history.replaceState(history.state,'','#'+e.id); } catch (_) {}
    }
  }
  stage.addEventListener('keydown',ev=>{
    if (ev.altKey || ev.ctrlKey || ev.metaKey) return;
    const from=entries.find(e=>e.b===ev.target);
    if (!from) return;
    if (from.isTab && ['ArrowLeft','ArrowRight','Home','End'].includes(ev.key)) {
      ev.preventDefault(); ev.stopPropagation();
      const keys=Array.from(tabs.keys()), i=keys.indexOf(from.id);
      const next=ev.key==='Home' ? 0 : ev.key==='End' ? keys.length-1 :
        (i+keys.length+(ev.key==='ArrowRight'?1:-1))%keys.length;
      const tab=tabs.get(keys[next]).entry;
      select(tab); tab.b.focus({preventScroll:true});
      return;
    }
    const vector = {ArrowDown:[0,1], ArrowUp:[0,-1], ArrowLeft:[-1,0], ArrowRight:[1,0]}[ev.key];
    if (!vector) return;
    ev.preventDefault(); ev.stopPropagation();
    let score=Infinity, picked;
    for (const e of entries) {
      if (e.owner && e.owner!==currentTab) continue;
      const x=e.x-from.x, y=e.y-from.y;
      const forward=x*vector[0]+y*vector[1], drift=Math.abs(x*vector[1]-y*vector[0]);
      if(forward<5) continue;
      const distance=forward+drift*(vector[0]?4:1.1);
      if(distance<score){score=distance; picked=e;}
    }
    if (picked) { select(picked); picked.b.focus({preventScroll:true}); }
  });
  less.onclick=()=>resize(scale/1.5);
  more.onclick=()=>resize(scale*1.5);
  fit.onclick=()=>resize(1);
  function closeList() {
    list.hidden=true;
    q.setAttribute('aria-expanded','false');
    q.removeAttribute('aria-activedescendant');
  }
  function highlight(i) {
    if (!matches.length) return;
    const els=list.children;
    if (els[pos]) els[pos].setAttribute('aria-selected','false');
    pos=(i+matches.length)%matches.length;
    const item=els[pos];
    item.setAttribute('aria-selected','true'); q.setAttribute('aria-activedescendant',item.id);
    if (item.offsetTop<list.scrollTop) list.scrollTop=item.offsetTop;
    else if(item.offsetTop+item.offsetHeight>list.scrollTop+list.clientHeight)
      list.scrollTop=item.offsetTop+item.offsetHeight-list.clientHeight;
  }
  function choose(i) {
    q.value=''; select(matches[i]); active.b.focus({preventScroll:true});
  }
  function showList() {
    const text=q.value.trim(), words=text.split(/\s+/).map(norm).filter(Boolean), term=norm(text);
    const rank=e=>e.id.toLowerCase()===text.toLowerCase()?-1:e.title.toLowerCase()===text.toLowerCase()?0:e.label===term?1:e.label.startsWith(term)?2:e.label.includes(term)?3:4;
    matches=entries.filter(e=>words.every(w=>e.key.includes(w))).sort((a,b)=>rank(a)-rank(b));
    list.replaceChildren();
    matches.forEach((e,i)=>{
      const opt=document.createElement('div'), meta=document.createElement('small');
      opt.id='pm-opt-'+i; opt.setAttribute('role','option'); opt.textContent=e.title;
      meta.textContent=e.col+' / '+e.group+' · '+e.id;
      opt.append(meta); opt.onclick=()=>choose(i);
      list.append(opt);
    });
    if (!matches.length) list.textContent='No matching control. Try a shorter term.';
    list.hidden=false; q.setAttribute('aria-expanded','true'); list.scrollTop=0;
    q.removeAttribute('aria-activedescendant'); highlight(0);
  }
  q.addEventListener('input',showList);
  q.addEventListener('click',()=>{if(list.hidden) showList();});
  q.addEventListener('keydown',ev=>{
    if (!['ArrowUp','ArrowDown','Escape','Enter'].includes(ev.key)) return;
    ev.stopPropagation();
    if (ev.key==='Escape') {closeList();return;}
    ev.preventDefault();
    if (list.hidden) showList();
    else if(ev.key==='Enter'){if(matches.length) choose(pos);}
    else highlight(pos+(ev.key==='ArrowDown'?1:-1));
  });
  list.addEventListener('mousedown',e=>e.preventDefault());
  q.addEventListener('blur',()=>setTimeout(()=>{if(document.activeElement!==q)closeList();},160));
  document.addEventListener('pointerdown',ev=>{if(!$('.pm-query').contains(ev.target)) closeList();});
  select(byHash()||start,false,false);
  window.addEventListener('hashchange',()=>{const e=byHash();if(e) select(e,true,false);});
  resize(Math.max(1,750/Math.max(1,frame.clientWidth)));
  if ('ResizeObserver' in window) {
    let lastWidth=frame.clientWidth;
    new ResizeObserver(()=>{
      if(lastWidth!==frame.clientWidth) {lastWidth=frame.clientWidth; resize(Math.max(1,750/Math.max(1,lastWidth)));}
    }).observe(frame);
  }
})();
