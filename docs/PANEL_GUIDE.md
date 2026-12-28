# rqScope Guide

rqScope 9.04.42 · 2026-12-27 · Developed by Lingyuan Kong

For new installations, include `Load_rqScope` and run `rqScope()`. Existing projects can keep `Load_KongPanel`, `KongPanel` and `Kong_Igor_panel()`. See [Upgrading from Kong Panel](../README.md#install-the-source-package).

## Six-column layout

Use the [interactive panel map](https://lkong92.github.io/rqScope/explorer.html) to search by control or procedure name. The six columns contain 283 controls in 44 fixed groups. The five tabs and hidden controls have separate entries.

![rqScope main interface](assets/rqscope_main.png)

rqScope 9.04.42 opens on the right. The panel measures 1,104 × 830 logical points including the footer.

- [**Workspace → Utilities**](#utilities) · Jump Cal is the pink button above CtG and LtE. It opens stepmove for signed X and Y distances in nm.
- [**Workspace → Smart Displayer**](#smart-displayer) · Choose Launch Linecut in the 3D viewer to see the path beside the extracted spectra. Choose FreeHand, draw with A and click Go. Multi-map compares g, I, T, Z, signed R, ρ and L with their FFTs at the bias set in the viewer.
- [**Spectroscopy → Gap Map**](#gap-map) · Find spectrum and linecut tools here. For a cube, open the 3D Viewer from Workspace → Smart Displayer and choose Gap map.
- [**Matrices → Matrix Engineer**](#matrix-engineer) · Pad 2D sits beside 1D. The yellow box groups Shear and Demo.
- [**Fourier analysis → FFT Engineer**](#fft-engineer) · Choose Launch C4 for the original two directions or Launch C6 for triangular and honeycomb lattices. Mark peaks A and B with separate marquees. C6 derives C and also accepts a third measurement.
- [**Fourier analysis → 2D Lock-in**](#2d-lock-in) · Use Lckin/Ftd to edit the Q coordinates below each peak. The standalone C4 Old window displays read-only vectors. In C4 Correct Amp, Offset (°) rotates both moving windows relative to their own Q vectors. The standalone Cr dialog takes a QA angle and a common period for perpendicular directions. Map min and Map max adjust both amplitude maps. Gain stays fixed when only the color limits change. Each C4 or C6 contrast map uses its own color scale, including in Correct Amp. Check the limits before comparing colors.
- [**Fourier analysis → LF drift**](#lf-drift) · Compare the original and corrected images on Results. Inspect Jumps and Padded IFFT in C4 or the three phase residuals in C6.
- [**Fourier analysis → PDW Domain Map**](#pdw-domain-map) · In Move Window Tech., use the pair beside PreFFT with cursors A and B.
- [**Imaging and plots → Quick Format**](#quick-format) · Find graph formatting above the ARPES tools.
- [**Models → Chiral Majorana mode**](#chiral-majorana-mode) · Open Qi-Hughes-Zhang and select Pairing. The spin label marks px+ipy, px and py as triplet states. The other five options are singlets. Slab inside that window updates interactively. The main panel’s *(Slab) and the HQ button create independent snapshots with copies in numbered rqBands folders.
- [**Models → Modeling**](#modeling) · Hamiltonian and FeSC tools sit above MZM Scaling, Haldane Model and Chiral Majorana mode. The three starred controls belong to Qi-Hughes-Zhang.
- [**Lower-left tabs → Tab selector**](#tab-selector) · Matrices, Traces, Pres. 1, 2 and Miscellaneous share the space below the first three columns.
- [**Lower-left tabs → 2 tab**](#2-tab) · Use Matrix color scale to adjust the upper and lower limits of an image.

This guide covers 431 main panel controls and 106 window definitions.

## Analysis Log

Choose **rqScope → Analysis Log…** or call `RQL_Open()`. Button requests are recorded silently in the current experiment. Check later rows for accepted arguments and any wave details. A request can precede a cancelled dialog.

Use `RQL_Set(0)` to pause recording, `RQL_Set(1)` for the default level and `RQL_Set(2)` for more detail. Review paths and identifiers before sharing an experiment. See the [log guide](ANALYSIS_LOG.md).

<a id="load-data"></a>
<a id="ver-9-04-18-date-11-20-2026"></a>
<a id="startup-and-file-loading"></a>

## Workspace → Load data

### `Initialize`

- Summary: `Initialize` runs `mainpanelinitalize()` through `ButtonProc_mainpanelinitalize`. Initializes the panel variables and updates the controls present in the current panel.
- Control: `buttonini` `Button`
- Action: `ButtonProc_mainpanelinitalize` -> `mainpanelinitalize()`
- Source: `Kong_Igor_panel.ipf:1011`

### `Data_type`

- Summary: `Data_type` calls `PopMenuProc`. Panel callback/helper in Pierre's Template.ipf.
- Control: `Data_type` `PopupMenu`
- Action: `PopMenuProc`
- Source: `Kong_Igor_panel.ipf:874`

### `LD 2D`

- Summary: `LD 2D` calls `ButtonProc_Loaddata2`. loads data or launches an automatic loading workflow.
- Control: `button_LoadAll` `Button`
- Action: `ButtonProc_Loaddata2` -> `Makegraphtable()`
- Source: `Kong_Igor_panel.ipf:1248`

### `KILL / Graphs`

- Summary: `KILL / Graphs` runs `killags()` through `ButtonProc_killags`. removes waves/windows/data points or cleans intermediate state.
- Control: `DeletePoints5` `Button`
- Action: `ButtonProc_killags` -> `killags()`
- Source: `Kong_Igor_panel.ipf:1604`

### `LDA30`

- Summary: `LDA30` runs `loadDA30_kly()` through `ButtonProc_LoadDA30`. loads data or launches an automatic loading workflow.
- Control: `button_LoadDA30SSRF` `Button`
- Action: `ButtonProc_LoadDA30` -> `loadDA30_kly()`
- Source: `Kong_Igor_panel.ipf:1251`

### `Plotter`

- Summary: `Plotter` runs `dataploter()` through `ButtonProc_dataploter`. displays waves, images, contours, or graph overlays.
- Control: `button3` `Button`
- Action: `ButtonProc_dataploter` -> `dataploter()`
- Source: `Kong_Igor_panel.ipf:1254`

### `P2`

- Summary: `P2` runs `dataploter2()` through `ButtonProc_dataploter2`. displays waves, images, contours, or graph overlays.
- Control: `button05` `Button`
- Action: `ButtonProc_dataploter2` -> `dataploter2()`
- Source: `Kong_Igor_panel.ipf:1257`


<a id="smart-displayer"></a>

## Workspace → Smart Displayer

### `2D Multifunc. Displayer`

- Summary: `2D Multifunc. Displayer` runs `Smart2DEMDC()` through `ButtonProc_Smart2DEMDC`. Opens the 2D viewer with row and column profiles aligned to the image axes.
- Control: `button62` `Button`
- Action: `ButtonProc_Smart2DEMDC` -> `Smart2DEMDC()`
- Source: `Kong_Igor_panel.ipf:1572`

### `3D Multifunc. Displayer`

- Summary: `3D Multifunc. Displayer` runs `d3d()` through `ButtonProc_Cons3dplot`. Open the 3D viewer and choose Launch Linecut to inspect the selected path beside the extracted spectra.
- Control: `Map88` `Button`
- Action: `ButtonProc_Cons3dplot` -> `d3d()`
- Source: `Kong_Igor_panel.ipf:1636`


<a id="get-information"></a>

## Workspace → Get Information

### `Point reader`

- Summary: `Point reader` runs `Point_reader()` through `ButtonProc_showpntreader`. extracts values, metadata, cursor information, or derived waves.
- Control: `buttonpntreader` `Button`
- Action: `ButtonProc_showpntreader` -> `Point_reader()`
- Source: `Kong_Igor_panel.ipf:2220`

### `Get Peak / 2D Gaussian`

- Summary: `Get Peak / 2D Gaussian` runs `gpc()` through `ButtonProc_GPc`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis.
- Control: `Getp` `Button`
- Action: `ButtonProc_GPc` -> `gpc()`
- Source: `Kong_Igor_panel.ipf:2224`

### `Get Peak / 1D multi`

- Summary: `Get Peak / 1D multi` runs `getpeakfromwaterfallc()` through `ButtonProc_getpeakfromwfc`. extracts values, metadata, cursor information, or derived waves.
- Control: `Getp1` `Button`
- Action: `ButtonProc_getpeakfromwfc` -> `getpeakfromwaterfallc()`
- Source: `Kong_Igor_panel.ipf:2228`

### `Auto Histogram`

- Summary: `Auto Histogram` runs `Conshist()` through `ButtonProc_Conshist`. Interactive Igor procedure for graph display, formatting, or window management.
- Control: `Getp2` `Button`
- Action: `ButtonProc_Conshist` -> `Conshist()`
- Source: `Kong_Igor_panel.ipf:2232`

### `d(*)`

- Summary: `d(*)` calls `ButtonProc_Showfigind`. ## New and Smarter version of Auto display figure##
- Control: `Symx26` `Button`
- Action: `ButtonProc_Showfigind`
- Source: `Kong_Igor_panel.ipf:2236`

### `RDF`

- Summary: `RDF` runs `RDF()` through `ButtonProc_RDF`. Interactive Igor procedure in Miscellaneous_Codes.ipf.
- Control: `Symx16` `Button`
- Action: `ButtonProc_RDF` -> `RDF()`
- Source: `Kong_Igor_panel.ipf:2240`

### `Length`

- Summary: `Length` runs `linel()` through `ButtonProc_length`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `Symx8` `Button`
- Action: `ButtonProc_length` -> `linel()`
- Source: `Kong_Igor_panel.ipf:2244`

### `Csr Tracer`

- Summary: `Csr Tracer` calls `ButtonProc_Csrtracor1`. Contour tracor by cursor
- Control: `Getp3` `Button`
- Action: `ButtonProc_Csrtracor1`
- Source: `Kong_Igor_panel.ipf:2248`


<a id="convert-nanonis"></a>

## Workspace → Convert Nanonis

### `3D to 2Ds (Grid Map)`

- Summary: Initialize the workspace and run `getslicerData()` to split a 3D grid into numbered 2D layers.
- Control: `Map59` `Button`
- Action: `ButtonProc_getslicerData` -> `Initialize_Global_Variables()`
- Source: `Kong_Igor_panel.ipf:1272`

### `Reorder 2D / (Grid Linecut)`

- Summary: `Reorder 2D / (Grid Linecut)` runs `extract3dslinecut()` through `ButtonProc_extract3dslinecut`. extracts values, metadata, cursor information, or derived waves.
- Control: `Map61` `Button`
- Action: `ButtonProc_extract3dslinecut` -> `extract3dslinecut()`
- Source: `Kong_Igor_panel.ipf:1470`

### `2D to 1Ds / (Grid Linecut)`

- Summary: `2D to 1Ds / (Grid Linecut)` runs `slice1ddpro()` through `ButtonProc_slice1ddpro`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; linecut, slice, or region extraction; Igor wave/matrix/cube data operation.
- Control: `Map62` `Button`
- Action: `ButtonProc_slice1ddpro` -> `slice1ddpro()`
- Source: `Kong_Igor_panel.ipf:1473`

### `Clean`

- Summary: `Clean` runs `exitkm()` through `ButtonProc_exitkm`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion.
- Control: `KMExist` `Button`
- Action: `ButtonProc_exitkm` -> `exitkm()`
- Source: `Kong_Igor_panel.ipf:1480`


<a id="automatic-loading"></a>

## Workspace → Automatic loading

### `Topo`

- Summary: `Topo` runs `ExtacttopoafterKM()` through `ButtonProc_autotopo`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; linecut, slice, or region extraction; Igor wave/matrix/cube data operation.
- Control: `KMExist4` `Button`
- Action: `ButtonProc_autotopo` -> `ExtacttopoafterKM()`
- Source: `Kong_Igor_panel.ipf:1813`

### `Auto / GateMp`

- Summary: `Auto / GateMp` runs `gatemapauto()` through `ButtonProc_autogatemap`. builds a gate map from matching sets of numbered gate traces and spectra.
- Control: `KMExist3` `Button`
- Action: `ButtonProc_autogatemap` -> `gatemapauto()`
- Source: `Kong_Igor_panel.ipf:1784`

### `Auto / Linecut`

- Summary: `Auto / Linecut` runs `AutoNanislinecut()` through `ButtonProc_AutoNanislinecut`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; FFT, QPI, phase, or lock-in analysis; linecut, slice, or region extraction.
- Control: `KMExist1` `Button`
- Action: `ButtonProc_AutoNanislinecut` -> `AutoNanislinecut()`
- Source: `Kong_Igor_panel.ipf:1810`

### `Auto / GridMp`

- Summary: `Auto / GridMp` runs `autoloadgrid()` through `ButtonProc_autoloadgrid`. imports a Nanonis .3ds grid and opens the LI Demod 1 Y signal in the 3D viewer.
- Control: `KMExist2` `Button`
- Action: `ButtonProc_autoloadgrid` -> `autoloadgrid()`
- Source: `Kong_Igor_panel.ipf:1787`

### `ZR ρ`

- Summary: `ZR ρ` runs `Z_R_Rhomapc()` through `ButtonProc_Z_R_Rhomapc`. prompts for the signal, current and bias dimension and runs Z_R_Rhomap.
- Control: `KMExist5` `Button`
- Action: `ButtonProc_Z_R_Rhomapc` -> `Z_R_Rhomapc()`
- Source: `Kong_Igor_panel.ipf:1817`


<a id="utilities"></a>

## Workspace → Utilities

### `PeakvsGate`

- Summary: `PeakvsGate` runs `gatemapextractpeak()` through `ButtonProc_gatemapextractpeak`. finds two peaks per gate spectrum after checking both fit windows against the requested traces.
- Control: `PeakvsGate` `Button`
- Action: `ButtonProc_gatemapextractpeak` -> `gatemapextractpeak()`
- Source: `Kong_Igor_panel.ipf:1260`

### `PeakvsGrid`

- Summary: `PeakvsGrid` runs `gridextractpeak()` through `ButtonProc_gridextractpeak`. assembles the numbered energy layers and fits two peak positions at each spatial pixel.
- Control: `PKvsGrid` `Button`
- Action: `ButtonProc_gridextractpeak` -> `gridextractpeak()`
- Source: `Kong_Igor_panel.ipf:1264`

### `µ-shift LFA`

- Summary: `µ-shift LFA` runs `LiFeAsfindmiushift()` through `ButtonProc_LiFeAsfindmiushift`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis; smoothing, normalization, or background removal; graph display, formatting, or window management.
- Control: `button04` `Button`
- Action: `ButtonProc_LiFeAsfindmiushift` -> `LiFeAsfindmiushift()`
- Source: `Kong_Igor_panel.ipf:1290`

### `Max in Batch`

- Summary: `Max in Batch` runs `findmaxBatch()` through `ButtonProc_findmaxBatch`. records each spectrum’s maximum over an x range in maxinten, including the last spectrum.
- Control: `Map51` `Button`
- Action: `ButtonProc_findmaxBatch` -> `findmaxBatch()`
- Source: `Kong_Igor_panel.ipf:1244`

### `Subtset`

- Summary: `Subtset` runs `subsc()` through `ButtonProc_subsc`. Interactive Igor procedure for symmetry or reflection processing; graph display, formatting, or window management.
- Control: `Normline2p3` `Button`
- Action: `ButtonProc_subsc` -> `subsc()`
- Source: `Kong_Igor_panel.ipf:1282`

### `Offset The`

- Summary: `Offset The` runs `offtheset()` through `ButtonProc_Constofftheset`. performs Fourier, filtering, phase, or lock-in processing.
- Control: `button03` `Button`
- Action: `ButtonProc_Constofftheset` -> `offtheset()`
- Source: `Kong_Igor_panel.ipf:1286`

### `Jump Cal`

- Summary: `Jump Cal` runs `stepmove()` through `ButtonProc_stepmove`. Estimates step counts for a signed X and Y displacement in nm using the calibration in the procedure.
- Control: `Jumpcal` `Button`
- Action: `ButtonProc_stepmove` -> `stepmove()`
- Source: `Kong_Igor_panel.ipf:1609`

### `CtG`

- Summary: `CtG` runs `tta()` through `ButtonProc_convertG`. converts spectra using the supplied current values and setpoint voltage.
- Control: `Map77` `Button`
- Action: `ButtonProc_convertG` -> `tta()`
- Source: `Kong_Igor_panel.ipf:1614`

### `LtE`

- Summary: `LtE` runs `reorg2ndd()` through `ButtonProc_reorg2ndd`. Interactive Igor procedure for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; Igor wave/matrix/cube data operation.
- Control: `Map82` `Button`
- Action: `ButtonProc_reorg2ndd` -> `reorg2ndd()`
- Source: `Kong_Igor_panel.ipf:1618`


<a id="load-individual-sts"></a>

## Spectroscopy → Load individual STS

### `Intra`

- Summary: `Intra` runs `interpavedata()` through `ButtonProc_interpavedata`. resamples, rescales, pads, or changes wave dimensions.
- Control: `Symx9` `Button`
- Action: `ButtonProc_interpavedata` -> `interpavedata()`
- Source: `Kong_Igor_panel.ipf:1378`

### `ExSTS`

- Summary: `ExSTS` runs `extractdatafromdos()` through `ButtonProc_extractfromdos`. extracts values, metadata, cursor information, or derived waves.
- Control: `Symx2` `Button`
- Action: `ButtonProc_extractfromdos` -> `extractdatafromdos()`
- Source: `Kong_Igor_panel.ipf:1306`

### `Ld_Nnis`

- Summary: `Ld_Nnis` calls `ButtonProc_Loadnewmk`. Opens Ld_Nnis for column-selected .dat spectra.
- Control: `Symx0` `Button`
- Action: `ButtonProc_Loadnewmk` -> `Makegraphtable()`
- Source: `Kong_Igor_panel.ipf:1410`

### `Ave`

- Summary: `Ave` calls `ButtonProc_Loadnewmkfab`. Opens Ave for paired .dat columns.
- Control: `Symx06` `Button`
- Action: `ButtonProc_Loadnewmkfab` -> `Makegraphtable()`
- Source: `Kong_Igor_panel.ipf:1450`

### `P`

- Summary: `P` runs `dataplotersts()` through `ButtonProc_dataplotersts`. displays waves, images, contours, or graph overlays.
- Control: `Symx01` `Button`
- Action: `ButtonProc_dataplotersts` -> `dataplotersts()`
- Source: `Kong_Igor_panel.ipf:1414`

### `AverSlice (R9)`

- Summary: `AverSlice (R9)` runs `addper()` through `ButtonProc_addper`. averages consecutive groups of spectra into dest1, dest2 and subsequent waves.
- Control: `Map30` `Button`
- Action: `ButtonProc_addper` -> `addper()`
- Source: `Kong_Igor_panel.ipf:1418`

### `A`

- Summary: `A` runs `autodisplay()` through `ButtonProc_autodisplay`. groups spectra from a linecut, displays the means and builds the interpolated map.
- Control: `Symx03` `Button`
- Action: `ButtonProc_autodisplay` -> `autodisplay()`
- Source: `Kong_Igor_panel.ipf:1438`


<a id="basic-display"></a>

## Spectroscopy → Basic Display

### `Display Waterfall`

- Summary: `Display Waterfall` runs `displaymulti()` through `ButtonProc_displaymulti`. displays waves, images, contours, or graph overlays.
- Control: `Symx1` `Button`
- Action: `ButtonProc_displaymulti` -> `displaymulti()`
- Source: `Kong_Igor_panel.ipf:1302`

### `Linecut`

- Summary: `Linecut` runs `linkstsmap_P()` through `ButtonProc_map`. i+=1 while(i<num) setscale/P x, dimoffset(sts1,0),dimdelta(sts1,0),""mapsts end Purpose: combines many waves/slices into a map, linecut, or averaged output.
- Control: `SMap` `Button`
- Action: `ButtonProc_map` -> `linkstsmap_P()`
- Source: `Kong_Igor_panel.ipf:1501`

### `Lc1`

- Summary: `Lc1` runs `linkstsmap_Paa()` through `ButtonProc_mapaa`. combines many waves/slices into a map, linecut, or averaged output.
- Control: `SMap1` `Button`
- Action: `ButtonProc_mapaa` -> `linkstsmap_Paa()`
- Source: `Kong_Igor_panel.ipf:1505`

### `2`

- Summary: `2` runs `linkstsmap_Paa2()` through `ButtonProc_mapaa2`. combines many waves/slices into a map, linecut, or averaged output.
- Control: `SMap2` `Button`
- Action: `ButtonProc_mapaa2` -> `linkstsmap_Paa2()`
- Source: `Kong_Igor_panel.ipf:1513`

### `InterpL`

- Summary: `InterpL` runs `interpsts()` through `ButtonProc_InterpSTS`. inserts midpoint spectra between consecutive inputs and displays the interpolated map mapsts.
- Control: `Map3` `Button`
- Action: `ButtonProc_InterpSTS` -> `interpsts()`
- Source: `Kong_Igor_panel.ipf:1509`

### `VMap`

- Summary: `VMap` runs `layoutmap()` through `ButtonProc_Layoutmap`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; geometric correction, rotation, shear, drift, or strain analysis; smoothing, normalization, or background removal.
- Control: `Map13` `Button`
- Action: `ButtonProc_Layoutmap` -> `layoutmap()`
- Source: `Kong_Igor_panel.ipf:1298`

### `Ratio`

- Summary: `Ratio` runs `AnaTeSe()` through `ButtonProc_Isolate2C`. Interactive Igor procedure for Igor wave/matrix/cube data operation.
- Control: `Map8` `Button`
- Action: `ButtonProc_Isolate2C` -> `AnaTeSe()`
- Source: `Kong_Igor_panel.ipf:1330`

### `Offset`

- Summary: `Offset` runs `hshift()` through `ButtonProc_shift`. Interactive Igor procedure for graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `Map31` `Button`
- Action: `ButtonProc_shift` -> `hshift()`
- Source: `Kong_Igor_panel.ipf:1422`

### `V+`

- Summary: `V+` runs `rescalex_plus()` through `ButtonProc_xplusall`. shifts the x-axis origin of each numbered spectrum by the same offset.
- Control: `Symx3` `Button`
- Action: `ButtonProc_xplusall` -> `rescalex_plus()`
- Source: `Kong_Igor_panel.ipf:1294`

### `V*`

- Summary: `V*` runs `rescalexmultiwhat()` through `ButtonProc_xmultisall`. multiplies the x-axis origin and increment of each numbered spectrum by the same factor.
- Control: `Symx4` `Button`
- Action: `ButtonProc_xmultisall` -> `rescalexmultiwhat()`
- Source: `Kong_Igor_panel.ipf:1310`

### `Y+`

- Summary: `Y+` runs `addyall()` through `ButtonProc_addyall`. Interactive Igor procedure for linecut, slice, or region extraction; smoothing, normalization, or background removal; Igor wave/matrix/cube data operation.
- Control: `Map2` `Button`
- Action: `ButtonProc_addyall` -> `addyall()`
- Source: `Kong_Igor_panel.ipf:1338`

### `Y*`

- Summary: `Y*` runs `myall()` through `ButtonProc_myall`. Interactive Igor procedure for linecut, slice, or region extraction; smoothing, normalization, or background removal; Igor wave/matrix/cube data operation.
- Control: `Map16` `Button`
- Action: `ButtonProc_myall` -> `myall()`
- Source: `Kong_Igor_panel.ipf:1382`

### `Rscl.*/`

- Summary: `Rscl.*/` runs `renormcuts_k()` through `ButtonProc_renormcuts_k`. smooths, normalizes, or removes background/trend components.
- Control: `Symx15` `Button`
- Action: `ButtonProc_renormcuts_k` -> `renormcuts_k()`
- Source: `Kong_Igor_panel.ipf:1650`

### `Rscl.+-`

- Summary: `Rscl.+-` runs `rescale_pi()` through `ButtonProc_rescale_pi`. resamples, rescales, pads, or changes wave dimensions.
- Control: `Symx17` `Button`
- Action: `ButtonProc_rescale_pi` -> `rescale_pi()`
- Source: `Kong_Igor_panel.ipf:1658`


<a id="normalization"></a>

## Spectroscopy → Normalization

### `LnNorm FitAll`

- Summary: `LnNorm FitAll` runs `normstsline()` through `ButtonProc_Linenorm`. fits a line to each numbered spectrum and subtracts the fitted background in place.
- Control: `Map1` `Button`
- Action: `ButtonProc_Linenorm` -> `normstsline()`
- Source: `Kong_Igor_panel.ipf:1314`

### `Old LnNorm2P`

- Summary: `Old LnNorm2P` runs `linenorm2p()` through `ButtonProc_line2p`. smooths, normalizes, or removes background/trend components.
- Control: `Normline2p` `Button`
- Action: `ButtonProc_line2p` -> `linenorm2p()`
- Source: `Kong_Igor_panel.ipf:1318`

### `all`

- Summary: `all` runs `selectlinenorm()` through `ButtonProc_selectlinenorm`. smooths, normalizes, or removes background/trend components.
- Control: `Map03` `Button`
- Action: `ButtonProc_selectlinenorm` -> `selectlinenorm()`
- Source: `Kong_Igor_panel.ipf:1342`

### `LnBkg (frm graph)`

- Summary: `LnBkg (frm graph)` runs `linenorm2pongraphc()` through `ButtonProc_linenorm2pongraphc`. smooths, normalizes, or removes background/trend components.
- Control: `Normline2p4` `Button`
- Action: `ButtonProc_linenorm2pongraphc` -> `linenorm2pongraphc()`
- Source: `Kong_Igor_panel.ipf:1596`

### `NumNorm_SR`

- Summary: `NumNorm_SR` runs `normrange()` through `ButtonProc_normwavemulti`. smooths, normalizes, or removes background/trend components.
- Control: `Map5` `Button`
- Action: `ButtonProc_normwavemulti` -> `normrange()`
- Source: `Kong_Igor_panel.ipf:1322`

### `NormNum_TR`

- Summary: `NormNum_TR` runs `normrange2()` through `ButtonProc_normwavemulti2`. smooths, normalizes, or removes background/trend components.
- Control: `Map10` `Button`
- Action: `ButtonProc_normwavemulti2` -> `normrange2()`
- Source: `Kong_Igor_panel.ipf:1358`


<a id="gap-map"></a>

## Spectroscopy → Gap Map

### `2D_G`

- Summary: `2D_G` runs `extrastsfrommap3dGuassian()` through `ButtonProc_gapdiisGuassian`. Interactive Igor procedure for linecut, slice, or region extraction; matrix resampling, scaling, or reshaping; spectroscopy, superconducting-gap, or vortex-model analysis.
- Control: `Map75` `Button`
- Action: `ButtonProc_gapdiisGuassian` -> `extrastsfrommap3dGuassian()`
- Source: `Kong_Igor_panel.ipf:1485`

### `2D_LS`

- Summary: `2D_LS` runs `extrastsfrommap3d()` through `ButtonProc_gapdiis`. Interactive Igor procedure for linecut, slice, or region extraction; matrix resampling, scaling, or reshaping; spectroscopy, superconducting-gap, or vortex-model analysis.
- Control: `Map32` `Button`
- Action: `ButtonProc_gapdiis` -> `extrastsfrommap3d()`
- Source: `Kong_Igor_panel.ipf:1426`

### `2D_GCB`

- Summary: `2D_GCB` runs `extrastsfrommap3dGuassian2()` through `ButtonProc_gapdiisGuassian2`. Interactive Igor procedure for linecut, slice, or region extraction; spectroscopy, superconducting-gap, or vortex-model analysis; graph display, formatting, or window management.
- Control: `Map76` `Button`
- Action: `ButtonProc_gapdiisGuassian2` -> `extrastsfrommap3dGuassian2()`
- Source: `Kong_Igor_panel.ipf:1489`

### `1D_LS`

- Summary: `1D_LS` runs `linecutgapdistr()` through `ButtonProc_linecutgapdistrpp`. displays waves, images, contours, or graph overlays.
- Control: `Map63` `Button`
- Action: `ButtonProc_linecutgapdistrpp` -> `linecutgapdistr()`
- Source: `Kong_Igor_panel.ipf:1476`

### `1D_GCB`

- Summary: `1D_GCB` runs `extrastsfrommap3dGuassian3()` through `ButtonProc_gapdiisGuassian3`. Interactive Igor procedure for linecut, slice, or region extraction; matrix resampling, scaling, or reshaping; spectroscopy, superconducting-gap, or vortex-model analysis.
- Control: `Map70` `Button`
- Action: `ButtonProc_gapdiisGuassian3` -> `extrastsfrommap3dGuassian3()`
- Source: `Kong_Igor_panel.ipf:1497`

### `MultiPeak 1D`

- Summary: `MultiPeak 1D` runs `t2nddpeakc()` through `ButtonProc_t2nddpeakc`. fits or extracts spectral/peak parameters.
- Control: `button28` `Button`
- Action: `ButtonProc_t2nddpeakc` -> `t2nddpeakc()`
- Source: `Kong_Igor_panel.ipf:1662`


<a id="complex-fit"></a>

## Spectroscopy → Complex Fit

### `Reader_Mpk2.0`

- Summary: `Reader_Mpk2.0` runs `savefitdata()` through `ButtonProc_savefitdata`. saves, exports, or converts data between files and Igor waves.
- Control: `Map12` `Button`
- Action: `ButtonProc_savefitdata` -> `savefitdata()`
- Source: `Kong_Igor_panel.ipf:1366`

### `Empirical SC Fit`

- Summary: `Empirical SC Fit` runs `STSFiTDyne()` through `ButtonProc_DyneFit`. Fits an empirical superconducting line shape with a linear normal tip.
- Control: `Normline2p1` `Button`
- Action: `ButtonProc_DyneFit` -> `STSFiTDyne()`
- Source: `Kong_Igor_panel.ipf:1434`

### `Empirical SC-SC Fit`

- Summary: `Empirical SC-SC Fit` runs `STSFiTDyneS()` through `ButtonProc_DyneFitS`. Fits the empirical SC-SC line shape.
- Control: `Normline2p2` `Button`
- Action: `ButtonProc_DyneFitS` -> `STSFiTDyneS()`
- Source: `Kong_Igor_panel.ipf:1442`


<a id="cube"></a>

## Spectroscopy → Cube

### `dI/dV(E,x,y)`

- Summary: `dI/dV(E,x,y)` runs `mapforSTMf()` through `ButtonProc_IExyf`. Interactive Igor procedure for linecut, slice, or region extraction; geometric correction, rotation, shear, drift, or strain analysis; smoothing, normalization, or background removal.
- Control: `Map22` `Button`
- Action: `ButtonProc_IExyf` -> `mapforSTMf()`
- Source: `Kong_Igor_panel.ipf:1394`

### `ExtractSTS`

- Summary: `ExtractSTS` runs `ExtractSTS()` through `ButtonProc_ExtractSTS`. extracts values, metadata, cursor information, or derived waves.
- Control: `Map20` `Button`
- Action: `ButtonProc_ExtractSTS` -> `ExtractSTS()`
- Source: `Kong_Igor_panel.ipf:1386`

### `all`

- Summary: `all` calls `ButtonProc_ExtractSTSall`. After do dI/dV(E,x,y) and plot 2D STS, you can run Extract sts all to get all the stss from the grid, titled by gridsts# Purpose: extracts values, metadata, cursor information, or derived waves.
- Control: `Map57` `Button`
- Action: `ButtonProc_ExtractSTSall` -> `ExtractallSTS()`
- Source: `Kong_Igor_panel.ipf:1458`

### `2D STS`

- Summary: `2D STS` calls `ButtonProc_2DSTS`. Logic of the mat3d wave is follow the order that [0: x] [1: dI/dV] [2: y] IMPORTANT To guarantee the procedure works well, you need Rescale the x and y of slices as (0,a) before do dI/dV(x,y,E)
- Control: `Map21` `Button`
- Action: `ButtonProc_2DSTS`
- Source: `Kong_Igor_panel.ipf:1390`


<a id="curve-info-extraction"></a>
<a id="section"></a>

## Spectroscopy → Curve Info Extraction

### `Extract_dI/dV`

- Summary: `Extract_dI/dV` runs `extracnumfromstr()` through `ButtonProc_extracnumfromstr`. extracts current values from the original file names to calculate sigmac.
- Control: `Map19` `Button`
- Action: `ButtonProc_extracnumfromstr` -> `extracnumfromstr()`
- Source: `Kong_Igor_panel.ipf:1406`

### `Extract_Width`

- Summary: `Extract_Width` runs `exwidth()` through `ButtonProc_exwidth`. Interactive Igor procedure for graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `Map23` `Button`
- Action: `ButtonProc_exwidth` -> `exwidth()`
- Source: `Kong_Igor_panel.ipf:1398`


<a id="matrix-engineer"></a>

## Matrices → Matrix Engineer

### `DeletePoints`

- Summary: `DeletePoints` runs `DeletePdata()` through `ButtonProc_deletepoint`. make specific dislay of the data.
- Control: `DeletePoints` `Button`
- Action: `ButtonProc_deletepoint` -> `DeletePdata()`
- Source: `Kong_Igor_panel.ipf:1933`

### `k-`

- Summary: `k-` runs `cutksmall()` through `ButtonProc_cutksmall`. Interactive Igor procedure for linecut, slice, or region extraction.
- Control: `DeletePoints1` `Button`
- Action: `ButtonProc_cutksmall` -> `cutksmall()`
- Source: `Kong_Igor_panel.ipf:1945`

### `k+`

- Summary: `k+` runs `cutklarge()` through `ButtonProc_cutklarge`. Interactive Igor procedure for linecut, slice, or region extraction.
- Control: `DeletePoints2` `Button`
- Action: `ButtonProc_cutklarge` -> `cutklarge()`
- Source: `Kong_Igor_panel.ipf:1949`

### `E-`

- Summary: `E-` runs `cutEsmall()` through `ButtonProc_cutEsmall`. Interactive Igor procedure for linecut, slice, or region extraction.
- Control: `DeletePoints3` `Button`
- Action: `ButtonProc_cutEsmall` -> `cutEsmall()`
- Source: `Kong_Igor_panel.ipf:1953`

### `E+`

- Summary: `E+` runs `cutElarge()` through `ButtonProc_cutElarge`. Interactive Igor procedure for linecut, slice, or region extraction.
- Control: `DeletePoints4` `Button`
- Action: `ButtonProc_cutElarge` -> `cutElarge()`
- Source: `Kong_Igor_panel.ipf:1957`

### `Reflection`

- Summary: `Reflection` runs `Rflwaves()` through `ButtonProc_Rflwaves`. combines many waves/slices into a map, linecut, or averaged output.
- Control: `Symx7` `Button`
- Action: `ButtonProc_Rflwaves` -> `Rflwaves()`
- Source: `Kong_Igor_panel.ipf:1941`

### `Slope`

- Summary: `Slope` runs `slopedata()` through `ButtonProc_slopedata`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; graph display, formatting, or window management.
- Control: `Map56` `Button`
- Action: `ButtonProc_slopedata` -> `slopedata()`
- Source: `Kong_Igor_panel.ipf:1965`

### `all`

- Summary: `all` runs `slopeall()` through `ButtonProc_slopedataall`. Interactive Igor procedure in Miscellaneous_Codes.ipf.
- Control: `Map65` `Button`
- Action: `ButtonProc_slopedataall` -> `slopeall()`
- Source: `Kong_Igor_panel.ipf:1993`

### `Pad 2D`

- Summary: `Pad 2D` runs `padmc()` through `ButtonProc_padmc`. resamples, rescales, pads, or changes wave dimensions.
- Control: `Pad2D` `Button`
- Action: `ButtonProc_padmc` -> `padmc()`
- Source: `Kong_Igor_panel.ipf:2009`

### `1D`

- Summary: `1D` runs `extending1D()` through `ButtonProc_extending1D`. displays waves, images, contours, or graph overlays.
- Control: `PAD_1D` `Button`
- Action: `ButtonProc_extending1D` -> `extending1D()`
- Source: `Kong_Igor_panel.ipf:1961`

### `Cmplx2Rl`

- Summary: `Cmplx2Rl` runs `Complextoreal()` through `ButtonProc_Complextoreal`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis; graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `Map41` `Button`
- Action: `ButtonProc_Complextoreal` -> `Complextoreal()`
- Source: `Kong_Igor_panel.ipf:1977`

### `Interp NxN`

- Summary: `Interp NxN` runs `twoDinterpolatexy()` through `ButtonProc_twoDinterpolatel`. displays waves, images, contours, or graph overlays.
- Control: `Map40` `Button`
- Action: `ButtonProc_twoDinterpolatel` -> `twoDinterpolatexy()`
- Source: `Kong_Igor_panel.ipf:1973`

### `all`

- Summary: `all` runs `interp2Dall()` through `ButtonProc_twoDlinterp2Dall`. resamples, rescales, pads, or changes wave dimensions.
- Control: `Map68` `Button`
- Action: `ButtonProc_twoDlinterp2Dall` -> `interp2Dall()`
- Source: `Kong_Igor_panel.ipf:1997`

### `Y`

- Summary: `Y` runs `twoDinterpy()` through `ButtonProc_twoDinterpy`. displays waves, images, contours, or graph overlays.
- Control: `Map53` `Button`
- Action: `ButtonProc_twoDinterpy` -> `twoDinterpy()`
- Source: `Kong_Igor_panel.ipf:1981`

### `UnevenY`

- Summary: `UnevenY` runs `rescalemapasa1dcurve()` through `ButtonProc_rescalemapasa1dcurve`. resamples, rescales, pads, or changes wave dimensions.
- Control: `Map64` `Button`
- Action: `ButtonProc_rescalemapasa1dcurve` -> `rescalemapasa1dcurve()`
- Source: `Kong_Igor_panel.ipf:1989`

### `Rot`

- Summary: `Rot` runs `Newrotateproc()` through `ButtonProc_Newrotateproc`. applies geometric correction or extracts deformation/strain information.
- Control: `Rotate2` `Button`
- Action: `ButtonProc_Newrotateproc` -> `Newrotateproc()`
- Source: `Kong_Igor_panel.ipf:2005`

### `adj`

- Summary: `adj` runs `Controtate()` through `ButtonProc_Controtate`. applies geometric correction or extracts deformation/strain information.
- Control: `Rotate3` `Button`
- Action: `ButtonProc_Controtate` -> `Controtate()`
- Source: `Kong_Igor_panel.ipf:2021`

### `Smooth`

- Summary: `Smooth` runs `SmoothMat_k23()` through `ButtonProc_SmoothMat_k23`. smooths, normalizes, or removes background/trend components.
- Control: `Map6` `Button`
- Action: `ButtonProc_SmoothMat_k23` -> `SmoothMat_k23()`
- Source: `Kong_Igor_panel.ipf:1985`

### `Norm Matrix`

- Summary: `Norm Matrix` runs `Normalinecutc2()` through `ButtonProc_Normalinecut`. Choose along X or along Y to divide line profiles by their respective means.
- Control: `Symx14` `Button`
- Action: `ButtonProc_Normalinecut` -> `Normalinecutc2()`
- Source: `Kong_Igor_panel.ipf:2037`

### `Symx`

- Summary: `Symx` runs `symbandsall()` through `ButtonProc_symbands`. applies symmetry, mirror, or reflection operations.
- Control: `Symx` `Button`
- Action: `ButtonProc_symbands` -> `symbandsall()`
- Source: `Kong_Igor_panel.ipf:1937`

### `2to1`

- Summary: `2to1` runs `tdtodc()` through `ButtonProc_tdtodc`. Interactive Igor procedure for Igor wave/matrix/cube data operation.
- Control: `Map58` `Button`
- Action: `ButtonProc_tdtodc` -> `tdtodc()`
- Source: `Kong_Igor_panel.ipf:1969`

### `Resl.`

- Summary: `Resl.` runs `rescale()` through `ButtonProc_rescale`. resamples, rescales, pads, or changes wave dimensions.
- Control: `Map05` `Button`
- Action: `ButtonProc_rescale` -> `rescale()`
- Source: `Kong_Igor_panel.ipf:2001`

### `Partial by Marquee`

- Summary: `Partial by Marquee` runs `Frommarqueegetsubmatrixsc()` through `ButtonProc_Fmarqueegetsub`. Interactive Igor procedure for linecut, slice, or region extraction; Igor wave/matrix/cube data operation.
- Control: `Symx21` `Button`
- Action: `ButtonProc_Fmarqueegetsub` -> `Frommarqueegetsubmatrixsc()`
- Source: `Kong_Igor_panel.ipf:2041`

### `It3/1`

- Summary: `It3/1` runs `sumonedc()` through `ButtonProc_sumonedc`. combines many waves/slices into a map, linecut, or averaged output.
- Control: `Symx13` `Button`
- Action: `ButtonProc_sumonedc` -> `sumonedc()`
- Source: `Kong_Igor_panel.ipf:2033`

### `It3/2`

- Summary: `It3/2` calls `ButtonProc_SumlayerFFT3Dc2`. Opens It3/2 to average a range of layers or the entire stack.
- Control: `Symx29` `Button`
- Action: `ButtonProc_SumlayerFFT3Dc2`
- Source: `Kong_Igor_panel.ipf:2049`

### `It2/1`

- Summary: `It2/1` runs `sum2dlinecutc()` through `ButtonProc_sum2dlinecutc`. combines many waves/slices into a map, linecut, or averaged output.
- Control: `Symx27` `Button`
- Action: `ButtonProc_sum2dlinecutc` -> `sum2dlinecutc()`
- Source: `Kong_Igor_panel.ipf:2045`

### `It3 to linecut`

- Summary: `It3 to linecut` runs `Gridtolinecutc()` through `ButtonProc_Gridtolinecutc`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; linecut, slice, or region extraction; graph display, formatting, or window management.
- Control: `Symx36` `Button`
- Action: `ButtonProc_Gridtolinecutc` -> `Gridtolinecutc()`
- Source: `Kong_Igor_panel.ipf:2284`

### `CoarseM`

- Summary: `CoarseM` runs `shrinkmatrixbystepsc()` through `ButtonProc_shrinkmatrixbysteps`. Interactive Igor procedure for graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `Symx32` `Button`
- Action: `ButtonProc_shrinkmatrixbysteps` -> `shrinkmatrixbystepsc()`
- Source: `Kong_Igor_panel.ipf:2102`

### `EDC`

- Summary: `EDC` runs `sEDC()` through `ButtonProc_sEDC`. Interactive Igor procedure for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `Symx05` `Button`
- Action: `ButtonProc_sEDC` -> `sEDC()`
- Source: `Kong_Igor_panel.ipf:2025`

### `MDC`

- Summary: `MDC` runs `sMDC()` through `ButtonProc_sMDC`. Interactive Igor procedure for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `Symx09` `Button`
- Action: `ButtonProc_sMDC` -> `sMDC()`
- Source: `Kong_Igor_panel.ipf:2029`


<a id="shear"></a>

## Matrices → Shear

### `Shear`

- Summary: `Shear` runs `rotatedshearc()` through `ButtonProc_rotatedshearc`. applies geometric correction or extracts deformation/strain information.
- Control: `Map87` `Button`
- Action: `ButtonProc_rotatedshearc` -> `rotatedshearc()`
- Source: `Kong_Igor_panel.ipf:2017`

### `Demo`

- Summary: `Demo` runs `Demo_rotatedshear()` through `ButtonProc_rotatedsheard`. applies geometric correction or extracts deformation/strain information.
- Control: `Map86` `Button`
- Action: `ButtonProc_rotatedsheard` -> `Demo_rotatedshear()`
- Source: `Kong_Igor_panel.ipf:2013`


<a id="matrix-operation-old"></a>

## Matrices → Matrix Operation (old)

### `Rename`

- Summary: `Rename` runs `renameall()` through `ButtonProc_renameall`. copies, duplicates, or renames Igor waves/traces.
- Control: `Map15` `Button`
- Action: `ButtonProc_renameall` -> `renameall()`
- Source: `Kong_Igor_panel.ipf:1374`

### `Partial`

- Summary: `Partial` runs `renamep()` through `ButtonProc_renamep`. copies, duplicates, or renames Igor waves/traces.
- Control: `Map37` `Button`
- Action: `ButtonProc_renamep` -> `renamep()`
- Source: `Kong_Igor_panel.ipf:1446`

### `Interpolate All`

- Summary: `Interpolate All` runs `intercurve()` through `ButtonProc_Interpoint`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; matrix resampling, scaling, or reshaping; graph display, formatting, or window management.
- Control: `Map7` `Button`
- Action: `ButtonProc_Interpoint` -> `intercurve()`
- Source: `Kong_Igor_panel.ipf:1326`

### `Dup All`

- Summary: `Dup All` runs `duplicateall()` through `ButtonProc_duplicateall`. copies, duplicates, or renames Igor waves/traces.
- Control: `Map9` `Button`
- Action: `ButtonProc_duplicateall` -> `duplicateall()`
- Source: `Kong_Igor_panel.ipf:1334`

### `x1~x2`

- Summary: `x1~x2` runs `duplicatpart()` through `ButtonProc_duplicatepart`. Interactive Igor procedure for linecut, slice, or region extraction; smoothing, normalization, or background removal; Igor wave/matrix/cube data operation.
- Control: `Map4` `Button`
- Action: `ButtonProc_duplicatepart` -> `duplicatpart()`
- Source: `Kong_Igor_panel.ipf:1454`

### `Smt All`

- Summary: `Smt All` runs `smoothall()` through `ButtonProc_smoothall`. smooths, normalizes, or removes background/trend components.
- Control: `Map0` `Button`
- Action: `ButtonProc_smoothall` -> `smoothall()`
- Source: `Kong_Igor_panel.ipf:1462`

### `(2D)`

- Summary: `(2D)` runs `smoothallmatrix()` through `ButtonProc_smoothallmatrix`. smooths, normalizes, or removes background/trend components.
- Control: `Map45` `Button`
- Action: `ButtonProc_smoothallmatrix` -> `smoothallmatrix()`
- Source: `Kong_Igor_panel.ipf:1529`

### `Area All`

- Summary: `Area All` calls `ButtonProc_Areacurve`. Panel button callback for linecut, slice, or region extraction.
- Control: `Map01` `Button`
- Action: `ButtonProc_Areacurve` -> `Areacurve()`
- Source: `Kong_Igor_panel.ipf:1346`

### `Rsclall`

- Summary: `Rsclall` runs `rescaleallpr()` through `ButtonProc_rescaleallpr`. resamples, rescales, pads, or changes wave dimensions.
- Control: `Map04` `Button`
- Action: `ButtonProc_rescaleallpr` -> `rescaleallpr()`
- Source: `Kong_Igor_panel.ipf:1466`

### `2ndDif All`

- Summary: `2ndDif All` runs `secondDall()` through `ButtonProc_2ndDall`. Interactive Igor procedure for linecut, slice, or region extraction; smoothing, normalization, or background removal; graph display, formatting, or window management.
- Control: `Map07` `Button`
- Action: `ButtonProc_2ndDall` -> `secondDall()`
- Source: `Kong_Igor_panel.ipf:1354`

### `SumTrace`

- Summary: `SumTrace` runs `summul()` through `ButtonProc_summul`. averages consecutive spectra into addsts and displays the result.
- Control: `Map02` `Button`
- Action: `ButtonProc_summul` -> `summul()`
- Source: `Kong_Igor_panel.ipf:1350`


<a id="multiset-old"></a>

## Matrices → MultiSet (old)

### `Two set Diffe`

- Summary: `Two set Diffe` runs `twosetdifference()` through `ButtonProc_twosetdifference`. displays waves, images, contours, or graph overlays.
- Control: `Map33` `Button`
- Action: `ButtonProc_twosetdifference` -> `twosetdifference()`
- Source: `Kong_Igor_panel.ipf:1430`

### `Comp_MultiSet`

- Summary: `Comp_MultiSet` runs `compare()` through `ButtonProc_comparea`. Interactive Igor procedure for symmetry or reflection processing; matrix resampling, scaling, or reshaping; ARPES-style loading, plotting, or momentum conversion.
- Control: `Map14` `Button`
- Action: `ButtonProc_comparea` -> `compare()`
- Source: `Kong_Igor_panel.ipf:1370`

### `Data_sigma`

- Summary: `Data_sigma` runs `findsigmaofdata()` through `ButtonProc_sigma`. Interactive Igor procedure for smoothing, normalization, or background removal.
- Control: `Map11` `Button`
- Action: `ButtonProc_sigma` -> `findsigmaofdata()`
- Source: `Kong_Igor_panel.ipf:1362`

### `Individual Shift`

- Summary: `Individual Shift` runs `autoclbzero()` through `ButtonProc_autoclbzero`. fits a Gaussian with a constant background to each spectrum and shifts the copied x axis to center the peak at zero.
- Control: `Map24` `Button`
- Action: `ButtonProc_autoclbzero` -> `autoclbzero()`
- Source: `Kong_Igor_panel.ipf:1402`


<a id="fft-smart"></a>

## Fourier analysis → FFT Smart

### `FFT`

- Summary: `FFT` runs `FFTrc()` through `ButtonProc_FFTr`. performs Fourier, filtering, phase, or lock-in processing.
- Control: `Line2D3` `Button`
- Action: `ButtonProc_FFTr` -> `FFTrc()`
- Source: `Kong_Igor_panel.ipf:1525`

### `Line@2D(2)`

- Summary: `Line@2D(2)` runs `FFTL2c()` through `ButtonProc_linecutFFT`. performs Fourier, filtering, phase, or lock-in processing.
- Control: `Line2D2` `Button`
- Action: `ButtonProc_linecutFFT` -> `FFTL2c()`
- Source: `Kong_Igor_panel.ipf:1517`

### `(1)`

- Summary: `(1)` runs `linecutFFT()` through `ButtonProc_linecutFFT2`. performs Fourier, filtering, phase, or lock-in processing.
- Control: `Rotate4` `Button`
- Action: `ButtonProc_linecutFFT2` -> `linecutFFT()`
- Source: `Kong_Igor_panel.ipf:1521`


<a id="fft-engineer"></a>

## Fourier analysis → FFT Engineer

### `Q`

- Summary: `Q` runs `peakIndi()` through `ButtonProc_peakIndi`. Measures a Fourier peak within the graph marquee.
- Control: `Symx35` `Button`
- Action: `ButtonProc_peakIndi` -> `peakIndi()`
- Source: `Kong_Igor_panel.ipf:2155`

### `Launch C4`

- Summary: `Launch C4` runs `ffc()` through `ButtonProc_ffc`. Transforms a 2D wave with optional interpolation and records the source name for peak selection.
- Control: `Map78` `Button`
- Action: `ButtonProc_ffc` -> `ffc()`
- Source: `Kong_Igor_panel.ipf:1534`

### `Launch C6`

- Summary: Open the C6 Fourier transform of a calibrated image and select the first shell of Bragg peaks.
- Control: `r6Launch` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2316`

### `getA`

- Summary: `getA` runs `gpac()` through `ButtonProc_GPAc`. Fits the Fourier peak inside the graph marquee.
- Control: `Map79` `Button`
- Action: `ButtonProc_GPAc` -> `gpac()`
- Source: `Kong_Igor_panel.ipf:1539`

### `getB`

- Summary: `getB` runs `gpbc()` through `ButtonProc_GpBc`. Fits the Fourier peak inside the graph marquee.
- Control: `Map80` `Button`
- Action: `ButtonProc_GpBc` -> `gpbc()`
- Source: `Kong_Igor_panel.ipf:1545`

### `getA`

- Summary: Select the first C6 peak inside the graph marquee.
- Control: `r6PickA` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2320`

### `getB`

- Summary: Select the second C6 peak about 60° or 120° from A. The third direction follows from A and B.
- Control: `r6PickB` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2324`

### `getC`

- Summary: Measure the third C6 peak while keeping only two independent vectors.
- Control: `r6PickC` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2328`


<a id="fft-filter"></a>

## Fourier analysis → FFT Filter

### `Q4`

- Summary: `Q4` runs `FTc()` through `ButtonProc_FTc`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis; Igor wave/matrix/cube data operation.
- Control: `Map81` `Button`
- Action: `ButtonProc_FTc` -> `FTc()`
- Source: `Kong_Igor_panel.ipf:1671`

### `Q6`

- Summary: Filter each opposite pair of C6 peaks and combine the three real-space images.
- Control: `r6Filter` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2332`

### `LP`

- Summary: `LP` runs `FTclp()` through `ButtonProc_FTclp`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis; Igor wave/matrix/cube data operation.
- Control: `Map97` `Button`
- Action: `ButtonProc_FTclp` -> `FTclp()`
- Source: `Kong_Igor_panel.ipf:1694`

### `Y`

- Summary: `Y` runs `FTlinecutc()` through `ButtonProc_FTlinecutc`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis; linecut, slice, or region extraction; matrix resampling, scaling, or reshaping.
- Control: `Map90` `Button`
- Action: `ButtonProc_FTlinecutc` -> `FTlinecutc()`
- Source: `Kong_Igor_panel.ipf:1699`


<a id="lf-drift"></a>

## Fourier analysis → LF drift

### `C4 2D`

- Summary: `C4 2D` runs `LawlerFujita()` through `ButtonProc_LF`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis; geometric correction, rotation, shear, drift, or strain analysis; graph display, formatting, or window management.
- Control: `Symx23` `Button`
- Action: `ButtonProc_LF` -> `LawlerFujita()`
- Source: `Kong_Igor_panel.ipf:1822`

### `3D`

- Summary: `3D` runs `LFtc()` through `ButtonProc_LFtc`. selects an XYZ cube and the coordinate waves for LFt.
- Control: `Symx22` `Button`
- Action: `ButtonProc_LFtc` -> `LFtc()`
- Source: `Kong_Igor_panel.ipf:1828`

### `C6 2D`

- Summary: Fit a 2D displacement field to three C6 phase maps. Use Results, Phase, Residual and FFT to inspect the correction.
- Control: `r6DriftBtn` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2336`

### `3D`

- Summary: Apply the current C6 displacement to all planes of a cube on the same spatial grid.
- Control: `r6StackBtn` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2340`


<a id="nano-strain"></a>

## Fourier analysis → Nano. Strain

### `Tensor 4`

- Summary: `Tensor 4` runs `Strainanalysisc()` through `ButtonProc_Strainanalysisc`. applies geometric correction or extracts deformation/strain information.
- Control: `Symx34` `Button`
- Action: `ButtonProc_Strainanalysisc` -> `Strainanalysisc()`
- Source: `Kong_Igor_panel.ipf:2150`

### `Tensor 6`

- Summary: Calculate the local deformation tensor from the C6 displacement field.
- Control: `r6Tensor` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2344`


<a id="shearing"></a>
<a id="c4-shearing"></a>

## Fourier analysis → Shearing

### `Coef 4`

- Summary: `Coef 4` runs `C4sheargetparac()` through `ButtonProc_C4sheargetparac`. applies geometric correction or extracts deformation/strain information.
- Control: `Map84` `Button`
- Action: `ButtonProc_C4sheargetparac` -> `C4sheargetparac()`
- Source: `Kong_Igor_panel.ipf:1551`

### `Coef 6`

- Summary: Show the original vectors in r6CoefQ, the corrected vectors, the area-preserving matrix and the apparent strain.
- Control: `r6Coef` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2348`

### `Strain 4`

- Summary: `Strain 4` runs `cal_strainbyshearc()` through `ButtonProc_cal_strainbyshearc`. applies geometric correction or extracts deformation/strain information.
- Control: `Symx31` `Button`
- Action: `ButtonProc_cal_strainbyshearc` -> `cal_strainbyshearc()`
- Source: `Kong_Igor_panel.ipf:2074`

### `Strain 6`

- Summary: Inspect the apparent anisotropic strain inferred from the C6 peaks.
- Control: `r6Def` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2352`

### `Go`

- Summary: `Go` runs `C4shearcorrectc()` through `ButtonProc_C4shearcorrectc`. applies geometric correction or extracts deformation/strain information.
- Control: `Map85` `Button`
- Action: `ButtonProc_C4shearcorrectc` -> `C4shearcorrectc()`
- Source: `Kong_Igor_panel.ipf:1641`

### `3D`

- Summary: `3D` runs `Shearmat3d()` through `ButtonProc_Shearmat3d`. applies geometric correction or extracts deformation/strain information.
- Control: `Map89` `Button`
- Action: `ButtonProc_Shearmat3d` -> `Shearmat3d()`
- Source: `Kong_Igor_panel.ipf:1646`

### `Go`

- Summary: Apply the C6 shear correction to a 2D image.
- Control: `r6Warp` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2355`

### `3D`

- Summary: Apply the C6 shear correction across a stack.
- Control: `r6Warp3` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2358`


<a id="2d-lock-in"></a>

## Fourier analysis → 2D Lock-in

### `C4 Lckin/Ftd`

- Summary: `C4 Lckin/Ftd` runs `t2dlockinandFilter()` through `ButtonProc_t2dlockinandFilter`. Lckin/Ftd updates the amplitude, phase and filtered images together.
- Control: `Symx24` `Button`
- Action: `ButtonProc_t2dlockinandFilter` -> `t2dlockinandFilter()`
- Source: `Kong_Igor_panel.ipf:1866`

### `C6 Lckin/Ftd`

- Summary: Compare lock-in amplitudes, phases, contrasts and filtered images. Edit QAX/QAY, QBX/QBY or QCX/QCY below each column.
- Control: `r6Both` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2361`

### `Old`

- Summary: `Old` runs `t2dlockin()` through `ButtonProc_t2dlockin`. performs Fourier, filtering, phase, or lock-in processing.
- Control: `Symx12` `Button`
- Action: `ButtonProc_t2dlockin` -> `t2dlockin()`
- Source: `Kong_Igor_panel.ipf:1872`

### `Cr`

- Summary: `Cr` runs `Correct2Dlockinampc()` through `ButtonProc_Correct2DlockinampcoutInd`. Use both current vectors for C4 Lckin/Ftd or a single angle and common period for manual Cr.
- Control: `Symx25` `Button`
- Action: `ButtonProc_Correct2DlockinampcoutInd` -> `Correct2Dlockinampc()`
- Source: `Kong_Igor_panel.ipf:1877`

### `Old`

- Summary: Run 2D lock-in for the three C6 directions.
- Control: `r6Only` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2365`

### `Cr`

- Summary: Open the C6 amplitude correction tools. Each contrast map sets its own limits around zero.
- Control: `r6Correct` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2368`


<a id="segregation"></a>

## Fourier analysis → Segregation

### `Self`

- Summary: `Self` calls `ButtonProc_LS`. #I.2 Single 2D wave segregation [Do Segregation to itself]
- Control: `Symx19` `Button`
- Action: `ButtonProc_LS`
- Source: `Kong_Igor_panel.ipf:2053`

### `Other`

- Summary: `Other` calls `ButtonProc_LS2`. #I.2 Single 2D wave segregation [Do Segregation to other wave]
- Control: `Symx20` `Button`
- Action: `ButtonProc_LS2`
- Source: `Kong_Igor_panel.ipf:2057`


<a id="pr-qpi"></a>

## Fourier analysis → PR-QPI

### `Do it`

- Summary: `Do it` calls `ButtonProc_DBD_PRQPI`. $ Defect bound state Phase referenced QPI to extract $ superconducting pair phase $ Ref.
- Control: `Symx28` `Button`
- Action: `ButtonProc_DBD_PRQPI`
- Source: `Kong_Igor_panel.ipf:2061`


<a id="qpi-range-estimate"></a>

## Fourier analysis → QPI Range Estimate

### `Go`

- Summary: `Go` runs `makelatticec()` through `ButtonProc_makelatticec`. creates new waves, maps, figures, or simulation data.
- Control: `Symx30` `Button`
- Action: `ButtonProc_makelatticec` -> `makelatticec()`
- Source: `Kong_Igor_panel.ipf:2065`


<a id="symmetrization"></a>

## Fourier analysis → Symmetrization

### `R νᵢ = νⱼ`

- Summary: `R νᵢ = νⱼ` calls `ButtonProc_calculateRCc`. Panel button callback for symmetry or reflection processing; linecut, slice, or region extraction.
- Control: `sym_c5` `Button`
- Action: `ButtonProc_calculateRCc`
- Source: `Kong_Igor_panel.ipf:2179`

### `C4`

- Summary: `C4` calls `ButtonProc_C4_symc`. ####.
- Control: `sym_c4` `Button`
- Action: `ButtonProc_C4_symc`
- Source: `Kong_Igor_panel.ipf:2173`

### `D4`

- Summary: `D4` calls `ButtonProc_D4_symc`. 1: Mx Mdiag; Mx Moffdiag; My Mdiag; My Moffdiag; 2: C4 Mx; C4 My; 3: C4 Moffdiag; C4 Mdiag We use method 1 Purpose: applies symmetry, mirror, or reflection operations.
- Control: `sym_c0` `Button`
- Action: `ButtonProc_D4_symc`
- Source: `Kong_Igor_panel.ipf:2209`

### `C6`

- Summary: Average six rotations of a Fourier image around zero frequency.
- Control: `r6Rot` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2371`

### `D6`

- Summary: Average all six rotations and their reflections around zero frequency.
- Control: `r6Dih` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2375`

### `M_dia`

- Summary: `M_dia` calls `ButtonProc_Mdiag_symc`. ####.
- Control: `sym_c6` `Button`
- Action: `ButtonProc_Mdiag_symc`
- Source: `Kong_Igor_panel.ipf:2186`

### `M_offdia`

- Summary: `M_offdia` calls `ButtonProc_Moffdiag_symc`. ####.
- Control: `sym_c7` `Button`
- Action: `ButtonProc_Moffdiag_symc`
- Source: `Kong_Igor_panel.ipf:2192`

### `M0`

- Summary: Average the Fourier image with its reflection about the reference axis plus 0°.
- Control: `r6M0` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2379`

### `M30`

- Summary: Average the Fourier image with its reflection about the reference axis plus 30°.
- Control: `r6M1` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2382`

### `M60`

- Summary: Average the Fourier image with its reflection about the reference axis plus 60°.
- Control: `r6M2` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2385`

### `Mx`

- Summary: `Mx` calls `ButtonProc_Mx_symc`. ####.
- Control: `sym_c9` `Button`
- Action: `ButtonProc_Mx_symc`
- Source: `Kong_Igor_panel.ipf:2203`

### `My`

- Summary: `My` calls `ButtonProc_My_symc`. ####.
- Control: `sym_c8` `Button`
- Action: `ButtonProc_My_symc`
- Source: `Kong_Igor_panel.ipf:2197`

### `M90`

- Summary: Average the Fourier image with its reflection about the reference axis plus 90°.
- Control: `r6M3` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2388`

### `M120`

- Summary: Average the Fourier image with its reflection about the reference axis plus 120°.
- Control: `r6M4` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2391`

### `M150`

- Summary: Average the Fourier image with its reflection about the reference axis plus 150°.
- Control: `r6M5` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2394`

### `Sym. All 4`

- Summary: `Sym. All 4` runs `symmetrizeQPIdallc()` through `ButtonProc_symmetrizeQPIdallc`. applies symmetry, mirror, or reflection operations.
- Control: `sym_c1` `Button`
- Action: `ButtonProc_symmetrizeQPIdallc` -> `symmetrizeQPIdallc()`
- Source: `Kong_Igor_panel.ipf:2215`

### `Sym. All 6`

- Summary: Compare the original, C6, D6 and six individual mirror averages.
- Control: `r6DemoBtn` `Button`
- Action: `R6Btn`
- Source: `Kong_Igor_panel.ipf:2397`


<a id="pdw-domain-map"></a>
<a id="move-window-tech"></a>

## Fourier analysis → PDW Domain Map

### `Calculate Polarization`

- Summary: `Calculate Polarization` runs `findpolarizationc()` through `ButtonProc_findpolarizationc`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis; spectroscopy, superconducting-gap, or vortex-model analysis.
- Control: `Map60` `Button`
- Action: `ButtonProc_findpolarizationc` -> `findpolarizationc()`
- Source: `Kong_Igor_panel.ipf:1861`

### `PreFFT`

- Summary: `PreFFT` runs `doampfftforphase()` through `ButtonProc_doampfftforphase`. performs Fourier, filtering, phase, or lock-in processing.
- Control: `Map71` `Button`
- Action: `ButtonProc_doampfftforphase` -> `doampfftforphase()`
- Source: `Kong_Igor_panel.ipf:1833`

### `getA`

- Summary: `getA` runs `pickupPA()` through `ButtonProc_pickupPA`. Fits peaks in the interpolated transforms using cursors A and B.
- Control: `Map72` `Button`
- Action: `ButtonProc_pickupPA` -> `pickupPA()`
- Source: `Kong_Igor_panel.ipf:1837`

### `getB`

- Summary: `getB` runs `pickupPB()` through `ButtonProc_pickupPB`. Fits peaks in the interpolated transforms using cursors A and B.
- Control: `Map73` `Button`
- Action: `ButtonProc_pickupPB` -> `pickupPB()`
- Source: `Kong_Igor_panel.ipf:1841`

### `Phase DIF of 2`

- Summary: `Phase DIF of 2` runs `PhaseMap()` through `ButtonProc_PhaseMap`. performs Fourier, filtering, phase, or lock-in processing.
- Control: `Map74` `Button`
- Action: `ButtonProc_PhaseMap` -> `PhaseMap()`
- Source: `Kong_Igor_panel.ipf:1845`

### `FixBnd`

- Summary: `FixBnd` runs `correctboundPhMapc()` through `ButtonProc_PhaseMapcorrectbd`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis; spectroscopy, superconducting-gap, or vortex-model analysis; Igor wave/matrix/cube data operation.
- Control: `Map83` `Button`
- Action: `ButtonProc_PhaseMapcorrectbd` -> `correctboundPhMapc()`
- Source: `Kong_Igor_panel.ipf:1849`


<a id="pdw-related-simu"></a>

## Fourier analysis → PDW Related Simu.

### `PDW Linecut`

- Summary: `PDW Linecut` runs `SimuPDW1Dc()` through `ButtonProc_SimuPDW1Dc`. Interactive Igor procedure for Igor wave/matrix/cube data operation.
- Control: `Map60cpr09` `Button`
- Action: `ButtonProc_SimuPDW1Dc` -> `SimuPDW1Dc()`
- Source: `Kong_Igor_panel.ipf:1885`

### `OLD`

- Summary: `OLD` runs `simupdwwithw()` through `ButtonProc_simupdwwithw`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; FFT, QPI, phase, or lock-in analysis; linecut, slice, or region extraction.
- Control: `Map60cpr13` `Button`
- Action: `ButtonProc_simupdwwithw` -> `simupdwwithw()`
- Source: `Kong_Igor_panel.ipf:1889`

### `Topo. Defect`

- Summary: `Topo. Defect` runs `SIMUtopodefectc()` through `ButtonProc_SIMUtopodefectc`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; FFT, QPI, phase, or lock-in analysis; smoothing, normalization, or background removal.
- Control: `Map60cpr10` `Button`
- Action: `ButtonProc_SIMUtopodefectc` -> `SIMUtopodefectc()`
- Source: `Kong_Igor_panel.ipf:1853`

### `vortex pair`

- Summary: `vortex pair` runs `vortexantivortexsimuc()` through `ButtonProc_vortexantivortexsimuc`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis; spectroscopy, superconducting-gap, or vortex-model analysis.
- Control: `Map60cpr16` `Button`
- Action: `ButtonProc_vortexantivortexsimuc` -> `vortexantivortexsimuc()`
- Source: `Kong_Igor_panel.ipf:2110`

### `FeSC FS`

- Summary: `FeSC FS` calls `ButtonProc_FeSC_normal`. TB FeSC Fermi Surface Purpose: smooths, normalizes, or removes background/trend components.
- Control: `Map60cpr11` `Button`
- Action: `ButtonProc_FeSC_normal`
- Source: `Kong_Igor_panel.ipf:1857`

### `NbSe₂`

- Summary: `NbSe₂` runs `simuCDWc()` through `ButtonProc_simuCDWc`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis; symmetry or reflection processing; matrix resampling, scaling, or reshaping.
- Control: `Map60cpr19` `Button`
- Action: `ButtonProc_simuCDWc` -> `simuCDWc()`
- Source: `Kong_Igor_panel.ipf:2137`

### `2D PDM with 2 Gaps`

- Summary: `2D PDM with 2 Gaps` calls `ButtonProc_choiceparameterc`. Simulation of 2D gap modulation with 2 gaps
- Control: `Map60cpr21` `Button`
- Action: `ButtonProc_choiceparameterc`
- Source: `Kong_Igor_panel.ipf:2163`


<a id="lattice-simu"></a>

## Imaging and plots → Lattice Simu

### `Try Latt. Segregation`

- Summary: `Try Latt. Segregation` is a static panel control. No action procedure is attached.
- Control: `title0` `TitleBox`
- Action: None
- Source: `Kong_Igor_panel.ipf:1676`

### `Multi.Order`

- Summary: `Multi.Order` runs `SumCompOrder()` through `ButtonProc_SumCompOrder`. combines many waves/slices into a map, linecut, or averaged output.
- Control: `Map60cpr12` `Button`
- Action: `ButtonProc_SumCompOrder` -> `SumCompOrder()`
- Source: `Kong_Igor_panel.ipf:1881`

### `Old`

- Summary: `Old` runs `Makelatticedata()` through `ButtonProc_Makelatticedata`. creates new waves, maps, figures, or simulation data.
- Control: `Map69` `Button`
- Action: `ButtonProc_Makelatticedata` -> `Makelatticedata()`
- Source: `Kong_Igor_panel.ipf:1493`

### `Draw lines`

- Summary: `Draw lines` runs `appendVline()` through `ButtonProc_appendVline`. displays waves, images, contours, or graph overlays.
- Control: `Map66` `Button`
- Action: `ButtonProc_appendVline` -> `appendVline()`
- Source: `Kong_Igor_panel.ipf:2268`

### `Gr-lat`

- Summary: `Gr-lat` runs `Fitimagehoneycombc()` through `ButtonProc_Fitimagehoneycombc`. fits or extracts spectral/peak parameters.
- Control: `Map08` `Button`
- Action: `ButtonProc_Fitimagehoneycombc` -> `Fitimagehoneycombc()`
- Source: `Kong_Igor_panel.ipf:2272`

### `Tri`

- Summary: `Tri` runs `Fitimagetriangularc()` through `ButtonProc_Fitimagetriangularc`. fits or extracts spectral/peak parameters.
- Control: `Map34` `Button`
- Action: `ButtonProc_Fitimagetriangularc` -> `Fitimagetriangularc()`
- Source: `Kong_Igor_panel.ipf:2276`

### `Sq`

- Summary: `Sq` runs `Fitimagesquarec()` through `ButtonProc_Fitimagesquarec`. fits or extracts spectral/peak parameters.
- Control: `Map35` `Button`
- Action: `ButtonProc_Fitimagesquarec` -> `Fitimagesquarec()`
- Source: `Kong_Igor_panel.ipf:2280`


<a id="fix-data"></a>

## Imaging and plots → Fix Data

### `Jump1D`

- Summary: `Jump1D` runs `autoremovejump1Dc()` through `ButtonProc_dddautoremovejump1DC`. removes waves/windows/data points or cleans intermediate state.
- Control: `Symx07` `Button`
- Action: `ButtonProc_dddautoremovejump1DC` -> `autoremovejump1Dc()`
- Source: `Kong_Igor_panel.ipf:1576`

### `Pt`

- Summary: `Pt` runs `fix_map()` through `ButtonProc_fix_map`. Interactive Igor procedure in Miscellaneous_Codes.ipf.
- Control: `Symx02` `Button`
- Action: `ButtonProc_fix_map` -> `fix_map()`
- Source: `Kong_Igor_panel.ipf:1580`

### `Sgl.`

- Summary: `Sgl.` calls `ButtonProc_ddd`. Old Version
- Control: `Symx18` `Button`
- Action: `ButtonProc_ddd`
- Source: `Kong_Igor_panel.ipf:1666`

### `Jump 2D`

- Summary: `Jump 2D` runs `cnfyjc()` through `ButtonProc_cnfyjc`. Interactive Igor procedure for FFT, QPI, phase, or lock-in analysis; geometric correction, rotation, shear, drift, or strain analysis; smoothing, normalization, or background removal.
- Control: `Symx08` `Button`
- Action: `ButtonProc_cnfyjc` -> `cnfyjc()`
- Source: `Kong_Igor_panel.ipf:1584`

### `Line`

- Summary: `Line` runs `fixline()` through `ButtonProc_fixline`. Interactive Igor procedure in Miscellaneous_Codes.ipf.
- Control: `Symx04` `Button`
- Action: `ButtonProc_fixline` -> `fixline()`
- Source: `Kong_Igor_panel.ipf:1588`

### `Fix Gate Leak`

- Summary: `Fix Gate Leak` runs `correct2Dmapc()` through `ButtonProc_correct2Dmapc`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; linecut, slice, or region extraction; graph display, formatting, or window management.
- Control: `Symx10` `Button`
- Action: `ButtonProc_correct2Dmapc` -> `correct2Dmapc()`
- Source: `Kong_Igor_panel.ipf:1592`

### `Rmv. Fig Trend`

- Summary: `Rmv. Fig Trend` runs `Conslevel()` through `ButtonProc_Conslevel`. Interactive Igor procedure for graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `Symx11` `Button`
- Action: `ButtonProc_Conslevel` -> `Conslevel()`
- Source: `Kong_Igor_panel.ipf:1600`


<a id="tip-height-experiment"></a>

## Imaging and plots → Tip Height Experiment

### `Differentiate I/V`

- Summary: `Differentiate I/V` runs `diffeall()` through `ButtonProc_diffeall`. displays waves, images, contours, or graph overlays.
- Control: `Map38` `Button`
- Action: `ButtonProc_diffeall` -> `diffeall()`
- Source: `Kong_Igor_panel.ipf:2288`

### `Apply divider (single)`

- Summary: `Apply divider (single)` runs `scalewaves()` through `ButtonProc_scalewave`. resamples, rescales, pads, or changes wave dimensions.
- Control: `Map42` `Button`
- Action: `ButtonProc_scalewave` -> `scalewaves()`
- Source: `Kong_Igor_panel.ipf:2292`

### `Linecut with divider`

- Summary: `Linecut with divider` runs `rescalegroupc()` through `ButtonProc_rescalegroupc`. resamples, rescales, pads, or changes wave dimensions.
- Control: `Map43` `Button`
- Action: `ButtonProc_rescalegroupc` -> `rescalegroupc()`
- Source: `Kong_Igor_panel.ipf:2296`

### `Format wave A as B`

- Summary: `Format wave A as B` runs `madewavebytemplatec()` through `ButtonProc_madewavebytemplate`. combines many waves/slices into a map, linecut, or averaged output.
- Control: `Map46` `Button`
- Action: `ButtonProc_madewavebytemplate` -> `madewavebytemplatec()`
- Source: `Kong_Igor_panel.ipf:2304`

### `Linecut from Random`

- Summary: `Linecut from Random` runs `unevenlinepc()` through `ButtonProc_unevenlinep`. Interactive Igor procedure for Igor wave/matrix/cube data operation.
- Control: `Map44` `Button`
- Action: `ButtonProc_unevenlinep` -> `unevenlinepc()`
- Source: `Kong_Igor_panel.ipf:2300`


<a id="quick-format"></a>

## Imaging and plots → Quick Format

### `dI/dV`

- Summary: `dI/dV` calls `ButtonProc_legend_dIdV_vs_V`. displays waves, images, contours, or graph overlays.
- Control: `Symx5` `Button`
- Action: `ButtonProc_legend_dIdV_vs_V`
- Source: `Kong_Igor_panel.ipf:1893`

### `d/V`

- Summary: `d/V` calls `ButtonProc_legend_distance_vs_V`. displays waves, images, contours, or graph overlays.
- Control: `Symx6` `Button`
- Action: `ButtonProc_legend_distance_vs_V`
- Source: `Kong_Igor_panel.ipf:1897`

### `2e²/h`

- Summary: `2e²/h` calls `ButtonProc_sizedos`. Panel button callback for symmetry or reflection processing; spectroscopy, superconducting-gap, or vortex-model analysis; graph display, formatting, or window management.
- Control: `Map06` `Button`
- Action: `ButtonProc_sizedos`
- Source: `Kong_Igor_panel.ipf:1901`


<a id="format"></a>

## Imaging and plots → Format

### `Format`

- Summary: `Format` calls `ButtonProc_sizecurve`. Panel button callback for symmetry or reflection processing; linecut, slice, or region extraction; graph display, formatting, or window management.
- Control: `Map39` `Button`
- Action: `ButtonProc_sizecurve`
- Source: `Kong_Igor_panel.ipf:1905`

### `Label on`

- Summary: `Label on` calls `ButtonProc_sizecurvelableon`. Panel button callback for symmetry or reflection processing; graph display, formatting, or window management.
- Control: `Map92` `Button`
- Action: `ButtonProc_sizecurvelableon`
- Source: `Kong_Igor_panel.ipf:1913`

### `None`

- Summary: `None` calls `ButtonProc_sizecurvenone`. Panel button callback for symmetry or reflection processing; graph display, formatting, or window management.
- Control: `Map91` `Button`
- Action: `ButtonProc_sizecurvenone`
- Source: `Kong_Igor_panel.ipf:1909`


<a id="topo"></a>

## Imaging and plots → Topo

### `Topo`

- Summary: `Topo` calls `ButtonProc_sizemapauto`. Panel button callback for matrix resampling, scaling, or reshaping; graph display, formatting, or window management.
- Control: `Map00` `Button`
- Action: `ButtonProc_sizemapauto`
- Source: `Kong_Igor_panel.ipf:1929`

### `axis`

- Summary: `axis` runs `Drawarrowc()` through `ButtonProc_Drawarrowy`. Interactive Igor procedure for graph display, formatting, or window management.
- Control: `Symx33` `Button`
- Action: `ButtonProc_Drawarrowy` -> `Drawarrowc()`
- Source: `Kong_Igor_panel.ipf:2145`

### `Plan`

- Summary: `Plan` calls `ButtonProc_sizecurveplan`. Panel button callback for symmetry or reflection processing; graph display, formatting, or window management.
- Control: `Map93` `Button`
- Action: `ButtonProc_sizecurveplan`
- Source: `Kong_Igor_panel.ipf:1917`

### `Auto`

- Summary: `Auto` calls `ButtonProc_sizecurveauto`. Panel button callback for symmetry or reflection processing; graph display, formatting, or window management.
- Control: `Map94` `Button`
- Action: `ButtonProc_sizecurveauto`
- Source: `Kong_Igor_panel.ipf:1921`

### `Rect`

- Summary: `Rect` calls `ButtonProc_sizecurverect`. Panel button callback for symmetry or reflection processing; graph display, formatting, or window management.
- Control: `Map95` `Button`
- Action: `ButtonProc_sizecurverect`
- Source: `Kong_Igor_panel.ipf:1925`


<a id="adjust-on-graph"></a>

## Imaging and plots → Adjust on Graph

### `Smooth`

- Summary: `Smooth` runs `Consmoo()` through `ButtonProc_Consmoo`. Interactive Igor procedure for graph display, formatting, or window management.
- Control: `Map52` `Button`
- Action: `ButtonProc_Consmoo` -> `Consmoo()`
- Source: `Kong_Igor_panel.ipf:2078`

### `Z_color`

- Summary: `Z_color` calls `ButtonProc_Zcoloro`. Part I: from color table
- Control: `Map99` `Button`
- Action: `ButtonProc_Zcoloro`
- Source: `Kong_Igor_panel.ipf:2082`

### `OffsetXY`

- Summary: `OffsetXY` runs `Consoffset()` through `ButtonProc_Consoffset`. Interactive Igor procedure for graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `Map67` `Button`
- Action: `ButtonProc_Consoffset` -> `Consoffset()`
- Source: `Kong_Igor_panel.ipf:2090`

### `LThick`

- Summary: `LThick` runs `Conslinethick()` through `ButtonProc_Conslinethick`. Interactive Igor procedure for graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `Map96` `Button`
- Action: `ButtonProc_Conslinethick` -> `Conslinethick()`
- Source: `Kong_Igor_panel.ipf:2086`

### `active all`

- Summary: `active all` runs `Consoffsetx()` through `ButtonProc_Consactiveall`. Interactive Igor procedure for graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `Map98` `Button`
- Action: `ButtonProc_Consactiveall` -> `Consoffsetx()`
- Source: `Kong_Igor_panel.ipf:2094`

### `Vector Field Plot`

- Summary: `Vector Field Plot` runs `makevectorfieldc()` through `ButtonProc_makevectorfield`. creates new waves, maps, figures, or simulation data.
- Control: `Map60cpr15` `Button`
- Action: `ButtonProc_makevectorfield` -> `makevectorfieldc()`
- Source: `Kong_Igor_panel.ipf:2098`


<a id="arpes"></a>

## Imaging and plots → ARPES

### `EMDC`

- Summary: `EMDC` runs `EMDC_ini()` through `ButtonProc_EMDC`. Interactive Igor procedure for ARPES-style loading, plotting, or momentum conversion.
- Control: `button97` `Button`
- Action: `ButtonProc_EMDC` -> `EMDC_ini()`
- Source: `Kong_Igor_panel.ipf:1654`

### `map kz`

- Summary: `map kz` runs `kly_Kzmap()` through `ButtonProc_kly_Kzmap`. constructs a photon-energy map from at least two numbered cuts.
- Control: `lykongmap2` `Button`
- Action: `ButtonProc_kly_Kzmap` -> `kly_Kzmap()`
- Source: `Kong_Igor_panel.ipf:1223`

### `map kxky`

- Summary: `map kxky` runs `kly_mapping()` through `ButtonProc_kly_mapping`. Interactive Igor procedure for linecut, slice, or region extraction; matrix resampling, scaling, or reshaping; graph display, formatting, or window management.
- Control: `lykongmap` `Button`
- Action: `ButtonProc_kly_mapping` -> `kly_mapping()`
- Source: `Kong_Igor_panel.ipf:1214`

### `Au Fit`

- Summary: `Au Fit` calls `ButtonProc_AuFitkly`. fits or extracts spectral/peak parameters.
- Control: `AuFit` `Button`
- Action: `ButtonProc_AuFitkly`
- Source: `Kong_Igor_panel.ipf:1232`

### `kz/V before`

- Summary: `kz/V before` runs `Kz_predict()` through `ButtonProc_Kz_predict`. displays waves, images, contours, or graph overlays.
- Control: `button02` `Button`
- Action: `ButtonProc_Kz_predict` -> `Kz_predict()`
- Source: `Kong_Igor_panel.ipf:1220`

### `kz/V after`

- Summary: `kz/V after` runs `Kz_predict2()` through `ButtonProc_Kz_predict2`. displays waves, images, contours, or graph overlays.
- Control: `MBEkly2` `Button`
- Action: `ButtonProc_Kz_predict2` -> `Kz_predict2()`
- Source: `Kong_Igor_panel.ipf:1229`

### `Rescale k`

- Summary: `Rescale k` runs `renormcuts_k()` through `ButtonProc_renormcuts_k`. smooths, normalizes, or removes background/trend components.
- Control: `button00` `Button`
- Action: `ButtonProc_renormcuts_k` -> `renormcuts_k()`
- Source: `Kong_Igor_panel.ipf:1217`

### `θ to k`

- Summary: `θ to k` runs `CVT2EK_pi_renorm()` through `ButtonProc_CVT2EK_pi_renorm`. smooths, normalizes, or removes background/trend components.
- Control: `button01` `Button`
- Action: `ButtonProc_CVT2EK_pi_renorm` -> `CVT2EK_pi_renorm()`
- Source: `Kong_Igor_panel.ipf:1279`

### `Norm for map`

- Summary: `Norm for map` runs `normlizeformap()` through `ButtonProc_Normdivide`. divides each matrix in place by its corresponding value after checking the entire series.
- Control: `Normformap` `Button`
- Action: `ButtonProc_Normdivide` -> `normlizeformap()`
- Source: `Kong_Igor_panel.ipf:1235`

### `CEM kz`

- Summary: `CEM kz` runs `Kz_predict2()` through `ButtonProc_CEM2DToKZ`. displays waves, images, contours, or graph overlays.
- Control: `button116` `Button`
- Action: `ButtonProc_CEM2DToKZ` -> `Kz_predict2()`
- Source: `Kong_Igor_panel.ipf:1238`

### `MBE_1MLTime`

- Summary: `MBE_1MLTime` runs `MBE1MLTime()` through `ButtonProc_MBE1MLTime`. Interactive Igor procedure for lattice, moire, or twist-angle simulation/analysis.
- Control: `MBEkly1` `Button`
- Action: `ButtonProc_MBE1MLTime` -> `MBE1MLTime()`
- Source: `Kong_Igor_panel.ipf:1226`

### `BKG remover`

- Summary: `BKG remover` runs `bkremoverp()` through `ButtonProc_bkremover`. removes waves/windows/data points or cleans intermediate state.
- Control: `Normformap1` `Button`
- Action: `ButtonProc_bkremover` -> `bkremoverp()`
- Source: `Kong_Igor_panel.ipf:1241`


<a id="general-simu"></a>

## Models → General Simu

### `Temp convolve`

- Summary: `Temp convolve` runs `convolvetempc()` through `ButtonProc_convolvetempc`. Interactive Igor procedure for symmetry or reflection processing; graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `SMap3` `Button`
- Action: `ButtonProc_convolvetempc` -> `convolvetempc()`
- Source: `Kong_Igor_panel.ipf:2159`

### `T-conv batch`

- Summary: `T-conv batch` runs `convallc()` through `ButtonProc_convallc`. Interactive Igor procedure in General_Simu.ipf.
- Control: `SMap4` `Button`
- Action: `ButtonProc_convallc` -> `convallc()`
- Source: `Kong_Igor_panel.ipf:2168`

### `TBG`

- Summary: `TBG` runs `TBGsimu()` through `ButtonProc_TBGsimu`. Interactive Igor procedure for symmetry or reflection processing; lattice, moire, or twist-angle simulation/analysis; graph display, formatting, or window management.
- Control: `SMap5` `Button`
- Action: `ButtonProc_TBGsimu` -> `TBGsimu()`
- Source: `Kong_Igor_panel.ipf:2252`

### `TTG`

- Summary: `TTG` runs `TTGsimu()` through `ButtonProc_TTGsimu`. Interactive Igor procedure for lattice, moire, or twist-angle simulation/analysis; Igor wave/matrix/cube data operation.
- Control: `SMap6` `Button`
- Action: `ButtonProc_TTGsimu` -> `TTGsimu()`
- Source: `Kong_Igor_panel.ipf:2256`

### `A(honeycomb)`

- Summary: `A(honeycomb)` runs `Ahoneycombc()` through `ButtonProc_Honeycomb`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; lattice, moire, or twist-angle simulation/analysis.
- Control: `SMap7` `Button`
- Action: `ButtonProc_Honeycomb` -> `Ahoneycombc()`
- Source: `Kong_Igor_panel.ipf:2260`

### `Moiré STM`

- Summary: `Moiré STM` runs `GenerateMoireSquareFastc()` through `ButtonProc_GenerateMoireSquareFastc`. creates new waves, maps, figures, or simulation data.
- Control: `SMap8` `Button`
- Action: `ButtonProc_GenerateMoireSquareFastc` -> `GenerateMoireSquareFastc()`
- Source: `Kong_Igor_panel.ipf:2264`

### `RCSJ Model`

- Summary: `RCSJ Model` runs `RCSJc()` through `ButtonProc_RCSJ`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; smoothing, normalization, or background removal; graph display, formatting, or window management.
- Control: `SMap9` `Button`
- Action: `ButtonProc_RCSJ` -> `RCSJc()`
- Source: `Kong_Igor_panel.ipf:2308`

### `P(E) Theory`

- Summary: `P(E) Theory` runs `CalculateP0Ec()` through `ButtonProc_CalculateP0Ec`. Opens the P(E) panel using a 30 Ω junction environment and the pair phase integral.
- Control: `SMap0` `Button`
- Action: `ButtonProc_CalculateP0Ec` -> `CalculateP0Ec()`
- Source: `Kong_Igor_panel.ipf:2312`


<a id="triangle-lattice"></a>

## Models → Triangle Lattice

### `TBG Twist angle Map`

- Summary: `TBG Twist angle Map` runs `FFTTwistanglemap()` through `ButtonProc_FFTTwistanglemap`. Pre-FFT Purpose: performs Fourier, filtering, phase, or lock-in processing.
- Control: `Map60cpr14` `Button`
- Action: `ButtonProc_FFTTwistanglemap` -> `FFTTwistanglemap()`
- Source: `Kong_Igor_panel.ipf:2069`

### `Moiré λ`

- Summary: `Moiré λ` runs `calculateMoireLc()` through `ButtonProc_calculateMoireLc`. Interactive Igor procedure for lattice, moire, or twist-angle simulation/analysis; graph display, formatting, or window management.
- Control: `Map60cpr18` `Button`
- Action: `ButtonProc_calculateMoireLc` -> `calculateMoireLc()`
- Source: `Kong_Igor_panel.ipf:2133`


<a id="modeling"></a>

## Models → Modeling

### `Cal. Matrix H(k)`

- Summary: `Cal. Matrix H(k)` runs `automatrixTC()` through `ButtonProc_automatrixTC`. Builds a symbolic or numerical Hamiltonian from parameter waves and Pauli matrix sequences.
- Control: `Theo1` `Button`
- Action: `ButtonProc_automatrixTC` -> `automatrixTC()`
- Source: `Kong_Igor_panel.ipf:1689`

### `Plot A(k,ω)`

- Summary: `Plot A(k,ω)` runs `d3dsimu()` through `ButtonProc_d3dsimu`. Displays slices of a simulated 3D matrix using the chosen energy dimension.
- Control: `Theo3` `Button`
- Action: `ButtonProc_d3dsimu` -> `d3dsimu()`
- Source: `Kong_Igor_panel.ipf:2123`

### `FeSC-A(ω,k)+LDOS+QPI / Two bands TB`

- Summary: `FeSC-A(ω,k)+LDOS+QPI / Two bands TB` calls `ButtonProc_QPISIMUNew`. Opens a two-band calculation of FeSC spectra, LDOS and QPI.
- Control: `Theo2` `Button`
- Action: `ButtonProc_QPISIMUNew`
- Source: `Kong_Igor_panel.ipf:2114`

### `∆(1UC-FeSe)`

- Summary: `∆(1UC-FeSe)` runs `oneUCFeSegapsimu()` through `ButtonProc_oneUCFeSegapsimu`. Interactive Igor procedure for spectroscopy, superconducting-gap, or vortex-model analysis; graph display, formatting, or window management.
- Control: `Map60cpr20` `Button`
- Action: `ButtonProc_oneUCFeSegapsimu` -> `oneUCFeSegapsimu()`
- Source: `Kong_Igor_panel.ipf:2141`

### `Demo: Trace Slanted Jumping Line`

- Summary: `Demo: Trace Slanted Jumping Line` runs `Demoautormjump2DPro()` through `ButtonProc_Demoautormjump2DPro`. Interactive Igor procedure for graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `Jump1` `Button`
- Action: `ButtonProc_Demoautormjump2DPro` -> `Demoautormjump2DPro()`
- Source: `Kong_Igor_panel.ipf:1756`

### `MBS Split`

- Summary: `MBS Split` runs `eval2()` through `ButtonProc_intereractionMBS`. Interactive Igor procedure for symmetry or reflection processing; matrix resampling, scaling, or reshaping; spectroscopy, superconducting-gap, or vortex-model analysis.
- Control: `Map17` `Button`
- Action: `ButtonProc_intereractionMBS` -> `eval2()`
- Source: `Kong_Igor_panel.ipf:1708`

### `TB_Cprt`

- Summary: `TB_Cprt` runs `tbmodel()` through `ButtonProc_tbmodel`. runs a model/simulation workflow and produces calculated spectra, bands, or maps.
- Control: `Map26` `Button`
- Action: `ButtonProc_tbmodel` -> `tbmodel()`
- Source: `Kong_Igor_panel.ipf:1720`

### `TB_FeSC`

- Summary: `TB_FeSC` runs `fourbandmodel()` through `ButtonProc_tbmodelIBSC`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; matrix resampling, scaling, or reshaping; lattice, moire, or twist-angle simulation/analysis.
- Control: `Map49` `Button`
- Action: `ButtonProc_tbmodelIBSC` -> `fourbandmodel()`
- Source: `Kong_Igor_panel.ipf:1748`

### `Fano`

- Summary: `Fano` runs `fanoline()` through `ButtonProc_fanoline`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `Map50` `Button`
- Action: `ButtonProc_fanoline` -> `fanoline()`
- Source: `Kong_Igor_panel.ipf:1752`

### `Profile`

- Summary: `Profile` runs `makeu1u2()` through `ButtonProc_LFuModel`. creates new waves, maps, figures, or simulation data.
- Control: `Map09` `Button`
- Action: `ButtonProc_LFuModel` -> `makeu1u2()`
- Source: `Kong_Igor_panel.ipf:1704`

### `CdGM`

- Summary: `CdGM` runs `CdGM_Dirac_singlevortex()` through `ButtonProc_CdGMDirac`. displays waves, images, contours, or graph overlays.
- Control: `Map48` `Button`
- Action: `ButtonProc_CdGMDirac` -> `CdGM_Dirac_singlevortex()`
- Source: `Kong_Igor_panel.ipf:1744`

### `Band abinitio`

- Summary: `Band abinitio` runs `calculateband()` through `ButtonProc_calculateband`. Interactive Igor procedure in Models.ipf.
- Control: `Map36` `Button`
- Action: `ButtonProc_calculateband` -> `calculateband()`
- Source: `Kong_Igor_panel.ipf:1736`

### `dSC`

- Summary: `dSC` runs `plotdgap()` through `ButtonProc_dscgap`. Calculates the d-wave spectrum in spectra from the selected energy range, gap and broadening in meV.
- Control: `Map25` `Button`
- Action: `ButtonProc_dscgap` -> `plotdgap()`
- Source: `Kong_Igor_panel.ipf:1716`

### `CPR`

- Summary: `CPR` runs `nonsinodal()` through `ButtonProc_nonsinodal`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; linecut, slice, or region extraction; matrix resampling, scaling, or reshaping.
- Control: `Map60cpr` `Button`
- Action: `ButtonProc_nonsinodal` -> `nonsinodal()`
- Source: `Kong_Igor_panel.ipf:1780`

### `LL`

- Summary: `LL` runs `calculateLLNewc()` through `ButtonProc_predictLL`. Interactive Igor procedure for ARPES-style loading, plotting, or momentum conversion.
- Control: `Map18` `Button`
- Action: `ButtonProc_predictLL` -> `calculateLLNewc()`
- Source: `Kong_Igor_panel.ipf:1712`

### `LL DOS`

- Summary: `LL DOS` runs `makeLLspectra()` through `ButtonProc_LLDOS`. creates new waves, maps, figures, or simulation data.
- Control: `Map47` `Button`
- Action: `ButtonProc_LLDOS` -> `makeLLspectra()`
- Source: `Kong_Igor_panel.ipf:1740`

### `Stripe@FFT`

- Summary: `Stripe@FFT` runs `FFTstripesimulationc()` through `ButtonProc_FFTstripesimulationc`. performs Fourier, filtering, phase, or lock-in processing.
- Control: `Map60cpr17` `Button`
- Action: `ButtonProc_FFTstripesimulationc` -> `FFTstripesimulationc()`
- Source: `Kong_Igor_panel.ipf:2129`

### `BCSVortex line`

- Summary: `BCSVortex line` runs `DyneModbyvortex()` through `ButtonProc_Svortex`. fits or extracts spectral/peak parameters.
- Control: `Map27` `Button`
- Action: `ButtonProc_Svortex` -> `DyneModbyvortex()`
- Source: `Kong_Igor_panel.ipf:1724`

### `Ind. S/Vortex`

- Summary: `Ind. S/Vortex` runs `indivlinecut()` through `ButtonProc_S_Svortexindiv`. displays waves, images, contours, or graph overlays.
- Control: `Map29` `Button`
- Action: `ButtonProc_S_Svortexindiv` -> `indivlinecut()`
- Source: `Kong_Igor_panel.ipf:1732`

### `S/Vortex Ln`

- Summary: `S/Vortex Ln` runs `automultiSV()` through `ButtonProc_S_Svortex`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; linecut, slice, or region extraction; spectroscopy, superconducting-gap, or vortex-model analysis.
- Control: `Map28` `Button`
- Action: `ButtonProc_S_Svortex` -> `automultiSV()`
- Source: `Kong_Igor_panel.ipf:1728`

### `FeSC(M k.p)`

- Summary: `FeSC(M k.p)` calls `ButtonProc_PRB_98_214503_n`. This is the simulation of normal bands in PRB 98,214503 (2018) This is the eignevalue of equation (1)
- Control: `Map60cpr1` `Button`
- Action: `ButtonProc_PRB_98_214503_n`
- Source: `Kong_Igor_panel.ipf:1772`

### `FeSC(Γ k.p)`

- Summary: `FeSC(Γ k.p)` calls `ButtonProc_fourbandkpFeSC`. Gamma kp model used in Nat.
- Control: `Map60cpr2` `Button`
- Action: `ButtonProc_fourbandkpFeSC`
- Source: `Kong_Igor_panel.ipf:1776`


<a id="mzm-scaling"></a>

## Models → MZM Scaling

### `2D`

- Summary: `2D` runs `Batchscalingoure()` through `ButtonProc_Batchscalingoure`. Maps the MZM response over tunnel coupling and temperature at fixed poisoning strength.
- Control: `Map55` `Button`
- Action: `ButtonProc_Batchscalingoure` -> `Batchscalingoure()`
- Source: `Kong_Igor_panel.ipf:1685`

### `Scal.+Poison`

- Summary: `Scal.+Poison` runs `Batchscaling()` through `ButtonProc_MZMscaling_poison`. Calculates MZM scaling curves for a series of poisoning strengths at fixed temperature.
- Control: `Map54` `Button`
- Action: `ButtonProc_MZMscaling_poison` -> `Batchscaling()`
- Source: `Kong_Igor_panel.ipf:1681`


<a id="haldane-model"></a>

## Models → Haldane Model

### `Haldane Model`

- Summary: `Haldane Model` calls `ButtonProc_HaldaneCons`. Opens the interactive Haldane model.
- Control: `Map60cpr5` `Button`
- Action: `ButtonProc_HaldaneCons`
- Source: `Kong_Igor_panel.ipf:1760`

### `A(k,ω)`

- Summary: `A(k,ω)` calls `ButtonProc_HaldaneA`. Calculates the Haldane spectral function A(k,ω).
- Control: `Map60cpr3` `Button`
- Action: `ButtonProc_HaldaneA`
- Source: `Kong_Igor_panel.ipf:1764`

### `Ω(k)`

- Summary: `Ω(k)` calls `ButtonProc_HaldaneBC`. Calculates the Berry curvature Ω(k) of the Haldane model.
- Control: `Map60cpr4` `Button`
- Action: `ButtonProc_HaldaneBC`
- Source: `Kong_Igor_panel.ipf:1768`


<a id="chiral-majorana-mode"></a>
<a id="chiral-majorana-mode-qh-sc-tsc"></a>

## Models → Chiral Majorana mode

### `Qi-Hughes-Zhang`

- Summary: `Qi-Hughes-Zhang` runs `Cons_QHZcut2c()` through `ButtonProc_QHZ`. Sets the initial model parameters and pairing mode for the two momentum cuts.
- Control: `Map60cpr7` `Button`
- Action: `ButtonProc_QHZ` -> `Cons_QHZcut2c()`
- Source: `Kong_Igor_panel.ipf:1794`

### `Qi-Wu-Zhang`

- Summary: `Qi-Wu-Zhang` calls `ButtonProc_QWZCons`. Opens the interactive Qi-Wu-Zhang model.
- Control: `Map60cpr6` `Button`
- Action: `ButtonProc_QWZCons`
- Source: `Kong_Igor_panel.ipf:1790`

### `*(Slab)`

- Summary: `*(Slab)` calls `ButtonProc_Solveedgestate_QHZc`. Solves the Qi-Hughes-Zhang slab model.
- Control: `Map60cpr8` `Button`
- Action: `ButtonProc_Solveedgestate_QHZc`
- Source: `Kong_Igor_panel.ipf:1802`

### `*(LDOS)`

- Summary: `*(LDOS)` calls `ButtonProc_QHZLDOSCall`. Opens the energy or eigenstate index calculation for a Qi-Hughes-Zhang slab.
- Control: `Map60cpr9` `Button`
- Action: `ButtonProc_QHZLDOSCall`
- Source: `Kong_Igor_panel.ipf:1798`

### `*(A[k,ω,L])`

- Summary: `*(A[k,ω,L])` calls `ButtonProc_QHZslabcutc`. Computes a Qi-Hughes-Zhang slab spectrum with optional layer weighting.
- Control: `Map60cpr0` `Button`
- Action: `ButtonProc_QHZslabcutc`
- Source: `Kong_Igor_panel.ipf:1806`


<a id="tab-selector"></a>

## Lower-left tabs → Tab selector

### `tab_matrices`

- Summary: `tab_matrices` calls `TabProc_main`. Panel callback/helper for symmetry or reflection processing; ARPES-style loading, plotting, or momentum conversion.
- Control: `tab_matrices` `TabControl`
- Action: `TabProc_main`
- Source: `Kong_Igor_panel.ipf:880`


<a id="matrices-tab"></a>

## Lower-left tabs → Matrices tab

### `Peng's Curvature`

- Summary: `Peng's Curvature` calls `ButtonProc_curv_Zhang`. Panel button callback for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `button93` `Button`
- Action: `ButtonProc_curv_Zhang`
- Source: `Kong_Igor_panel.ipf:1187`

### `Smooth`

- Summary: `Smooth` calls `ButtonProc_smoothmat_k`. smooths, normalizes, or removes background/trend components.
- Control: `button36` `Button`
- Action: `ButtonProc_smoothmat_k` -> `smoothmat_k()`
- Source: `Kong_Igor_panel.ipf:842`

### `Sm_BS`

- Summary: `Sm_BS` runs `SmoothMat_k23()` through `ButtonProc_SmoothMat_k23`. smooths, normalizes, or removes background/trend components.
- Control: `button53` `Button`
- Action: `ButtonProc_SmoothMat_k23` -> `SmoothMat_k23()`
- Source: `Kong_Igor_panel.ipf:1268`

### `Cb all`

- Summary: `Cb all` runs `combineall()` through `ButtonProc_combineall`. combines many waves/slices into a map, linecut, or averaged output.
- Control: `button8` `Button`
- Action: `ButtonProc_combineall` -> `combineall()`
- Source: `Kong_Igor_panel.ipf:765`

### `Equiv. mat`

- Summary: `Equiv. mat` runs `transform2equiv_mat()` through `ButtonProc_trans2equiv_mat`. Interactive Igor procedure for Igor wave/matrix/cube data operation.
- Control: `button4` `Button`
- Action: `ButtonProc_trans2equiv_mat` -> `transform2equiv_mat()`
- Source: `Kong_Igor_panel.ipf:1031`

### `?`

- Summary: `?` runs `Help_tab_matrices()` through `Button_Help_tab_matrices`. Igor window/panel recreation routine for symmetry or reflection processing; geometric correction, rotation, shear, drift, or strain analysis; smoothing, normalization, or background removal.
- Control: `buttonhelptools1` `Button`
- Action: `Button_Help_tab_matrices` -> `Help_tab_matrices()`
- Source: `Kong_Igor_panel.ipf:1016`

### `2nd derivative`

- Summary: `2nd derivative` calls `ButtonProc_derivmat`. Panel button callback for linecut, slice, or region extraction.
- Control: `button21` `Button`
- Action: `ButtonProc_derivmat` -> `derivmat()`
- Source: `Kong_Igor_panel.ipf:794`

### `0 to NaN`

- Summary: `0 to NaN` calls `ButtonProc_zeronan`. Panel button callback for linecut, slice, or region extraction.
- Control: `button2001` `Button`
- Action: `ButtonProc_zeronan` -> `ZeroNaN()`
- Source: `Kong_Igor_panel.ipf:833`

### `Cb krange`

- Summary: `Cb krange` runs `comb_krange()` through `ButtonProc_comb_krange`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button7` `Button`
- Action: `ButtonProc_comb_krange` -> `comb_krange()`
- Source: `Kong_Igor_panel.ipf:762`

### `Change Stepsize`

- Summary: `Change Stepsize` is a static panel control. No action procedure is attached.
- Control: `groupstepsize` `GroupBox`
- Action: None
- Source: `Kong_Igor_panel.ipf:887`

### `New-stepsize`

- Summary: `New-stepsize` runs `new_stepsize()` through `ButtonProc_new_step`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button31` `Button`
- Action: `ButtonProc_new_step` -> `new_stepsize()`
- Source: `Kong_Igor_panel.ipf:830`

### `Rotate image`

- Summary: `Rotate image` runs `rot2d_pi()` through `ButtonProc_rot2d_pi`. applies geometric correction or extracts deformation/strain information.
- Control: `button23` `Button`
- Action: `ButtonProc_rot2d_pi` -> `rot2d_pi()`
- Source: `Kong_Igor_panel.ipf:800`

### `NaN to 0`

- Summary: `NaN to 0` calls `ButtonProc_nan0`. Panel button callback for linecut, slice, or region extraction.
- Control: `button20` `Button`
- Action: `ButtonProc_nan0` -> `Nan0()`
- Source: `Kong_Igor_panel.ipf:791`

### `Cb range`

- Summary: `Cb range` runs `combine_range()` through `ButtonProc_combine_range`. combines many waves/slices into a map, linecut, or averaged output.
- Control: `button6` `Button`
- Action: `ButtonProc_combine_range` -> `combine_range()`
- Source: `Kong_Igor_panel.ipf:759`

### `E-comb`

- Summary: `E-comb` runs `new_eres_pi()` through `ButtonProc_new_eres_pi`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button16` `Button`
- Action: `ButtonProc_new_eres_pi` -> `new_eres_pi()`
- Source: `Kong_Igor_panel.ipf:777`

### `M-comb`

- Summary: `M-comb` runs `new_kres_pi()` through `ButtonProc_new_kres_pi`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button17` `Button`
- Action: `ButtonProc_new_kres_pi` -> `new_kres_pi()`
- Source: `Kong_Igor_panel.ipf:780`

### `(mat)^n`

- Summary: `(mat)^n` runs `mat_n_pi()` through `ButtonProc_mat_n_pi`. Interactive Igor procedure for graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `button19` `Button`
- Action: `ButtonProc_mat_n_pi` -> `mat_n_pi()`
- Source: `Kong_Igor_panel.ipf:787`

### `Ln(mat)`

- Summary: `Ln(mat)` runs `ln_mat_pi()` through `ButtonProc_ln_mat_pi`. Interactive Igor procedure for graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `button18` `Button`
- Action: `ButtonProc_ln_mat_pi` -> `ln_mat_pi()`
- Source: `Kong_Igor_panel.ipf:783`

### `NaN0mat3d`

- Summary: `NaN0mat3d` runs `NaN0mat3d()` through `ButtonProc_NaN0mat3d`. Interactive Igor procedure for Igor wave/matrix/cube data operation.
- Control: `button43` `Button`
- Action: `ButtonProc_NaN0mat3d` -> `NaN0mat3d()`
- Source: `Kong_Igor_panel.ipf:858`

### `CutNaNedges`

- Summary: `CutNaNedges` runs `CutNaNedges()` through `ButtonProcCutNaNedges`. Begining of Pierre's macros Usage: run from Igor with parameters matname.
- Control: `button89` `Button`
- Action: `ButtonProcCutNaNedges` -> `CutNaNedges()`
- Source: `Kong_Igor_panel.ipf:1174`

### `Norm matrix`

- Summary: `Norm matrix` runs `normcut()` through `ButtonProc_normcut`. smooths, normalizes, or removes background/trend components.
- Control: `button41` `Button`
- Action: `ButtonProc_normcut` -> `normcut()`
- Source: `Kong_Igor_panel.ipf:975`

### `Fermi P`

- Summary: `Fermi P` runs `get_fermi_profile()` through `ButtonProc_get_fermi_profile`. extracts values, metadata, cursor information, or derived waves.
- Control: `button42` `Button`
- Action: `ButtonProc_get_fermi_profile` -> `get_fermi_profile()`
- Source: `Kong_Igor_panel.ipf:978`

### `Fix FP 1`

- Summary: `Fix FP 1` runs `adjust_to_fp()` through `Button_adjust_to_fp`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; ARPES-style loading, plotting, or momentum conversion; Igor wave/matrix/cube data operation.
- Control: `button91` `Button`
- Action: `Button_adjust_to_fp` -> `adjust_to_fp()`
- Source: `Kong_Igor_panel.ipf:1181`

### `All`

- Summary: `All` runs `adjust_all_to_fp()` through `Button_adjust_all_to_fp`. Interactive Igor procedure for ARPES-style loading, plotting, or momentum conversion.
- Control: `button92` `Button`
- Action: `Button_adjust_all_to_fp` -> `adjust_all_to_fp()`
- Source: `Kong_Igor_panel.ipf:1184`

### `ShiftNsym`

- Summary: `ShiftNsym` runs `Shift_and_sym_edc_matrix_far()` through `ButtonProc_shiftNsym`. applies symmetry, mirror, or reflection operations.
- Control: `button72` `Button`
- Action: `ButtonProc_shiftNsym` -> `Shift_and_sym_edc_matrix_far()`
- Source: `Kong_Igor_panel.ipf:1074`

### `Divide by FD`

- Summary: `Divide by FD` runs `dividematrixbyfermi()` through `ButtonProc_dividematrixbyfermi`. displays waves, images, contours, or graph overlays.
- Control: `button50` `Button`
- Action: `ButtonProc_dividematrixbyfermi` -> `dividematrixbyfermi()`
- Source: `Kong_Igor_panel.ipf:990`

### `Keep +`

- Summary: `Keep +` runs `keep_positive()` through `ButtonProc_keep_positive`. Interactive Igor procedure for Igor wave/matrix/cube data operation.
- Control: `button51` `Button`
- Action: `ButtonProc_keep_positive` -> `keep_positive()`
- Source: `Kong_Igor_panel.ipf:993`

### `Keep -`

- Summary: `Keep -` runs `keep_negative()` through `ButtonProc_keep_negative`. Interactive Igor procedure for Igor wave/matrix/cube data operation.
- Control: `button52` `Button`
- Action: `ButtonProc_keep_negative` -> `keep_negative()`
- Source: `Kong_Igor_panel.ipf:996`

### `Symmetrize EDC mat`

- Summary: `Symmetrize EDC mat` runs `sym_edc_matrix_far()` through `ButtonProc_sym_edc_matrix`. applies symmetry, mirror, or reflection operations.
- Control: `button48` `Button`
- Action: `ButtonProc_sym_edc_matrix` -> `sym_edc_matrix_far()`
- Source: `Kong_Igor_panel.ipf:984`


<a id="traces-tab"></a>

## Lower-left tabs → Traces tab

### `?`

- Summary: `?` runs `help_tab_traces()` through `Button_help_tab_traces`. Igor window/panel recreation routine for symmetry or reflection processing; geometric correction, rotation, shear, drift, or strain analysis; smoothing, normalization, or background removal.
- Control: `buttonhelptools2` `Button`
- Action: `Button_help_tab_traces` -> `help_tab_traces()`
- Source: `Kong_Igor_panel.ipf:1021`

### `Sym EDC`

- Summary: `Sym EDC` runs `sym_one_edc()` through `ButtonProc_sym_one_edc`. applies symmetry, mirror, or reflection operations.
- Control: `but_sym_edc` `Button`
- Action: `ButtonProc_sym_one_edc` -> `sym_one_edc()`
- Source: `Kong_Igor_panel.ipf:871`

### `Normwave`

- Summary: `Normwave` runs `normwave()` through `ButtonProc_normwave`. smooths, normalizes, or removes background/trend components.
- Control: `button34` `Button`
- Action: `ButtonProc_normwave` -> `normwave()`
- Source: `Kong_Igor_panel.ipf:839`

### `Copy all traces`

- Summary: `Copy all traces` runs `Copytraces()` through `ButtonProc_Copytraces`. copies, duplicates, or renames Igor waves/traces.
- Control: `button_copy_traces` `Button`
- Action: `ButtonProc_Copytraces` -> `Copytraces()`
- Source: `Kong_Igor_panel.ipf:877`

### `Rotate`

- Summary: `Rotate` runs `rot_vector()` through `ButtonProc_rot_vector`. applies geometric correction or extracts deformation/strain information.
- Control: `button47` `Button`
- Action: `ButtonProc_rot_vector` -> `rot_vector()`
- Source: `Kong_Igor_panel.ipf:981`

### `Divide by FD`

- Summary: `Divide by FD` runs `dividewavebyfermi()` through `ButtonProc_dividewavebyfermi`. displays waves, images, contours, or graph overlays.
- Control: `button49` `Button`
- Action: `ButtonProc_dividewavebyfermi` -> `dividewavebyfermi()`
- Source: `Kong_Igor_panel.ipf:987`

### `Background remover`

- Summary: `Background remover` runs `background_remover()` through `ButtonProc_openbkgndremover`. smooths, normalizes, or removes background/trend components.
- Control: `button58` `Button`
- Action: `ButtonProc_openbkgndremover` -> `background_remover()`
- Source: `Kong_Igor_panel.ipf:1005`

### `Equivalent waves`

- Summary: `Equivalent waves` runs `transform2equiv_waves()` through `ButtonProc_trans2equiv_waves`. combines many waves/slices into a map, linecut, or averaged output.
- Control: `button59` `Button`
- Action: `ButtonProc_trans2equiv_waves` -> `transform2equiv_waves()`
- Source: `Kong_Igor_panel.ipf:1008`

### `E-Resolution`

- Summary: `E-Resolution` runs `findEres()` through `ButtonProc_findEres`. Interactive Igor procedure for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `button94` `Button`
- Action: `ButtonProc_findEres` -> `findEres()`
- Source: `Kong_Igor_panel.ipf:1192`


<a id="pres-1-tab"></a>

## Lower-left tabs → Pres. 1 tab

### `Axis legend`

- Summary: `Axis legend` is a static panel control. No action procedure is attached.
- Control: `grouplegend` `GroupBox`
- Action: None
- Source: `Kong_Igor_panel.ipf:949`

### `Group of traces`

- Summary: `Group of traces` is a static panel control. No action procedure is attached.
- Control: `grouplotoftraces` `GroupBox`
- Action: None
- Source: `Kong_Igor_panel.ipf:922`

### `edccolorset`

- Summary: `edccolorset` calls `PopMenuProc_1`. Panel popup-menu callback for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `edccolorset` `PopupMenu`
- Action: `PopMenuProc_1`
- Source: `Kong_Igor_panel.ipf:919`

### `Color`

- Summary: `Color` runs `color_edc()` through `ButtonProc_color_edc`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `coloredcnow` `Button`
- Action: `ButtonProc_color_edc` -> `color_edc()`
- Source: `Kong_Igor_panel.ipf:913`

### `Int. vs KE`

- Summary: `Int. vs KE` calls `ButtonProc_legend_int_vs_KE`. Panel button callback for graph display, formatting, or window management.
- Control: `buttonintke` `Button`
- Action: `ButtonProc_legend_int_vs_KE`
- Source: `Kong_Igor_panel.ipf:931`

### `Int. vs BE`

- Summary: `Int. vs BE` calls `ButtonProc_legend_int_vs_BE`. Peng Zhang curvature end
- Control: `buttonintbe` `Button`
- Action: `ButtonProc_legend_int_vs_BE`
- Source: `Kong_Igor_panel.ipf:928`

### `inversecoloredc`

- Summary: `inversecoloredc` calls `PopMenuProc_2`. Panel popup-menu callback for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `inversecoloredc` `PopupMenu`
- Action: `PopMenuProc_2`
- Source: `Kong_Igor_panel.ipf:916`

### `popuptest`

- Summary: `popuptest` calls `PopMenuProc_more2`. end check if a wave on the graph
- Control: `popuptest` `PopupMenu`
- Action: `PopMenuProc_more2`
- Source: `Kong_Igor_panel.ipf:1563`

### `Color`

- Summary: `Color` runs `color_edc_more2()` through `ButtonProc_color_edc_more2`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `C` `Button`
- Action: `ButtonProc_color_edc_more2` -> `color_edc_more2()`
- Source: `Kong_Igor_panel.ipf:1566`

### `BE vs θ`

- Summary: `BE vs θ` calls `ButtonProc_legend_BE_vs_angle`. Panel button callback for graph display, formatting, or window management.
- Control: `buttonbeangle` `Button`
- Action: `ButtonProc_legend_BE_vs_angle`
- Source: `Kong_Igor_panel.ipf:934`

### `KE vs θ`

- Summary: `KE vs θ` calls `ButtonProc_legend_KE_vs_angle`. Panel button callback for graph display, formatting, or window management.
- Control: `buttonKEangle` `Button`
- Action: `ButtonProc_legend_KE_vs_angle`
- Source: `Kong_Igor_panel.ipf:937`

### `SpectrumBlack`

- Summary: `SpectrumBlack` runs `colormatmorevvline()` through `SetVarProc_colormatmorevvline`. Function for matrix resampling, scaling, or reshaping; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `setvarsetciu1` `SetVariable`
- Action: `SetVarProc_colormatmorevvline` -> `colormatmorevvline()`
- Source: `Kong_Igor_panel.ipf:1627`

### `BE vs Momentum (π/a)`

- Summary: `BE vs Momentum (π/a)` calls `ButtonProc_legendBEvsmompia`. Panel button callback for symmetry or reflection processing; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `buttonBEvsmom_pi` `Button`
- Action: `ButtonProc_legendBEvsmompia`
- Source: `Kong_Igor_panel.ipf:940`

### `BE vs Momentum (Å⁻¹)`

- Summary: `BE vs Momentum (Å⁻¹)` calls `ButtonProc_legendBEvsmomang`. Panel button callback for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `buttonBEvsmom_pi1` `Button`
- Action: `ButtonProc_legendBEvsmomang`
- Source: `Kong_Igor_panel.ipf:945`

### `popupthicks_inout`

- Summary: `popupthicks_inout` calls `PopMenuProc_6`. Panel popup-menu callback for graph display, formatting, or window management.
- Control: `popupthicks_inout` `PopupMenu`
- Action: `PopMenuProc_6`
- Source: `Kong_Igor_panel.ipf:957`

### `EF line (image)`

- Summary: `EF line (image)` runs `put_fermi_image()` through `ButtonProc_put_fermi_image`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `buttonEFimage` `Button`
- Action: `ButtonProc_put_fermi_image` -> `put_fermi_image()`
- Source: `Kong_Igor_panel.ipf:910`

### `EF line (EDC)`

- Summary: `EF line (EDC)` runs `put_fermi_edc()` through `ButtonProc_put_fermi_edc`. Interactive Igor procedure for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management; Igor wave/matrix/cube data operation.
- Control: `buttonefedc` `Button`
- Action: `ButtonProc_put_fermi_edc` -> `put_fermi_edc()`
- Source: `Kong_Igor_panel.ipf:907`

### `ConstOff`

- Summary: `ConstOff` calls `ButtonProc_ConstOffset`. Panel button callback for linecut, slice, or region extraction.
- Control: `button14` `Button`
- Action: `ButtonProc_ConstOffset` -> `constantoffset_n()`
- Source: `Kong_Igor_panel.ipf:747`

### `mirror_onoff`

- Summary: `mirror_onoff` calls `PopMenuProc_mirroronoff`. applies symmetry, mirror, or reflection operations.
- Control: `mirror_onoff` `PopupMenu`
- Action: `PopMenuProc_mirroronoff`
- Source: `Kong_Igor_panel.ipf:954`

### `Auto axes`

- Summary: `Auto axes` calls `Button_set_auto_axis`. Panel callback/helper for graph display, formatting, or window management.
- Control: `button90` `Button`
- Action: `Button_set_auto_axis`
- Source: `Kong_Igor_panel.ipf:1178`


<a id="2-tab"></a>

## Lower-left tabs → 2 tab

In Matrix color scale, click Capture with the image graph in front. The top slider sets the upper color limit and the bottom slider sets the lower limit. Moving one keeps the other at its last setting. Find the color-table number at the upper right. In a blank template, σ starts at 3.

### `σ`

- Summary: `σ` calls `SetVarProc_changeds`. modifygraph display range follow times sigma modifygraph display range follow times sigma
- Control: `setvargrnum1` `SetVariable`
- Action: `SetVarProc_changeds`
- Source: `Kong_Igor_panel.ipf:1559`

### `dvg_bwr_20_95_c54`

- Summary: `dvg_bwr_20_95_c54` calls `SetVarProc_colormatmorevv`. Selects a color table by number in the upper-right field of Matrix color scale.
- Control: `setvarsetciu` `SetVariable`
- Action: `SetVarProc_colormatmorevv`
- Source: `Kong_Igor_panel.ipf:1622`

### `Matrix color scale`

- Summary: `Matrix color scale` is a static panel control. No action procedure is attached.
- Control: `Matcolorscalegroup` `GroupBox`
- Action: None
- Source: `Kong_Igor_panel.ipf:1124`

### `popupmatcolor`

- Summary: `popupmatcolor` calls `PopMenuProc_colormat`. Panel popup-menu callback for linecut, slice, or region extraction; graph display, formatting, or window management.
- Control: `popupmatcolor` `PopupMenu`
- Action: `PopMenuProc_colormat`
- Source: `Kong_Igor_panel.ipf:1118`

### `popupinvmatcolor`

- Summary: `popupinvmatcolor` calls `PopMenuProc_colormatinv`. Panel popup-menu callback for linecut, slice, or region extraction; matrix resampling, scaling, or reshaping; graph display, formatting, or window management.
- Control: `popupinvmatcolor` `PopupMenu`
- Action: `PopMenuProc_colormatinv`
- Source: `Kong_Igor_panel.ipf:1121`

### `Capture`

- Summary: `Capture` runs `Capturename()` through `ButtonProc_Capturename`. Reads the selected image and its color limits for Matrix color scale on tab 2.
- Control: `button74` `Button`
- Action: `ButtonProc_Capturename` -> `Capturename()`
- Source: `Kong_Igor_panel.ipf:1080`

### `#`

- Summary: `#` is a static panel control. No action procedure is attached.
- Control: `setvargrnum` `SetVariable`
- Action: None
- Source: `Kong_Igor_panel.ipf:1084`

### `popuptest1`

- Summary: `popuptest1` calls `PopMenuProc_colormatmore2`. Panel popup-menu callback for linecut, slice, or region extraction; graph display, formatting, or window management.
- Control: `popuptest1` `PopupMenu`
- Action: `PopMenuProc_colormatmore2`
- Source: `Kong_Igor_panel.ipf:1569`

### `Cap#G*`

- Summary: `Cap#G*` runs `Capturename_child()` through `ButtonProc_Capturename_child`. copies, duplicates, or renames Igor waves/traces.
- Control: `buttoncg` `Button`
- Action: `ButtonProc_Capturename_child` -> `Capturename_child()`
- Source: `Kong_Igor_panel.ipf:2119`

### `FFT`

- Summary: `FFT` runs `colorFFT()` through `ButtonProc_colorFFT`. performs Fourier, filtering, phase, or lock-in processing.
- Control: `button96` `Button`
- Action: `ButtonProc_colorFFT` -> `colorFFT()`
- Source: `Kong_Igor_panel.ipf:1556`

### `Cycle Color`

- Summary: `Cycle Color` runs `cyclecolorwavec()` through `ButtonProc_cyclecolorwavec`. combines many waves/slices into a map, linecut, or averaged output.
- Control: `b98` `Button`
- Action: `ButtonProc_cyclecolorwavec` -> `cyclecolorwavec()`
- Source: `Kong_Igor_panel.ipf:2106`

### `A`

- Summary: `A` calls `Button_image_auto_up`. Panel callback/helper for linecut, slice, or region extraction; graph display, formatting, or window management.
- Control: `button_a_up` `Button`
- Action: `Button_image_auto_up`
- Source: `Kong_Igor_panel.ipf:1097`

### `0`

- Summary: `0` calls `Button_image_0_up`. Panel callback/helper for linecut, slice, or region extraction; graph display, formatting, or window management.
- Control: `button_0_up` `Button`
- Action: `Button_image_0_up`
- Source: `Kong_Igor_panel.ipf:1105`

### `topimagetop`

- Summary: `topimagetop` calls `SliderProc_topmax`. Sets the upper color limit while keeping the last lower limit.
- Control: `topimagetop` `Slider`
- Action: `SliderProc_topmax`
- Source: `Kong_Igor_panel.ipf:1088`

### `Auto`

- Summary: `Auto` calls `Button_image_auto_both`. Panel callback/helper for linecut, slice, or region extraction; graph display, formatting, or window management.
- Control: `button_a_both` `Button`
- Action: `Button_image_auto_both`
- Source: `Kong_Igor_panel.ipf:1113`

### `A`

- Summary: `A` calls `Button_image_auto_down`. Panel callback/helper for linecut, slice, or region extraction; graph display, formatting, or window management.
- Control: `button_a_down` `Button`
- Action: `Button_image_auto_down`
- Source: `Kong_Igor_panel.ipf:1101`

### `0`

- Summary: `0` calls `Button_image_0_down`. Panel callback/helper for linecut, slice, or region extraction; graph display, formatting, or window management.
- Control: `button_0_down` `Button`
- Action: `Button_image_0_down`
- Source: `Kong_Igor_panel.ipf:1109`

### `topimagebot`

- Summary: `topimagebot` calls `SliderProc_topmin`. Sets the lower color limit while keeping the last upper limit.
- Control: `topimagebot` `Slider`
- Action: `SliderProc_topmin`
- Source: `Kong_Igor_panel.ipf:1093`


<a id="miscellaneous-tab"></a>

## Lower-left tabs → Miscellaneous tab

### `Find Dispersion`

- Summary: `Find Dispersion` is a static panel control. No action procedure is attached.
- Control: `groupfinddispersion` `GroupBox`
- Action: None
- Source: `Kong_Igor_panel.ipf:897`

### `?`

- Summary: `?` runs `Help_tab_Misc()` through `Button_Help_tab_Misc`. Igor window/panel recreation routine for geometric correction, rotation, shear, drift, or strain analysis; smoothing, normalization, or background removal; graph display, formatting, or window management.
- Control: `buttonhelptools4` `Button`
- Action: `Button_Help_tab_Misc` -> `Help_tab_Misc()`
- Source: `Kong_Igor_panel.ipf:1026`

### `Save and load`

- Summary: `Save and load` is a static panel control. No action procedure is attached.
- Control: `groupsaveload` `GroupBox`
- Action: None
- Source: `Kong_Igor_panel.ipf:892`

### `Give area`

- Summary: `Give area` runs `give_area()` through `ButtonProc_give_area`. Interactive Igor procedure for Nanonis/OMICRON STM data loading or map conversion; smoothing, normalization, or background removal; lattice, moire, or twist-angle simulation/analysis.
- Control: `button37` `Button`
- Action: `ButtonProc_give_area` -> `give_area()`
- Source: `Kong_Igor_panel.ipf:846`

### `V-`

- Summary: `V-` runs `finddispersion_min()` through `ButtonProc_finddispersion_min`. displays waves, images, contours, or graph overlays.
- Control: `button38` `Button`
- Action: `ButtonProc_finddispersion_min` -> `finddispersion_min()`
- Source: `Kong_Igor_panel.ipf:849`

### `H-`

- Summary: `H-` runs `finddispersionHD_min()` through `ButtonProc_finddispersionHD_min`. displays waves, images, contours, or graph overlays.
- Control: `button39` `Button`
- Action: `ButtonProc_finddispersionHD_min` -> `finddispersionHD_min()`
- Source: `Kong_Igor_panel.ipf:852`

### `V+`

- Summary: `V+` runs `finddispersion_plus()` through `ButtonProc_finddispersion_plus`. displays waves, images, contours, or graph overlays.
- Control: `button55` `Button`
- Action: `ButtonProc_finddispersion_plus` -> `finddispersion_plus()`
- Source: `Kong_Igor_panel.ipf:999`

### `H+`

- Summary: `H+` runs `finddispersionHD_plus()` through `ButtonProc_finddispersionHDplus`. displays waves, images, contours, or graph overlays.
- Control: `button56` `Button`
- Action: `ButtonProc_finddispersionHDplus` -> `finddispersionHD_plus()`
- Source: `Kong_Igor_panel.ipf:1002`

### `File 2 wave`

- Summary: `File 2 wave` runs `file2wave()` through `ButtonProc_file2wave`. saves, exports, or converts data between files and Igor waves.
- Control: `button12` `Button`
- Action: `ButtonProc_file2wave` -> `file2wave()`
- Source: `Kong_Igor_panel.ipf:768`

### `Wave 2 file`

- Summary: `Wave 2 file` runs `wave2file()` through `ButtonProc_wave2file`. saves, exports, or converts data between files and Igor waves.
- Control: `button13` `Button`
- Action: `ButtonProc_wave2file` -> `wave2file()`
- Source: `Kong_Igor_panel.ipf:771`

### `AVG_tool`

- Summary: `AVG_tool` runs `AVG_ini()` through `ButtonProcAVG_tool`. Interactive Igor procedure in Pierre's Template.ipf.
- Control: `button95` `Button`
- Action: `ButtonProcAVG_tool` -> `AVG_ini()`
- Source: `Kong_Igor_panel.ipf:1196`

### `Bands table`

- Summary: `Bands table` runs `Point_reader()` through `ButtonProc_showpntreader`. extracts values, metadata, cursor information, or derived waves.
- Control: `button40` `Button`
- Action: `ButtonProc_showpntreader` -> `Point_reader()`
- Source: `Kong_Igor_panel.ipf:855`

### `Wave2file (no kill)`

- Summary: `Wave2file (no kill)` runs `wave2filenokill()` through `ButtonProc_wave2filenokill`. saves, exports, or converts data between files and Igor waves.
- Control: `button15` `Button`
- Action: `ButtonProc_wave2filenokill` -> `wave2filenokill()`
- Source: `Kong_Igor_panel.ipf:774`

### `Rm linear bkgnd`

- Summary: `Rm linear bkgnd` is a static panel control. No action procedure is attached.
- Control: `groupRmback` `GroupBox`
- Action: None
- Source: `Kong_Igor_panel.ipf:902`

### `RGB image`

- Summary: `RGB image` is a static panel control. No action procedure is attached.
- Control: `groupimage` `GroupBox`
- Action: None
- Source: `Kong_Igor_panel.ipf:1043`

### `EDC`

- Summary: `EDC` runs `Remove_simplebgnd_edc()` through `ButtonProc_Rm_simplebgnd_edc`. removes waves/windows/data points or cleans intermediate state.
- Control: `but_rm_simpleedc` `Button`
- Action: `ButtonProc_Rm_simplebgnd_edc` -> `Remove_simplebgnd_edc()`
- Source: `Kong_Igor_panel.ipf:865`

### `Matrix`

- Summary: `Matrix` runs `Remove_simplebgnd_mat()` through `ButtonProc_Rm_simplebgnd_mat`. removes waves/windows/data points or cleans intermediate state.
- Control: `but_rm_mat` `Button`
- Action: `ButtonProc_Rm_simplebgnd_mat` -> `Remove_simplebgnd_mat()`
- Source: `Kong_Igor_panel.ipf:868`

### `Flip`

- Summary: `Flip` runs `Flip_digimage()` through `ButtonProc_FlipRGBimage`. displays waves, images, contours, or graph overlays.
- Control: `button10` `Button`
- Action: `ButtonProc_FlipRGBimage` -> `Flip_digimage()`
- Source: `Kong_Igor_panel.ipf:1034`

### `Image2RGB`

- Summary: `Image2RGB` runs `color_digimage()` through `ButtonProc_RGBimagetoRGB`. displays waves, images, contours, or graph overlays.
- Control: `button60` `Button`
- Action: `ButtonProc_RGBimagetoRGB` -> `color_digimage()`
- Source: `Kong_Igor_panel.ipf:1037`

### `RGB2Int`

- Summary: `RGB2Int` runs `Intensity_digimage()` through `ButtonProc_RGBimagetoIntensity`. displays waves, images, contours, or graph overlays.
- Control: `button61` `Button`
- Action: `ButtonProc_RGBimagetoIntensity` -> `Intensity_digimage()`
- Source: `Kong_Igor_panel.ipf:1040`

### `Extract Image Data From Paper`

- Summary: `Extract Image Data From Paper` runs `Intensity_digimage2()` through `ButtonProc_RGBimagetoIntensity2`. displays waves, images, contours, or graph overlays.
- Control: `button73` `Button`
- Action: `ButtonProc_RGBimagetoIntensity2` -> `Intensity_digimage2()`
- Source: `Kong_Igor_panel.ipf:1632`


<a id="hidden-controls"></a>
<a id="general-nearby-controls"></a>

## Other controls → Hidden controls

### `buttonhelptools3`

- Summary: `buttonhelptools3` is a static panel control. No action procedure is attached.
- Control: `buttonhelptools3` `Button`
- Action: None
- Source: `Kong_Igor_panel.ipf:1483`

### `Mat3D`

- Summary: `Mat3D` runs `mat3d_pi()` through `ButtonProc_mat3d_pi`. Begining of Pierre's macros Usage: run interactively from Igor or from a panel callback.
- Control: `button_mat3d_pi` `Button`
- Action: `ButtonProc_mat3d_pi` -> `mat3d_pi()`
- Source: `Kong_Igor_panel.ipf:753`

### `1chunkcut`

- Summary: `1chunkcut` runs `Make_onechunkcut()` through `ButtonProc_Make_onechunkcut`. creates new waves, maps, figures, or simulation data.
- Control: `button66` `Button`
- Action: `ButtonProc_Make_onechunkcut` -> `Make_onechunkcut()`
- Source: `Kong_Igor_panel.ipf:1056`

### `Table`

- Summary: `Table` runs `make_table_hv_kz()` through `ButtonProc_make_table_hv_kz`. creates new waves, maps, figures, or simulation data.
- Control: `button75` `Button`
- Action: `ButtonProc_make_table_hv_kz` -> `make_table_hv_kz()`
- Source: `Kong_Igor_panel.ipf:1129`

### `-->Plot`

- Summary: `-->Plot` runs `initmat3d()` through `ButtonProc_mat3dfsploter`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button5` `Button`
- Action: `ButtonProc_mat3dfsploter` -> `initmat3d()`
- Source: `Kong_Igor_panel.ipf:756`

### `All Ckts`

- Summary: `All Ckts` runs `Make_allchunkcuts()` through `ButtonProc_Make_allchunkcuts`. creates new waves, maps, figures, or simulation data.
- Control: `button67` `Button`
- Action: `ButtonProc_Make_allchunkcuts` -> `Make_allchunkcuts()`
- Source: `Kong_Igor_panel.ipf:1059`

### `-->Plot`

- Summary: `-->Plot` runs `initmat3d()` through `ButtonProc_mat3dfsploter`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button81` `Button`
- Action: `ButtonProc_mat3dfsploter` -> `initmat3d()`
- Source: `Kong_Igor_panel.ipf:1147`

### `Mat3dk`

- Summary: `Mat3dk` runs `mat3dk_pi()` through `ButtonProc_mat3dk_pi`. Interactive Igor procedure for ARPES-style loading, plotting, or momentum conversion; Igor wave/matrix/cube data operation.
- Control: `button27` `Button`
- Action: `ButtonProc_mat3dk_pi` -> `mat3dk_pi()`
- Source: `Kong_Igor_panel.ipf:820`

### `Mat3dk`

- Summary: `Mat3dk` runs `make_mat3dk()` through `ButtonProc_make_mat3dk`. creates new waves, maps, figures, or simulation data.
- Control: `button63` `Button`
- Action: `ButtonProc_make_mat3dk` -> `make_mat3dk()`
- Source: `Kong_Igor_panel.ipf:1047`

### `->Plot`

- Summary: `->Plot` runs `initmat3dk()` through `ButtonProc_mat3dkfsploter`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button22` `Button`
- Action: `ButtonProc_mat3dkfsploter` -> `initmat3dk()`
- Source: `Kong_Igor_panel.ipf:797`

### `Q`

- Summary: `Q` runs `mat3dkrot()` through `ButtonProc_mat3dkrot`. applies geometric correction or extracts deformation/strain information.
- Control: `button85` `Button`
- Action: `ButtonProc_mat3dkrot` -> `mat3dkrot()`
- Source: `Kong_Igor_panel.ipf:1159`

### `Mk List`

- Summary: `Mk List` runs `Generate_chunklist()` through `ButtonProc_Generate_chunklist`. creates new waves, maps, figures, or simulation data.
- Control: `button68` `Button`
- Action: `ButtonProc_Generate_chunklist` -> `Generate_chunklist()`
- Source: `Kong_Igor_panel.ipf:1062`

### `3dVD`

- Summary: `3dVD` runs `mat3dVD_pi()` through `ButtonProc_mat3dVD_pi`. Interactive Igor procedure for smoothing, normalization, or background removal; Igor wave/matrix/cube data operation.
- Control: `button24` `Button`
- Action: `ButtonProc_mat3dVD_pi` -> `mat3dVD_pi()`
- Source: `Kong_Igor_panel.ipf:803`

### `Map hv`

- Summary: `Map hv` runs `CVT2K_vs_hv()` through `ButtonProc_CVT2K_vs_hv`. Interactive Igor procedure for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `button76` `Button`
- Action: `ButtonProc_CVT2K_vs_hv` -> `CVT2K_vs_hv()`
- Source: `Kong_Igor_panel.ipf:1132`

### `C`

- Summary: `C` runs `mat3dVC_pi()` through `ButtonProc_mat3dVC_pi`. Interactive Igor procedure for smoothing, normalization, or background removal; Igor wave/matrix/cube data operation.
- Control: `button112` `Button`
- Action: `ButtonProc_mat3dVC_pi` -> `mat3dVC_pi()`
- Source: `Kong_Igor_panel.ipf:1202`

### `-->Plot`

- Summary: `-->Plot` runs `initmat3dVD()` through `ButtonProc_mat3dVDfsploter`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button30` `Button`
- Action: `ButtonProc_mat3dVDfsploter` -> `initmat3dVD()`
- Source: `Kong_Igor_panel.ipf:824`

### `-->mat3d`

- Summary: `-->mat3d` calls `ButtonDuplicate_hvmat3d`. copies, duplicates, or renames Igor waves/traces.
- Control: `button78` `Button`
- Action: `ButtonDuplicate_hvmat3d`
- Source: `Kong_Igor_panel.ipf:1138`

### `Mat3dkVD`

- Summary: `Mat3dkVD` runs `mat3dkVD_pi()` through `ButtonProc_mat3dkVD_pi`. Interactive Igor procedure for ARPES-style loading, plotting, or momentum conversion; Igor wave/matrix/cube data operation.
- Control: `button25` `Button`
- Action: `ButtonProc_mat3dkVD_pi` -> `mat3dkVD_pi()`
- Source: `Kong_Igor_panel.ipf:806`

### `Mat3dkVD`

- Summary: `Mat3dkVD` runs `make_mat3dkVD()` through `ButtonProc_make_mat3dkVD`. creates new waves, maps, figures, or simulation data.
- Control: `button64` `Button`
- Action: `ButtonProc_make_mat3dkVD` -> `make_mat3dkVD()`
- Source: `Kong_Igor_panel.ipf:1050`

### `VD`

- Summary: `VD` runs `mat3dVD_pi()` through `ButtonProc_mat3dVD_pi`. Interactive Igor procedure for smoothing, normalization, or background removal; Igor wave/matrix/cube data operation.
- Control: `button80` `Button`
- Action: `ButtonProc_mat3dVD_pi` -> `mat3dVD_pi()`
- Source: `Kong_Igor_panel.ipf:1144`

### `C`

- Summary: `C` runs `mat3dVC_pi()` through `ButtonProc_mat3dVC_pi`. Interactive Igor procedure for smoothing, normalization, or background removal; Igor wave/matrix/cube data operation.
- Control: `button114` `Button`
- Action: `ButtonProc_mat3dVC_pi` -> `mat3dVC_pi()`
- Source: `Kong_Igor_panel.ipf:1208`

### `->Plot`

- Summary: `->Plot` runs `initmat3dkVD()` through `ButtonProc_mat3dkVDfsploter`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button26` `Button`
- Action: `ButtonProc_mat3dkVDfsploter` -> `initmat3dkVD()`
- Source: `Kong_Igor_panel.ipf:810`

### `-->Plot`

- Summary: `-->Plot` runs `initmat3dVD()` through `ButtonProc_mat3dVDfsploter`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button82` `Button`
- Action: `ButtonProc_mat3dVDfsploter` -> `initmat3dVD()`
- Source: `Kong_Igor_panel.ipf:1150`

### `Q`

- Summary: `Q` runs `mat3dkVDrot()` through `ButtonProc_mat3dkVDrot`. applies geometric correction or extracts deformation/strain information.
- Control: `button86` `Button`
- Action: `ButtonProc_mat3dkVDrot` -> `mat3dkVDrot()`
- Source: `Kong_Igor_panel.ipf:1163`

### `Deriv1`

- Summary: `Deriv1` runs `deriv_1chunkcut()` through `ButtonProc_deriv_1chunkcut`. Interactive Igor procedure for linecut, slice, or region extraction; smoothing, normalization, or background removal.
- Control: `button69` `Button`
- Action: `ButtonProc_deriv_1chunkcut` -> `deriv_1chunkcut()`
- Source: `Kong_Igor_panel.ipf:1065`

### `Deriv all`

- Summary: `Deriv all` runs `deriv_allchunkcut()` through `ButtonProc_deriv_allchunkcut`. Interactive Igor procedure for linecut, slice, or region extraction; smoothing, normalization, or background removal.
- Control: `button70` `Button`
- Action: `ButtonProc_deriv_allchunkcut` -> `deriv_allchunkcut()`
- Source: `Kong_Igor_panel.ipf:1068`

### `3dHD`

- Summary: `3dHD` runs `mat3dHD_pi()` through `ButtonProc_mat3dHD_pi`. Interactive Igor procedure for smoothing, normalization, or background removal; Igor wave/matrix/cube data operation.
- Control: `but_mat3dHD` `Button`
- Action: `ButtonProc_mat3dHD_pi` -> `mat3dHD_pi()`
- Source: `Kong_Igor_panel.ipf:862`

### `Map kz`

- Summary: `Map kz` runs `CVT2K_vs_kz()` through `ButtonProc_CVT2K_vs_kz`. hv mapping project Usage: run from Igor with parameters slitorientation, Vzero, kzgridfactor.
- Control: `button77` `Button`
- Action: `ButtonProc_CVT2K_vs_kz` -> `CVT2K_vs_kz()`
- Source: `Kong_Igor_panel.ipf:1135`

### `C`

- Summary: `C` runs `mat3dHC_pi()` through `ButtonProc_mat3dHC_pi`. Interactive Igor procedure for smoothing, normalization, or background removal; Igor wave/matrix/cube data operation.
- Control: `button113` `Button`
- Action: `ButtonProc_mat3dHC_pi` -> `mat3dHC_pi()`
- Source: `Kong_Igor_panel.ipf:1205`

### `-->mat3d`

- Summary: `-->mat3d` calls `ButtonDuplicate_kzmat3d`. copies, duplicates, or renames Igor waves/traces.
- Control: `button79` `Button`
- Action: `ButtonDuplicate_kzmat3d`
- Source: `Kong_Igor_panel.ipf:1141`

### `-->Plot`

- Summary: `-->Plot` runs `initmat3dHD()` through `ButtonProc_mat3dHDfsploter`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button44` `Button`
- Action: `ButtonProc_mat3dHDfsploter` -> `initmat3dHD()`
- Source: `Kong_Igor_panel.ipf:827`

### `HD`

- Summary: `HD` runs `mat3dHD_pi()` through `ButtonProc_mat3dHD_pi`. Interactive Igor procedure for smoothing, normalization, or background removal; Igor wave/matrix/cube data operation.
- Control: `button83` `Button`
- Action: `ButtonProc_mat3dHD_pi` -> `mat3dHD_pi()`
- Source: `Kong_Igor_panel.ipf:1153`

### `C`

- Summary: `C` runs `mat3dHC_pi()` through `ButtonProc_mat3dHC_pi`. Interactive Igor procedure for smoothing, normalization, or background removal; Igor wave/matrix/cube data operation.
- Control: `button115` `Button`
- Action: `ButtonProc_mat3dHC_pi` -> `mat3dHC_pi()`
- Source: `Kong_Igor_panel.ipf:1211`

### `->Plot`

- Summary: `->Plot` runs `initmat3dkHD()` through `ButtonProc_mat3dkHDfsploter`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button46` `Button`
- Action: `ButtonProc_mat3dkHDfsploter` -> `initmat3dkHD()`
- Source: `Kong_Igor_panel.ipf:817`

### `-->Plot`

- Summary: `-->Plot` runs `initmat3dHD()` through `ButtonProc_mat3dHDfsploter`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; Igor wave/matrix/cube data operation.
- Control: `button84` `Button`
- Action: `ButtonProc_mat3dHDfsploter` -> `initmat3dHD()`
- Source: `Kong_Igor_panel.ipf:1156`

### `Q`

- Summary: `Q` runs `mat3dkHDrot()` through `ButtonProc_mat3dkHDrot`. applies geometric correction or extracts deformation/strain information.
- Control: `button87` `Button`
- Action: `ButtonProc_mat3dkHDrot` -> `mat3dkHDrot()`
- Source: `Kong_Igor_panel.ipf:1167`

### `Mat3dkHD`

- Summary: `Mat3dkHD` runs `mat3dkHD_pi()` through `ButtonProc_mat3dkHD_pi`. Interactive Igor procedure for ARPES-style loading, plotting, or momentum conversion; Igor wave/matrix/cube data operation.
- Control: `button45` `Button`
- Action: `ButtonProc_mat3dkHD_pi` -> `mat3dkHD_pi()`
- Source: `Kong_Igor_panel.ipf:813`

### `Mat3dkHD`

- Summary: `Mat3dkHD` runs `make_mat3dkHD()` through `ButtonProc_make_mat3dkHD`. creates new waves, maps, figures, or simulation data.
- Control: `button65` `Button`
- Action: `ButtonProc_make_mat3dkHD` -> `make_mat3dkHD()`
- Source: `Kong_Igor_panel.ipf:1053`

### `Sym hv`

- Summary: `Sym hv` runs `symmat3dhv()` through `ButtonProc_symmat3dhv`. applies symmetry, mirror, or reflection operations.
- Control: `button111` `Button`
- Action: `ButtonProc_symmat3dhv` -> `symmat3dhv()`
- Source: `Kong_Igor_panel.ipf:1199`

### `θ2k`

- Summary: `θ2k` runs `CVT2EK_exact1cut()` through `ButtonProc_CVT2EK_exact1cut`. Interactive Igor procedure for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management.
- Control: `button108` `Button`
- Action: `ButtonProc_CVT2EK_exact1cut` -> `CVT2EK_exact1cut()`
- Source: `Kong_Igor_panel.ipf:1077`

### `θ to k`

- Summary: `θ to k` runs `CVT2EK_pi()` through `ButtonProc_CVT2EK`. Interactive Igor procedure for matrix resampling, scaling, or reshaping; ARPES-style loading, plotting, or momentum conversion; Igor wave/matrix/cube data operation.
- Control: `button100` `Button`
- Action: `ButtonProc_CVT2EK` -> `CVT2EK_pi()`
- Source: `Kong_Igor_panel.ipf:1276`

### `Cut Image`

- Summary: `Cut Image` calls `ButtonProc_Makecutimage`. creates new waves, maps, figures, or simulation data.
- Control: `button_Generatecut` `Button`
- Action: `ButtonProc_Makecutimage` -> `Makecutimage_pi()`
- Source: `Kong_Igor_panel.ipf:750`

### `All cuts`

- Summary: `All cuts` runs `allcuts()` through `ButtonProc_allcuts`. Interactive Igor procedure for linecut, slice, or region extraction; graph display, formatting, or window management.
- Control: `button32` `Button`
- Action: `ButtonProc_allcuts` -> `allcuts()`
- Source: `Kong_Igor_panel.ipf:836`

### `Angle Cvter FS`

- Summary: `Angle Cvter FS` runs `anglemode_converter_fs()` through `ButtonProc_angmodeconverterfs`. Interactive Igor procedure for linecut, slice, or region extraction.
- Control: `button71` `Button`
- Action: `ButtonProc_angmodeconverterfs` -> `anglemode_converter_fs()`
- Source: `Kong_Igor_panel.ipf:1071`

### `Interp`

- Summary: `Interp` runs `Interpmat3D()` through `ButtonProcInterp3D`. hv mapping project end Purpose: resamples, rescales, pads, or changes wave dimensions.
- Control: `button88` `Button`
- Action: `ButtonProcInterp3D` -> `Interpmat3D()`
- Source: `Kong_Igor_panel.ipf:1171`

### `Making FS`

- Summary: `Making FS` runs `Table_Notthesepoints()` through `ButtonProc_making_fsH`. Interactive Igor procedure for graph display, formatting, or window management.
- Control: `button33` `Button`
- Action: `ButtonProc_making_fsH` -> `Table_Notthesepoints()`
- Source: `Kong_Igor_panel.ipf:960`

### `Making FS`

- Summary: `Making FS` runs `Table_Notthesepoints()` through `ButtonProc_making_fs2f`. Interactive Igor procedure for graph display, formatting, or window management.
- Control: `button35` `Button`
- Action: `ButtonProc_making_fs2f` -> `Table_Notthesepoints()`
- Source: `Kong_Igor_panel.ipf:963`

### `Copy TB`

- Summary: `Copy TB` runs `copy_circles_2f()` through `ButtonProc_copy_circles2f`. copies, duplicates, or renames Igor waves/traces.
- Control: `for_copy_TB2f` `Button`
- Action: `ButtonProc_copy_circles2f` -> `copy_circles_2f()`
- Source: `Kong_Igor_panel.ipf:966`

### `Image FS`

- Summary: `Image FS` runs `ini_image_fs2f()` through `ButtonProc_image_fs2f`. Interactive Igor procedure for geometric correction, rotation, shear, drift, or strain analysis; lattice, moire, or twist-angle simulation/analysis.
- Control: `for_image_fs2f` `Button`
- Action: `ButtonProc_image_fs2f` -> `ini_image_fs2f()`
- Source: `Kong_Igor_panel.ipf:969`

### `Image FS`

- Summary: `Image FS` runs `ini_image_fsHex()` through `ButtonProc_image_fsHEX`. Interactive Igor procedure for geometric correction, rotation, shear, drift, or strain analysis; lattice, moire, or twist-angle simulation/analysis; ARPES-style loading, plotting, or momentum conversion.
- Control: `for_image_fsH` `Button`
- Action: `ButtonProc_image_fsHEX` -> `ini_image_fsHex()`
- Source: `Kong_Igor_panel.ipf:972`


## 3D viewer → Gap map

In **3D Multifunc. Displayer**, select **Gap map** and set the search windows in energy-axis units. Save `<name>_Gap_map`, `<name>_Gap_QC` and `<name>_Gap_fit` together before changing modes. See the [status codes and examples](WORKFLOWS.md#gapmap).

## Internal Panels and Secondary Windows

### `Curvature_panel()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Curvature panel Usage: call `Curvature_panel()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; writes or exports data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:13064`

### `EMDC_Visualizer_Control()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for linecut, slice, or region extraction; smoothing, normalization, or background removal; ARPES-style loading, plotting, or momentum conversion. Purpose: updates parameters, controls, scales, or display state. Usage: call `EMDC_Visualizer_Control()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; smooths wave data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:12259`

### `Help_EDC()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Help_EDC()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11227`

### `Help_EDC_data()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Help_EDC_data()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11042`

### `Help_Fermi_Profile()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for linecut, slice, or region extraction; smoothing, normalization, or background removal; ARPES-style loading, plotting, or momentum conversion. Usage: call `Help_Fermi_Profile()` to recreate or bring up the Igor window/panel. Code behavior: creates output waves; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; smooths wave data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11682`

### `Help_MDC()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Help_MDC()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11279`

### `Help_MDC_Data_ploter()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Purpose: displays waves, images, contours, or graph overlays. Usage: call `Help_MDC_Data_ploter()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11093`

### `Help_MDC_EDC()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Help_MDC_EDC()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11202`

### `Help_MDCfit()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Purpose: fits or extracts spectral/peak parameters. Usage: call `Help_MDCfit()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11335`

### `Help_Plot_EDC()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: displays waves, images, contours, or graph overlays. Usage: call `Help_Plot_EDC()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11303`

### `Help_Plot_MDC()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: displays waves, images, contours, or graph overlays. Usage: call `Help_Plot_MDC()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11319`

### `Help_subtract_EDC_Dploter()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Purpose: displays waves, images, contours, or graph overlays. Usage: call `Help_subtract_EDC_Dploter()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11187`

### `Help_symetrize_EDC_mat()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; matrix resampling, scaling, or reshaping; ARPES-style loading, plotting, or momentum conversion. Purpose: applies symmetry, mirror, or reflection operations. Usage: call `Help_symetrize_EDC_mat()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:12040`

### `image_fs_ploter()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; graph display, formatting, or window management. Purpose: displays waves, images, contours, or graph overlays. Usage: call `image_fs_ploter()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls. Main internal calls: `rgb()`, `lstyle()`, `lsize()`, `lSize()`, `lStyle()`, `manTick()`.
- Source: `Pierre's Template.ipf:26002`

### `image_fs_ploter2f()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; graph display, formatting, or window management. Purpose: displays waves, images, contours, or graph overlays. Usage: call `image_fs_ploter2f()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls. Main internal calls: `lSize()`, `lStyle()`, `rgb()`, `manTick()`, `manMinor()`.
- Source: `Pierre's Template.ipf:26150`

### `image_fs_ploterHex()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Purpose: displays waves, images, contours, or graph overlays. Usage: call `image_fs_ploterHex()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls. Main internal calls: `lStyle()`, `rgb()`, `manTick()`, `manMinor()`.
- Source: `Pierre's Template.ipf:35222`

### `making_fs()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; geometric correction, rotation, shear, drift, or strain analysis; ARPES-style loading, plotting, or momentum conversion. Usage: call `making_fs()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls. Main internal calls: `mode()`, `marker()`, `lSize()`, `lStyle()`, `rgb()`, `msize()`.
- Source: `Pierre's Template.ipf:25846`

### `making_fs2f()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; geometric correction, rotation, shear, drift, or strain analysis; ARPES-style loading, plotting, or momentum conversion. Usage: call `making_fs2f()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls. Main internal calls: `mode()`, `marker()`, `lSize()`, `lStyle()`, `rgb()`, `msize()`.
- Source: `Pierre's Template.ipf:35064`

### `making_fsHEX()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for geometric correction, rotation, shear, drift, or strain analysis; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `making_fsHEX()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls. Main internal calls: `mode()`, `marker()`, `lStyle()`, `rgb()`, `msize()`, `manTick()`.
- Source: `Pierre's Template.ipf:34570`

### `mat3d_fs_ploter()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: displays waves, images, contours, or graph overlays. Usage: call `mat3d_fs_ploter()` to recreate or bring up the Igor window/panel. Code behavior: creates output waves; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:25702`

### `mat3dHD_fs_ploter()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: displays waves, images, contours, or graph overlays. Usage: call `mat3dHD_fs_ploter()` to recreate or bring up the Igor window/panel. Code behavior: creates output waves; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:25750`

### `mat3dk_fs_ploter()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: displays waves, images, contours, or graph overlays. Usage: call `mat3dk_fs_ploter()` to recreate or bring up the Igor window/panel. Code behavior: creates output waves; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:25774`

### `mat3dkHD_fs_ploter()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: displays waves, images, contours, or graph overlays. Usage: call `mat3dkHD_fs_ploter()` to recreate or bring up the Igor window/panel. Code behavior: creates output waves; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:25822`

### `mat3dkVD_fs_ploter()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: displays waves, images, contours, or graph overlays. Usage: call `mat3dkVD_fs_ploter()` to recreate or bring up the Igor window/panel. Code behavior: creates output waves; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:25798`

### `mat3dVD_fs_ploter()`

- Workflow group: ARPES Template and Momentum Conversion
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: displays waves, images, contours, or graph overlays. Usage: call `mat3dVD_fs_ploter()` to recreate or bring up the Igor window/panel. Code behavior: creates output waves; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:25726`

### `Help_FFT_filter()`

- Workflow group: FFT, QPI, Fourier Filters, Phase, and Lock-In
- Purpose: Igor window/panel recreation routine for FFT, QPI, phase, or lock-in analysis; graph display, formatting, or window management. Purpose: performs Fourier, filtering, phase, or lock-in processing. Usage: call `Help_FFT_filter()` to recreate or bring up the Igor window/panel. Code behavior: performs Fourier-transform or inverse-transform operations; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11065`

### `AVG_graph()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `AVG_graph()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; reads or updates panel controls.
- Source: `Pierre's Template.ipf:13563`

### `background_remover()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; smoothing, normalization, or background removal; spectroscopy, superconducting-gap, or vortex-model analysis. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `background_remover()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; writes or exports data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:9808`

### `background_remover_1()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; smoothing, normalization, or background removal; ARPES-style loading, plotting, or momentum conversion. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `background_remover_1()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; writes or exports data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11362`

### `Curv_Panel()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for geometric correction, rotation, shear, drift, or strain analysis; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Curv_Panel()` to recreate or bring up the Igor window/panel. Code behavior: reads or updates panel controls.
- Source: `Pierre's Template.ipf:14431`

### `Data_Analysis_BNL()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for geometric correction, rotation, shear, drift, or strain analysis; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Data_Analysis_BNL()` to recreate or bring up the Igor window/panel. Code behavior: performs Fourier-transform or inverse-transform operations; opens or updates graph/image displays; smooths wave data; loads data from files or paths; writes or exports data. Main internal calls: `txt()`, `dat()`, `asc()`, `tabLabel()`.
- Source: `Pierre's Template.ipf:171`

### `dataploter()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for FFT, QPI, phase, or lock-in analysis; symmetry or reflection processing; smoothing, normalization, or background removal. Purpose: displays waves, images, contours, or graph overlays. Usage: call `dataploter()` to recreate or bring up the Igor window/panel. Code behavior: performs Fourier-transform or inverse-transform operations; creates output waves; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; loads data from files or paths.
- Source: `Pierre's Template.ipf:36`

### `dataploter2()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for FFT, QPI, phase, or lock-in analysis; symmetry or reflection processing; smoothing, normalization, or background removal. Purpose: displays waves, images, contours, or graph overlays. Usage: call `dataploter2()` to recreate or bring up the Igor window/panel. Code behavior: performs Fourier-transform or inverse-transform operations; creates output waves; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; loads data from files or paths.
- Source: `Miscellaneous_Codes.ipf:10071`

### `dataplotersts()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for FFT, QPI, phase, or lock-in analysis; symmetry or reflection processing; smoothing, normalization, or background removal. Purpose: displays waves, images, contours, or graph overlays. Usage: call `dataplotersts()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Miscellaneous_Codes.ipf:402`

### `EMDC_multiDisplay()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Purpose: displays waves, images, contours, or graph overlays. Usage: call `EMDC_multiDisplay()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations.
- Source: `Pierre's Template.ipf:12694`

### `Graph3()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Usage: call `Graph3()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays.
- Source: `Procedure.ipf:282`

### `Graph_imageforslicer()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; linecut, slice, or region extraction; matrix resampling, scaling, or reshaping. Usage: call `Graph_imageforslicer()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:25680`

### `Graph_zoomforCsrSlicer()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; linecut, slice, or region extraction; graph display, formatting, or window management. Usage: call `Graph_zoomforCsrSlicer()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations. Main internal calls: `mode()`, `marker()`, `lSize()`, `lStyle()`, `rgb()`, `msize()`.
- Source: `Pierre's Template.ipf:27104`

### `Help_0_to_NaN()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_0_to_NaN()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11542`

### `Help_2nd_derivative()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Help_2nd_derivative()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11553`

### `Help_Append_pnts()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Purpose: displays waves, images, contours, or graph overlays. Usage: call `Help_Append_pnts()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11845`

### `HELP_background_remover()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `HELP_background_remover()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:9836`

### `help_bad_slices()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for linecut, slice, or region extraction; matrix resampling, scaling, or reshaping; smoothing, normalization, or background removal. Usage: call `help_bad_slices()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; integrates wave data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10773`

### `Help_Bkgndremover_Add_pnt()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; graph display, formatting, or window management. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `Help_Bkgndremover_Add_pnt()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:12071`

### `Help_Bkgndremover_Bkgnd_in()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `Help_Bkgndremover_Bkgnd_in()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:12086`

### `Help_bkgndremover_Delete_pnt()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; graph display, formatting, or window management. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `Help_bkgndremover_Delete_pnt()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:12104`

### `Help_bkgndremover_Save_backgnd()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `Help_bkgndremover_Save_backgnd()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; writes or exports data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:12118`

### `Help_bkgndremover_Save_result()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `Help_bkgndremover_Save_result()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; writes or exports data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:12133`

### `Help_Bkgndremover_Wave_in()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for linecut, slice, or region extraction; smoothing, normalization, or background removal; graph display, formatting, or window management. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `Help_Bkgndremover_Wave_in()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:12055`

### `Help_Change_stepsize()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for matrix resampling, scaling, or reshaping; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Help_Change_stepsize()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; writes or exports data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11573`

### `Help_channel_spacing()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for linecut, slice, or region extraction; graph display, formatting, or window management. Usage: call `Help_channel_spacing()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10789`

### `Help_Cmbdata()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_Cmbdata()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10801`

### `Help_Combine_all()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: combines many waves/slices into a map, linecut, or averaged output. Usage: call `Help_Combine_all()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11596`

### `Help_Combine_krange()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: combines many waves/slices into a map, linecut, or averaged output. Usage: call `Help_Combine_krange()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11614`

### `Help_Combine_range()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: combines many waves/slices into a map, linecut, or averaged output. Usage: call `Help_Combine_range()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11637`

### `Help_Combine_this_data()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Purpose: combines many waves/slices into a map, linecut, or averaged output. Usage: call `Help_Combine_this_data()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10998`

### `help_convert_all_data()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; graph display, formatting, or window management. Usage: call `help_convert_all_data()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10823`

### `Help_Cvt_data()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; graph display, formatting, or window management. Usage: call `Help_Cvt_data()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11012`

### `Help_data()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for spectroscopy, superconducting-gap, or vortex-model analysis; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Help_data()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11024`

### `Help_Data_ploter()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for FFT, QPI, phase, or lock-in analysis; smoothing, normalization, or background removal; ARPES-style loading, plotting, or momentum conversion. Purpose: displays waves, images, contours, or graph overlays. Usage: call `Help_Data_ploter()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10834`

### `Help_Data_type()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Usage: call `Help_Data_type()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10874`

### `Help_Delete_all()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: removes waves/windows/data points or cleans intermediate state. Usage: call `Help_Delete_all()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11861`

### `Help_Delete_last()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Purpose: removes waves/windows/data points or cleans intermediate state. Usage: call `Help_Delete_last()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11878`

### `Help_Divide_by_FD()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Purpose: displays waves, images, contours, or graph overlays. Usage: call `Help_Divide_by_FD()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11658`

### `Help_Equiv_mat()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_Equiv_mat()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11671`

### `Help_FFT_list()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for FFT, QPI, phase, or lock-in analysis; smoothing, normalization, or background removal; graph display, formatting, or window management. Purpose: performs Fourier, filtering, phase, or lock-in processing. Usage: call `Help_FFT_list()` to recreate or bring up the Igor window/panel. Code behavior: performs Fourier-transform or inverse-transform operations; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; loads data from files or paths; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10885`

### `Help_Find_kF()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for linecut, slice, or region extraction; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Help_Find_kF()` to recreate or bring up the Igor window/panel. Code behavior: duplicates or stages waves for downstream processing; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls; cleans up waves/windows or brings an existing window forward.
- Source: `Pierre's Template.ipf:11251`

### `Help_Initialize()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for FFT, QPI, phase, or lock-in analysis; linecut, slice, or region extraction; smoothing, normalization, or background removal. Usage: call `Help_Initialize()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; smooths wave data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10906`

### `Help_Keep_minus()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_Keep_minus()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11697`

### `Help_Keep_plus()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_Keep_plus()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11711`

### `Help_Ln_mat()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_Ln_mat()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11725`

### `Help_Load()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Usage: call `Help_Load()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10920`

### `Help_Make_image_data_ploter()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Purpose: displays waves, images, contours, or graph overlays. Usage: call `Help_Make_image_data_ploter()` to recreate or bring up the Igor window/panel. Code behavior: creates output waves; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11080`

### `Help_mat_exp_n()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_mat_exp_n()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11736`

### `Help_NaN0mat3d()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_NaN0mat3d()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11747`

### `Help_NaN_to_0()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_NaN_to_0()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11759`

### `Help_New_band()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_New_band()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11895`

### `Help_NK()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Help_NK()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; loads data from files or paths; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11116`

### `Help_Norm()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; graph display, formatting, or window management. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `Help_Norm()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11140`

### `Help_Norm_matrix()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `Help_Norm_matrix()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11770`

### `Help_Not_these_points()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; spectroscopy, superconducting-gap, or vortex-model analysis; ARPES-style loading, plotting, or momentum conversion. Usage: call `Help_Not_these_points()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11781`

### `Help_num_of_band()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_num_of_band()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11912`

### `Help_Open_data()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for FFT, QPI, phase, or lock-in analysis; linecut, slice, or region extraction; smoothing, normalization, or background removal. Usage: call `Help_Open_data()` to recreate or bring up the Igor window/panel. Code behavior: performs Fourier-transform or inverse-transform operations; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; loads data from files or paths; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10936`

### `Help_Open_select()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `Help_Open_select()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; loads data from files or paths; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10967`

### `Help_Open_this_data()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Usage: call `Help_Open_this_data()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; loads data from files or paths; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11153`

### `Help_Plot_Point_reader()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Purpose: extracts values, metadata, cursor information, or derived waves. Usage: call `Help_Plot_Point_reader()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11931`

### `Help_Point_reader()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Purpose: extracts values, metadata, cursor information, or derived waves. Usage: call `Help_Point_reader()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11815`

### `Help_Point_reader_Show_table()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: extracts values, metadata, cursor information, or derived waves. Usage: call `Help_Point_reader_Show_table()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11976`

### `Help_Point_reader_Sort()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: extracts values, metadata, cursor information, or derived waves. Usage: call `Help_Point_reader_Sort()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11993`

### `Help_raw_data()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: ????????????????????????????????????????????????????????????????????????????????????????????????????? ????????????????????????????????????????????????????????????????????????????????????????????????????? ???????????????????????????????????????????????????????? Usage: call `Help_raw_data()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:9974`

### `Help_Read_point()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: extracts values, metadata, cursor information, or derived waves. Usage: call `Help_Read_point()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11950`

### `Help_Remove_background_Dploter()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Purpose: displays waves, images, contours, or graph overlays. Usage: call `Help_Remove_background_Dploter()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; loads data from files or paths; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11167`

### `Help_Rotate_image()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for Nanonis/OMICRON STM data loading or map conversion; geometric correction, rotation, shear, drift, or strain analysis; graph display, formatting, or window management. Purpose: applies geometric correction or extracts deformation/strain information. Usage: call `Help_Rotate_image()` to recreate or bring up the Igor window/panel. Code behavior: creates output waves; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:12009`

### `Help_Smooth_factor()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; graph display, formatting, or window management. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `Help_Smooth_factor()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; smooths wave data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:10981`

### `Help_Smooth_mat()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for smoothing, normalization, or background removal; graph display, formatting, or window management; Igor wave/matrix/cube data operation. Purpose: smooths, normalizes, or removes background/trend components. Usage: call `Help_Smooth_mat()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; smooths wave data; reads or updates panel controls.
- Source: `Pierre's Template.ipf:12025`

### `Help_tab_matrices()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; geometric correction, rotation, shear, drift, or strain analysis; smoothing, normalization, or background removal. Usage: call `Help_tab_matrices()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11413`

### `Help_tab_Misc()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for geometric correction, rotation, shear, drift, or strain analysis; smoothing, normalization, or background removal; graph display, formatting, or window management. Usage: call `Help_tab_Misc()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11520`

### `Help_tab_Presentation()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; ARPES-style loading, plotting, or momentum conversion; graph display, formatting, or window management. Usage: call `Help_tab_Presentation()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11493`

### `help_tab_traces()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; geometric correction, rotation, shear, drift, or strain analysis; smoothing, normalization, or background removal. Usage: call `help_tab_traces()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11466`

### `Help_Tools()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management. Usage: call `Help_Tools()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:11390`

### `Mat3d_slicer()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; linecut, slice, or region extraction; smoothing, normalization, or background removal. Usage: call `Mat3d_slicer()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls. Main internal calls: `margin()`.
- Source: `Pierre's Template.ipf:25971`

### `movie_maker()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: NOTE: Global variables are stored in a new data folder called "movie_maker" The data folder that is created can cause problems when loading data because of the way Pierre's macro loads data. The data folder MUST be killed before any more data is loaded. If you Usage: call `movie_maker()` to recreate or bring up the Igor window/panel. Code behavior: creates output waves; duplicates or stages waves for downstream processing; opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; creates, switches, or removes Igor data folders. Main internal calls: `movie_maker_startup_warning()`, `do_movie_maker_image()`, `doInsetYesNo()`.
- Source: `Pierre's Template.ipf:38163`

### `movie_maker_startup_warning()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for graph display, formatting, or window management; Igor wave/matrix/cube data operation. Usage: call `movie_maker_startup_warning()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls.
- Source: `Pierre's Template.ipf:38524`

### `Point_reader()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for geometric correction, rotation, shear, drift, or strain analysis; smoothing, normalization, or background removal; graph display, formatting, or window management. Purpose: extracts values, metadata, cursor information, or derived waves. Usage: call `Point_reader()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; reads or updates panel controls.
- Source: `Pierre's Template.ipf:65`

### `predict_cuts()`

- Workflow group: Smart Display, Graph Formatting, and Figure Tools
- Purpose: Igor window/panel recreation routine for symmetry or reflection processing; linecut, slice, or region extraction; graph display, formatting, or window management. Purpose: displays waves, images, contours, or graph overlays. Usage: call `predict_cuts()` to recreate or bring up the Igor window/panel. Code behavior: opens or updates graph/image displays; formats graph axes, labels, colors, or annotations; reads or updates panel controls. Main internal calls: `lSize()`, `lStyle()`, `rgb()`, `lblMargin()`, `manTick()`, `manMinor()`.
- Source: `Pierre's Template.ipf:25585`

### `Kong_Igor_panel()`

- Workflow group: Start Here: Main Panel, Menus, and Window Entries
- Purpose: Purpose: opens the six-column panel and restores color tables and startup globals. Usage: existing scripts can call `Kong_Igor_panel()`. For a new session, use `rqScope()`.
- Source: `Kong_Igor_panel.ipf:35`

