# rqScope update log

[Search the update log](CHANGELOG.html) · [RTF copy](rqScope-update-log.rtf) · [Online manual](https://lkong92.github.io/rqScope/) · [Release files](https://github.com/LKong92/rqScope/releases/tag/v9.04.43)

Work on the Igor procedures began in April 2016. The control panel took the name Kong Panel in November 2023 and became rqScope in December 2026.

[2026 · rqScope](#2026--rqscope) · [2026 · Kong Panel](#2026--kong-panel) · [2025 · Junction models](#2025--junction-models) · [2024 · Strain and lattices](#2024--strain-and-lattices) · [2023 · First Kong Panel versions](#2023--first-kong-panel-versions) · [2023 · September to November](#2023--september-to-november) · [2023 · July and August](#2023--july-and-august) · [2023 · April to June](#2023--april-to-june) · [2022 · Imaging and spectroscopy](#2022--imaging-and-spectroscopy) · [2021 · First log entry](#2021--first-log-entry) · [2016 · Origins](#2016--origins)

## 2026 · rqScope

### 9.04.43 · Update · 28 Dec 2026 · C4 phase unwrapping and an offline manual in both ZIPs

- C4 Lawler–Fujita drift correction now unwraps each phase map in two dimensions. The algorithm uses the local lock-in amplitude to route branch cuts through weaker signal where possible. It adds whole turns to the measured phase without interpolating it.
- Open **Phase** to see separate counts and circles for QA and QB. With **Cond A** and **Cond B** at 1, the circles mark phase singularities. A different threshold labels the affected count **Residues**. The standalone **Jump 2D** control still uses `cnfyj`.
- This update keeps version 9.04.43. For the earlier build, see [commit 9947e26](https://github.com/LKong92/rqScope/tree/9947e2685c7f34f1aa33c9c444487e36db0ecbbb). Use a fresh copy of the PXP to load the updated procedures.
- [Complete ZIP](https://github.com/LKong92/rqScope/releases/tag/v9.04.43) uses the same archive as **Source code (zip)**. Both contain the same procedures, tests, PXP template and manual.
- Extract either ZIP and open `index.html` to search the manual offline. Select a control on the interactive panel map to open its entry in the panel guide or the function book.
- The standalone PXP matches the copy in `templates/`. Run `DoWindow/F rqScopeUpdateLog` in Igor to read the same 217 entries as in the HTML, Markdown and RTF logs.
- The [9.04.42 release](https://github.com/LKong92/rqScope/releases/tag/v9.04.42) remains available at the original citation link.

<details>
<summary>Files changed (5)</summary>

`Lawler-Fujita Drift Correction.ipf` · `Kong_Igor_panel.ipf` · `Load_rqScope.ipf` · `scripts/test_color_limits.itx` · `scripts/test_junction.itx`

</details>

### 9.04.42 · Documentation · 28 Dec 2026 · Direct access to the web manual

- The updated [9.04.42 ZIP and PXP](https://github.com/LKong92/rqScope/releases/tag/v9.04.42) opened the [online manual](https://lkong92.github.io/rqScope/) directly from **About rqScope → Documentation**. The source archives later received the same PXP. Copies saved before the update may still open the GitHub docs folder.
- The 9.04.42 downloads include the full update log. In the PXP, run `DoWindow/F rqScopeUpdateLog` in the Igor command line to read it offline. In the ZIP, open `docs/CHANGELOG.html` or `docs/rqScope-update-log.rtf`.
- The [interactive panel map](https://lkong92.github.io/rqScope/explorer.html) connects controls to their procedures. Search covers workflows, instrument guides, the panel guide and the function book.
- The version number, citation and analysis routines are unchanged.

<details>
<summary>File changed (1)</summary>

`Load_rqScope.ipf`

</details>

### 9.04.42 · 27 Dec 2026 · Compact panel and linked C4 calibration

- The six-column panel now opens on the right at 1,104 × 830 logical points. It retains the five tabs, 431 control IDs and 420 callback bindings.
- **Launch Linecut** places the cut beside the 3D viewer on the same screen. Move the cursors on the original map to adjust **2Point** and **Circular** paths. For **FreeHand**, draw the path and click **Go**.
- **Correct Amp** overlays the moving-window and calibrated lock-in distributions for each direction on common axes with 80 shared bins. The two amplitude maps share adjustable color limits.
- Each plot reports its effective angle and scale factor. **Gain** is the mean of the two factors, applied once to each amplitude map.
- Editing W or either Q vector in **C4 Lckin/Ftd** refreshes the linked calibration. **Offset (°)** rotates both sampling directions while preserving the selected vectors and periods. The standalone **Cr** window accepts a QA angle.

[Release files](https://github.com/LKong92/rqScope/releases/tag/v9.04.42) · [Workflow guide](WORKFLOWS.md) · [Validation](VALIDATION.md)

<details>
<summary>Files changed (6)</summary>

`Kong_Igor_panel.ipf` · `Lawler-Fujita Drift Correction.ipf` · `Load_rqScope.ipf` · `scripts/test_color_limits.itx` · `scripts/test_junction.itx` · `Smart_3D_Viewer_New.ipf`

</details>

### 9.04.41 · 27 Dec 2026 · C4 peak calibration and signed contrast

- **Correct Amp** began using each selected vector’s own angle and period, accounting for pixel spacing. Calibration skips invalid and flat windows, keeps usable edge windows and uses finite samples for the lock-in means and histogram ranges. Recheck earlier C4 calibrations.
- Signed contrast in C4 and C6 lock-in and calibration views now uses symmetric limits from the largest finite magnitude in each map. Blue indicates negative values, white zero and red positive values.
- Removed the old cursor callback when switching from **2Point** to **Circular** to prevent an out-of-range FFT access.

<details>
<summary>Files changed (7)</summary>

`Kong_Igor_panel.ipf` · `Lawler-Fujita Drift Correction.ipf` · `Load_rqScope.ipf` · `rqScope_C6.ipf` · `scripts/test_color_limits.itx` · `scripts/test_junction.itx` · `Smart_3D_Viewer_New.ipf`

</details>

### 9.04.40 · 27 Dec 2026 · Linked maps, circular linecuts and drift correction

- **Multi-map** linked g, I, T, Z, signed R, ρ and L maps and their FFTs to the viewer bias. Older grids without an L cube use the displayed g and I layers.
- Aligned the 2D profiles with the image and separated the 3D linecuts from their transforms. Fixed circular paths that overwrote an interior spectrum when the path and bias counts differed. Re-extract affected cuts from the original grid.
- Both Lawler–Fujita windows opened on **Results** with intermediate data in separate tabs. C4 retained the selected Q and **Cond B**, handled conjugate peak pairs and preserved source NaNs. C6 checked vector units and sampling limits.
- Separated the two sets of lattice contour controls and corrected the Fe Y trace.

<details>
<summary>Files changed (10)</summary>

`FFT.ipf` · `Kong_Igor_panel.ipf` · `Lattice Segregation.ipf` · `Lawler-Fujita Drift Correction.ipf` · `Load_rqScope.ipf` · `rqScope_C6.ipf` · `scripts/test_color_limits.itx` · `scripts/test_junction.itx` · `Smart_3D_Viewer_New.ipf` · `SmartDisplay.ipf`

</details>

### 9.04.39 · 27 Dec 2026 · Independent sixfold analysis

- Added **Launch C6** beside **Launch C4**. Select A and B to determine C or measure a third peak to constrain all three directions. Editing QC redistributes the change between QA and QB.
- Added C6 Fourier filtering, lock-in, amplitude correction, drift correction for images and stacks, tensor maps, shear, C6 and D6 averages and six mirror axes. C6 keeps its own vectors and output waves.
- Added 24 controls while retaining all 407 existing control IDs and 396 callback bindings.

<details>
<summary>Files changed (5)</summary>

`Kong_Igor_panel.ipf` · `Load_rqScope.ipf` · `rqScope_C6.ipf` · `scripts/test_color_limits.itx` · `scripts/test_junction.itx`

</details>

### 9.04.38 · 27 Dec 2026 · Faster lock-in and Fourier displays

- Grouped redraws on launch and when W or Q changes. The scale bar stays visible as the reference circle updates.
- Applied Gaussian weights in parallel for two lock-in channels and three Fourier filters. The full-resolution FFT display reuses interpolation weights.

<details>
<summary>Files changed (8)</summary>

`FFT.ipf` · `Kong_Igor_panel.ipf` · `Lattice Segregation.ipf` · `Lawler-Fujita Drift Correction.ipf` · `Load_rqScope.ipf` · `scripts/test_color_limits.itx` · `scripts/test_junction.itx` · `SmartDisplay.ipf`

</details>

### 9.04.37 · 27 Dec 2026 · Bias interpolation within each gate trace

- Restricted **Fix Gate Leak** to one-dimensional Keys cubic interpolation along bias within each row. Each output row stays at its original gate voltage.
- Rebuild 2D maps corrected in 9.04.35 or 9.04.36 if row correspondence matters. The individual `crt_` spectra were unaffected.

<details>
<summary>Files changed (5)</summary>

`Kong_Igor_panel.ipf` · `Lawler-Fujita Drift Correction.ipf` · `Load_rqScope.ipf` · `scripts/test_color_limits.itx` · `scripts/test_junction.itx`

</details>

### 9.04.36 · 27 Dec 2026 · Parallel Lawler–Fujita processing

- Parallelized all five Gaussian weighting operations, removal of padding and threshold corrections to the phase. Tracking the next free position in each row accelerated phase unwrapping.
- Kept the phase thresholds, four inverse updates and bicubic sampling unchanged.

<details>
<summary>Files changed (5)</summary>

`Kong_Igor_panel.ipf` · `Lawler-Fujita Drift Correction.ipf` · `Load_rqScope.ipf` · `scripts/test_color_limits.itx` · `scripts/test_junction.itx`

</details>

### 9.04.35 · 27 Dec 2026 · Inverse mapping and bicubic sampling

- Changed `LF` and `LFt` to use four fixed-point updates and a single bicubic interpolation per output pixel. The displacement convention and output endpoints stayed the same.
- Rotation, shear and zero-bias correction adopted the same sampler with their own inverse geometry. Sparse lattice segregation retained Voronoi interpolation.

<details>
<summary>Files changed (7)</summary>

`Kong_Igor_panel.ipf` · `Lawler-Fujita Drift Correction.ipf` · `Load_rqScope.ipf` · `Miscellaneous_Codes.ipf` · `scripts/test_color_limits.itx` · `scripts/test_junction.itx` · `Shear Correction for C4.ipf`

</details>

### 9.04.34 · Review build · 27 Dec 2026 · Gaussian widths and fit labels

- The review build displayed W as the reference diameter and W/π as the real-space FWHM in the interactive drift correction and combined lock-in windows.
- The empirical SC and SC–SC fit dialogs identified the real-numerator model. The SC–SC dialog marked fixed gaps and the initial temperature. The separate `DyneS` function retained the complex numerator.
- Selected Analysis Log events began recording width and model information without changing the arguments in suggested commands.

<details>
<summary>Files changed (9)</summary>

`FFT.ipf` · `Kong_Igor_panel.ipf` · `Lawler-Fujita Drift Correction.ipf` · `Load_rqScope.ipf` · `Miscellaneous_Codes.ipf` · `scripts/test_color_limits.itx` · `scripts/test_junction.itx` · `scripts/test_width_log.itx` · `Smart_3D_Viewer_New.ipf`

</details>

### 9.04.33 · 27 Dec 2026 · Junction models, band readouts and color limits

- Updated P(E) to use the analytic DC impedance and pair phase correlator. Temperature sweeps stopped at the specified endpoint. The dynamical Coulomb blockade calculation grouped the sum by energy difference.
- Corrected the starting signs of retarded self-energies in Haldane, QWZ and FeSC. Separated the two Chern readouts and preserved the active band maps during a QWZ sweep.
- Realigned the matrix color controls and set the initial σ to 3 in blank templates. Capture targets the requested image. Fitted values persist and each slider preserves the other manual limit.

<details>
<summary>Files changed (9)</summary>

`Kong_Igor_panel.ipf` · `KP_GlobalState.ipf` · `Load_rqScope.ipf` · `ModelingTunneling.ipf` · `Models.ipf` · `Pierre's Template.ipf` · `scripts/test_color_limits.itx` · `scripts/test_junction.itx` · `SmartDisplay.ipf`

</details>

### 9.04.32 · 27 Dec 2026 · Pairing symmetry and slab spectra

- In Qi–Hughes–Zhang calculations, the three odd-parity choices use a triplet with spin projection zero and d parallel to z in bulk and slab. The five even-parity choices remain singlets.
- Slab spectra and layer weights follow the selected pairing. LDOS and eigenstate averages use squared magnitudes and count each momentum once. Corrected strip selection, scripted parameters and the sign of spectral intensities.
- Updated RCSJ phase integration to double precision, corrected the reverse sweep endpoint and preserved the selected drive current. Resolved a dSC naming conflict.
- Shortened panel buttons, adjusted the FFT filter row and corrected labels and momentum units while keeping the same control IDs and callbacks.

<details>
<summary>Files changed (4)</summary>

`Kong_Igor_panel.ipf` · `Load_rqScope.ipf` · `ModelingTunneling.ipf` · `Models.ipf`

</details>

### 9.04.31 · Research preview · 27 Dec 2026 · Analysis history preview

- A research preview explored saving selected results and replaying layer means and two-window gap maps. This experimental workflow was separate from the standard Analysis Log. Development of 9.04.32 continued from 9.04.30.

### 9.04.30 · 27 Dec 2026 · Six-column control panel

- Grouped 259 fixed controls into 44 sections across Workspace, Spectroscopy, Matrices, Fourier analysis, Imaging and plots, and Models. Kept the five tabs, all 407 control IDs and 396 callback bindings.
- Aligned the 2D cross sections with the image axes and separated the 3D image, spectrum and controls. Reorganized FFT, Point Reader, curvature and legacy panels.
- Prevented extra controls from appearing during startup and tab changes.

<details>
<summary>Files changed (5)</summary>

`Kong_Igor_panel.ipf` · `Load_rqScope.ipf` · `Pierre's Template.ipf` · `Smart_3D_Viewer_New.ipf` · `SmartDisplay.ipf`

</details>

### 9.04.29 · 27 Dec 2026 · Analysis Log in each experiment

- Added **rqScope → Analysis Log**. Standard records events silently. Detailed also records frequent changes such as slider movements. Off stops recording and preserves existing entries.
- Added a view of the latest 1,000 events, comparison by procedure and stage, suggested commands and full CSV export. Selected records include input waves, axis information, GapMap pixel counts and layer endpoints.
- Saving the PXP preserves the log and recording level.

<details>
<summary>Files changed (26)</summary>

`FFT.ipf` · `General_Simu.ipf` · `Kong_Igor_panel.ipf` · `KP_GlobalState.ipf` · `KP_NanonisLoaders.ipf` · `Lattice Segregation.ipf` · `Lawler-Fujita Drift Correction.ipf` · `Load_rqScope.ipf` · `Map_the_phase_difference_between_two_image.ipf` · `MatrixCalculation.ipf` · `Miscellaneous_Codes.ipf` · `ModelingTunneling.ipf` · `Models.ipf` · `Moire_STM_Topography_Simulator.ipf` · `MultipeakforLinecut.ipf` · `OmicronMatrixLoader.ipf` · `Pierre's Template.ipf` · `PR_QPI.ipf` · `Procedure.ipf` · `scripts/test_analysis_log.itx` · `Shear Correction for C4.ipf` · `Smart_3D_Viewer_New.ipf` · `SmartDisplay.ipf` · `Symmetrization.ipf` · `Triangle Lattice_Graphene_like.ipf` · `UNISOKU3dscutextract.ipf`

</details>

### 9.04.28 · 27 Dec 2026 · Gap map diagnostics for each pixel

- Isolated temporary spectra and fit coefficients and fixed a repeated cleanup step that could interrupt GapMap. All five modes leave all-zero spectra and spectra without finite samples as `NaN` in the map.
- Added `_Gap_QC` to identify each pixel’s estimate and `_Gap_fit` to record input conditions, fit errors, termination codes and Gaussian parameters.
- Skipped the automatic histogram fit for incomplete, constant or undersized maps.

<details>
<summary>Files changed (4)</summary>

`Kong_Igor_panel.ipf` · `Load_rqScope.ipf` · `scripts/test_gapmap.itx` · `Smart_3D_Viewer_New.ipf`

</details>

### 9.04.27 · 26 Dec 2026 · Layer means, FFT axes and Y normalization

- **It3/2** and **Sum(E)** now include both endpoints and count finite samples at each pixel. The output keeps the spatial scales and units. `SumlayerFFT3D` accepts either endpoint order and numeric layer labels.
- Corrected Fourier bins for grids with energy along dimension 0 or 1. FFT stacks retain the energy axis, use reciprocal spatial units and report phase in radians.
- **Norm Matrix → along Y** checks every column before changing the matrix, preserves earlier backups and clears the unit of normalized values.

<details>
<summary>Files changed (4)</summary>

`Kong_Igor_panel.ipf` · `Load_rqScope.ipf` · `scripts/test_means.itx` · `Smart_3D_Viewer_New.ipf`

</details>

### 9.04.26 · 26 Dec 2026 · Batch sizes, peak alignment and final spectra

- **Max in Batch** began measuring the final spectrum. **Individual Shift** and `autoclbzero2` preserve the x unit and accept explicit point limits.
- Numbered-wave operations count consecutive waves in the active folder. Normalization checks divisors and promotes integer targets to double precision. Cropping validates every matrix before the first cut.
- Corrected temperature and gate file counts, gate stacking, the final layer scale of rotated maps, and the matrix and temperature selection in reference fits.

<details>
<summary>Files changed (7)</summary>

`FFT.ipf` · `Kong_Igor_panel.ipf` · `Load_rqScope.ipf` · `Miscellaneous_Codes.ipf` · `Pierre's Template.ipf` · `scripts/test_file_name.itx` · `UNISOKU3dscutextract.ipf`

</details>

### 9.04.25 · 26 Dec 2026 · Spectrum groups and line-scan endpoints

- Updated `summul2` to include both endpoints and inherit the first selected spectrum’s units and scaling. **AverSlice (R9)** reads exactly the requested group. Short final groups use the actual count.
- Added range, count and unit checks for group means and display. Corrected `interpsts` and `interpsts00` to include the last spectrum and stop at the final pair.

<details>
<summary>Files changed (5)</summary>

`Kong_Igor_panel.ipf` · `Load_rqScope.ipf` · `Miscellaneous_Codes.ipf` · `scripts/test_linescan.itx` · `scripts/test_summul2.itx`

</details>

### 9.04.24 · 26 Dec 2026 · Phase-referenced QPI and batch means

- Restored the full Fourier grid with one DC and one Nyquist bin per line in PR-QPI modes 2 and 4. Modes 3 and 4 use the full opposite-bias reference modulus and return `NaN` for a zero reference.
- Mode 4 averages periodic quarter turns around zero frequency on a square grid with equal spacing. The default calculation and four menu positions stayed unchanged.
- Updated `summul` to average both endpoints inclusively and check lengths, scales and units before replacing the result.

<details>
<summary>Files changed (5)</summary>

`Kong_Igor_panel.ipf` · `Load_rqScope.ipf` · `Miscellaneous_Codes.ipf` · `PR_QPI.ipf` · `scripts/test_prqpi.itx`

</details>

### 9.04.23 · 26 Dec 2026 · Opposite-bias pairing and missing layers

- Paired measured opposite biases on any dimension, including numeric labels on multi-segment sweeps. Missing partners leave Z, signed R and ρ undefined. L uses the current layer alone.
- All four PR-QPI modes accepted uniform sweeps with zero between opposite samples. The viewer averaged finite pixels and preserved missing layers in Fourier previews.
- Added 25 synthetic tests for map values, scales, units, repeatability and input preservation.

<details>
<summary>Files changed (7)</summary>

`Kong_Igor_panel.ipf` · `Load_rqScope.ipf` · `PR_QPI.ipf` · `scripts/test_grid_maps.ipf` · `Smart_3D_Viewer_New.ipf` · `SmartDisplay.ipf` · `UNISOKU3dscutextract.ipf`

</details>

### 9.04.22 · 26 Dec 2026 · Channel calibration and repeat grid imports

- **Auto GridMp** preserved existing results by assigning a common prefix to all seven new waves on a name collision. Added `KP_ImportGridMaps` for scripted imports without a viewer.
- Nanonis conversion began reading channel scales from the header. Imports now find the raw waves even when Igor adds a folder suffix. Incomplete channel sets remain available for inspection.
- Corrected handling of filenames containing `_G`, signed R labels and units on derived maps.

<details>
<summary>Files changed (5)</summary>

`Kong_Igor_panel.ipf` · `KP_NanonisLoaders.ipf` · `Load_rqScope.ipf` · `Smart_3D_Viewer_New.ipf` · `UNISOKU3dscutextract.ipf`

</details>

### 9.04.21 · 26 Dec 2026 · Rectangular grids and the first spectrum

- Restored the topograph and surviving spectral channels in file order from Nanonis `.3ds` files. Preserved the forward and backward means and differences.
- Corrected site indexing for rectangular grids and single rows. The 3D viewer selects the whole field before computing the initial spectrum.

<details>
<summary>Files changed (5)</summary>

`Kong_Igor_panel.ipf` · `KP_NanonisLoaders.ipf` · `Load_rqScope.ipf` · `scripts/test_grid.ipf` · `Smart_3D_Viewer_New.ipf`

</details>

### 9.04.20 · 25 Dec 2026 · Drift correction coordinates and strain boundaries

- Changed Lawler–Fujita registration of measured points to `r − u(r)` while retaining the displacement signs. Regenerate older `xx_` and `yy_` coordinate waves before correcting more data.
- Applied the same coordinate map to every slice of an XYZ stack and preserved input endpoints on denser grids.
- Retained signed strain derivatives, added one-sided estimates at boundaries and marked unavailable values with `NaN`. Corrected the YY prompt and LF parameter storage.

<details>
<summary>Files changed (4)</summary>

`Kong_Igor_panel.ipf` · `Lawler-Fujita Drift Correction.ipf` · `Load_rqScope.ipf` · `scripts/test_lf.ipf`

</details>

### 9.04.19 · 25 Dec 2026 · Kong Panel becomes rqScope

- Renamed the package **rqScope** and added an About window, software citation metadata, the `Load_rqScope` include and the `rqScope()` command.
- Preserved the Kong Panel loaders, existing procedure names, control IDs, startup objects and color tables. Updated the 3D viewer to target the named slice and spectrum windows.
- Removed fixed acquisition conditions from automatic linecut labels and supplied a self-contained rqScope template.

<details>
<summary>Files changed (10)</summary>

`Kong_Igor_panel.ipf` · `KongPanel.ipf` · `KP_ColorTables.ipf` · `KP_GlobalState.ipf` · `KP_NanonisLoaders.ipf` · `Load_KongPanel.ipf` · `Load_rqScope.ipf` · `rqScope_Legacy.ipf` · `Smart_3D_Viewer_New.ipf` · `UNISOKU3dscutextract.ipf`

</details>

## 2026 · Kong Panel

### 9.04.18 · 20 Nov 2026 · Native OMICRON MATRIX import

- Added an Igor Pro 9 loader for voltage grids, folders of Z topographs and independent voltage spectra. It reads MATRIX parameter chains directly and runs without Python.
- Added calibrated axes, units, channel and source tables, trace and retrace direction and reports of incomplete acquisitions. Preserved earlier `File_Name` lists when importing topographs.
- Included the MATRIX guide and an updated self-contained experiment.

<details>
<summary>Files changed (2)</summary>

`Kong_Igor_panel.ipf` · `OmicronMatrixLoader.ipf`

</details>

### 9.04.17 · 4 Aug 2026 · Interactive moiré topographs

- Added **Moiré STM** to General Simu. Each layer could be square, honeycomb, triangular or kagome with independent lattice settings.
- Linked the real-space image and FFT to controls for sampling, field of view, twist, orientation, atomic width, stacking contrast and moiré amplitude. Annotated the expected lattice and moiré peaks.

<details>
<summary>Files changed (2)</summary>

`Kong_Igor_panel.ipf` · `Moire_STM_Topography_Simulator.ipf`

</details>

### 22 May 2026 · Color table lookup

- Merged the 21 May fix for `KP_ColorTables`. The loader also checked the folder containing the procedure and verified that the color table file existed before loading it.

<details>
<summary>File changed (1)</summary>

`KP_ColorTables.ipf`

</details>

### 20 May 2026 · Self-contained Kong Panel template

- Added a ready-to-use PXP template alongside the source installation. Revised the manual’s examples for Hamiltonian tools and physical constants, updated the Kong Panel lettering and simplified navigation from the README.

### 19 May 2026 · GitHub documentation and startup state

- Published the Kong Panel source package and launched the GitHub Pages manual. Added documentation for physical constants and Hamiltonian utilities.
- Restored template settings in source installations, including the graph, color and popup state. The startup guide documented 29 numeric globals and nine strings. Corrected initialization of constants for Igor compilation.

<details>
<summary>Files changed (26)</summary>

`FFT.ipf` · `General_Simu.ipf` · `Kong_Igor_panel.ipf` · `KongPanel.ipf` · `KP_ColorTables.ipf` · `KP_GlobalState.ipf` · `KP_NanonisLoaders.ipf` · `Lattice Segregation.ipf` · `Lawler-Fujita Drift Correction.ipf` · `Load_KongPanel.ipf` · `Map_the_phase_difference_between_two_image.ipf` · `MatrixCalculation.ipf` · `Miscellaneous_Codes.ipf` · `ModelingTunneling.ipf` · `Models.ipf` · `MultipeakforLinecut.ipf` · `Pierre's Template.ipf` · `PR_QPI.ipf` · `Procedure.ipf` · `Shear Correction for C4.ipf` · `Smart_3D_Viewer_New.ipf` · `SmartDisplay.ipf` · `Symmetrization.ipf` · `transfergraph.ipf` · `Triangle Lattice_Graphene_like.ipf` · `UNISOKU3dscutextract.ipf`

</details>

### 9.04.16 · 18 May 2026 · Kong Panel source distribution

- Organized the template procedures as Igor source files. The `Load_KongPanel` loader compiled the panel actions before opening the controls. The panel file could also load its required procedures directly.
- Integrated Nanonis `.3ds`, `.sxm` and `.nsp` loading into `KP_NanonisLoaders` for linecuts, grids and topographs. These workflows no longer required the external KM package at runtime.

## 2025 · Junction models

### 9.04.15 · 8 Jun 2025 · P(E) simulation

- Added a simulator based on P(E) theory and corrected bugs in a follow-up revision.

### 9.04.14 · 22 May 2025 · RCSJ simulation

- Added a simulator for the resistively and capacitively shunted junction (RCSJ) model.

### 9.04.13 · 19 May 2025 · Tip height experiments and physical constants

- Added the Tip Height Experiment controls to correct dI/dV curves for a voltage divider and assemble the corrected spectra into a linecut.
- Added tools to match waves to a reference grid and build linecuts from spectra with different sampling intervals.
- Added `diffeall` to differentiate batches of I–V curves and `Gridtolinecut` to collect the dI/dV spectra from a 3D grid into a linecut.
- Defined eight global quantities in SI units, including the conductance scale `G0` (e²/h), alongside `q0`, `h`, `muB`, `kB`, `eV`, `meV` and `m0`.

## 2024 · Strain and lattices

### 9.04.12 · 27 Nov 2024 · Lattice overlays

- Added honeycomb, triangular and square lattice overlays and retired the earlier line-drawing mode.
- The new overlay routines were `Fitimagehoneycombc()`, `Fitimagetriangularc()` and `Fitimagesquarec()`.
- The version label and subsequent changelog give 27 November. The original entry heading reads 25 November.

### 9.04.11 · 25 Nov 2024 · Honeycomb lattice simulation

- Added a dedicated honeycomb lattice simulator.

### 9.04.10 · 23 Nov 2024 · Twisted graphene lattices

- Added lattice simulations for twisted bilayer and trilayer graphene (TBG and TTG). The `CreateTriangularLatticeCoordinates` function calculated honeycomb site positions.

### 9.04.06 · 30 Jul 2024 · L map

- Added the L map tool.

### 9.04.05 · 14 Jul 2024 · QPI simulator orientation

- Rotated the simulated Fermi surface and correlation map by 45°.

### 9.04.04 · 8 Jul 2024 · FFT symmetry controls in Smart 3D

- Added a choice of FFT symmetrization modes to the Smart 3D viewer and fixed its window close button.

### 9.04.03 · 7 Jul 2024 · Arbitrary linecuts in Smart 3D

- Updated the Smart 3D viewer’s tool for extracting linecuts along arbitrary paths.

### 9.04.02 · 7 Jul 2024 · Symmetrization

- Added a symmetrization option.

### 9.04.01 · 4 Jul 2024 · Igor Pro 9.04 support and image detrending

- Adapted the template for Igor Pro 9.04.
- Introduced 1D fitting for image detrending. A follow-up revision offered both 1D and 2D fits in the Graph controls.
- Corrected the QPI estimator label from KF/G to λ (a₀).

### 9.03.06 · 1 Jul 2024 · Batch thermal convolution

- Extended temperature convolution to batches of spectra with `convall`.

### 9.03.05 · 27 Jun 2024 · Manual peak editing in Multipack 1D

- Added a button and the `manualvalue_1Dextrac` command to edit extracted peaks. Separate lists held left and right peaks in order of increasing absolute energy.
- A blank entry marked a missing peak as NaN. A zero left the original value unchanged.

### 9.03.04 · 12 May 2024 · Two-gap PDM simulation

- Added the `DyneS(a,delta,width)` function and a 2D PDM simulator with two gaps. Later revisions included fixes and worked examples.

### 9.03.03 · 10 May 2024 · General Simu and regional image averages

- Added the General Simu section and made thermal convolution available for any 1D curve through `convolvetemp`.
- Added `ave_inmarque` to the marquee menu to average the selected area while excluding NaN values.

### 9.03.02 · 9 May 2024 · Q refinement from phase gradients

- Added Refine Q to map the median phase gradient over trial Q positions. Users could refine the search, fit the center with a 2D Gaussian and save the result to Qa or Qb.
- Added Get Q to the main panel and a choice of global or newly fitted Q vectors for Lawler–Fujita correction.
- Fixed bugs in `Frommarqueegetsubmatrixs` when extracting a selected region.

### 9.03.01 · 4 May 2024 · Nanoscale strain analysis

- Added strain tensor calculations along arbitrary axes using the displacement field from a 2D Lawler–Fujita correction. The workflow required running Launch and the 2D correction first.
- Corrected the x and y spacings used in partial derivatives and fixed the angle indicator.

### 9.02.21 · 3 May 2024 · Lattice directions and strain colors

- Added `Drawarrow` to draw the x/y and a/b axes on a graph. FFT Engineering stored the lattice angle in degrees as `theta_lattice`.
- Added the `dvg_BCstrain` color table.
- The entry heading gives 3 May. The embedded version label gives 2 May.

### 9.02.20 · 1 May 2024 · Shared scale for 2D lock-in amplitudes

- Changed `Correct2Dlockinamp` to use the average of the directional scale factors when converting relative lock-in amplitudes to absolute values.

### 9.02.19 · 28 Apr 2024 · Monolayer FeSe gap surface

- Added `oneUCFeSegapsimu` to plot the gap function of single-unit-cell FeSe as a 3D surface in Gizmo.

### 9.02.18 · 10 Apr 2024 · Density waves in NbSe₂

- Added `simuCDWc` to simulate charge and pair density waves (CDW and PDW) in NbSe₂. Follow-up revisions adjusted the default inputs and added three color tables.

### 9.02.17 · 9 Apr 2024 · Moiré wavelength

- Added a calculation of the moiré wavelength for twisted heterostructures with triangular lattices.

### 9.02.16 · 9 Apr 2024 · FFT stripe simulation

- Added `FFTstripesimulationc` and fixed the lookup of 2D wave names in child graphs.

### 9.02.15 · 2 Feb 2024 · Simulation viewer and child graphs

- Added a dedicated viewer for simulated 3D waves and a way to retrieve the name of a 2D wave from a child graph.

### 9.02.14 · 2 Feb 2024 · Two-band model for iron-based superconductors

- Added a tight-binding model with a hole band at Γ and an electron band at M. A single panel simulated the spectral function, QPI and local density of states in the normal and superconducting states.
- Corrected coherence factor assignments and added preset parameters.

### 9.02.13 · 29 Jan 2024 · Vortex pairs and cyclic color scales

- Added a vortex–antivortex pair simulator with controls for the sign and magnitude of vorticity, phase shifts and shape.
- Added `cyclecolorwave(c,index)` to repeat a selected color sequence for two or more cycles.

### 9.02.12 · 27 Jan 2024 · Vector field plots

- Added vector field plotting and a function for reducing a matrix to a coarser grid.

### 9.02.11 · 24 Jan 2024 · Incommensurate order

- Added an adjustable incommensurate wave vector to the multi-order simulator.

### 9.02.10 · 24 Jan 2024 · Lattice mismatch after shear

- Added the ε button and `cal_strainbyshear` to calculate lattice mismatch at any angle between the lattice and the shear axis.

### 9.02.09 · 22 Jan 2024 · Interactive correction while moving Q

- Added optional Lawler–Fujita correction as users moved Q in the lock-in and Fourier controls.
- Fixed Get A and Get B in FFT Engineering by identifying the 2D wave on the front graph. Added `Rotxy` for rotating coordinates through an arbitrary angle.

### 9.02.08 · 20 Jan 2024 · Color tables

- Added two color tables.

### 9.02.07 · 10 Jan 2024 · Local twist angles in TTG

- Added a moving-window method to map twist angles in twisted trilayer graphene (TTG).

### 9.02.06 · 3 Jan 2024 · QPI range estimation

- Added a QPI range estimator to FFT Engineering.

## 2023 · First Kong Panel versions

### 9.02.05 · 3 Dec 2023 · Integration along a 3D wave axis

- Added a tool to sum a 3D wave along one axis. Summing the energy layers of an FFT grid produced a single 2D map of its scattering vectors.

### 9.02.04 · 3 Dec 2023 · Phase-referenced QPI

- Added the `PR_QPI` procedure and a PR-QPI button in FFT Engineering to investigate the relative sign of the superconducting order parameter at a selected scattering vector. The initial default was mode 1.
- Added helpers for setting symmetric limits on a diverging color scale, extending a real image’s half-spectrum to a full FFT map and applying fourfold symmetry with `C4sym`.

### 9.02.03 · 26 Nov 2023 · One- and two-Q PDW linecuts

- Extended the PDW linecut simulator to 1Q and 2Q order and added an inelastic scattering term linear in energy.
- Added `sum2dlinecut` to integrate a 2D dataset along one dimension and return a spectrum.

### 9.02.02 · 24 Nov 2023 · Multicomponent lattice simulation

- Added simulations of square and triangular lattices with multiple ordering vectors.

### 9.02.01 · 15 Nov 2023 · Moving-window calibration for 2D lock-in maps

- Added a moving-window measurement along image profiles for a selected Q. The mean absolute amplitude provided a reference for scaling the relative 2D lock-in result.
- Added an image viewer accessible through `d()`.

### 9.01.03 · 13 Nov 2023 · Topological defects

- Updated the topological defect tool.

### 9.01.02 · 13 Nov 2023 · Procedure organization

- Consolidated procedure windows into one document and grouped the legacy template routines separately from miscellaneous procedures.

### 9.01.01 · 13 Nov 2023 · Kong Panel and the first version number

- Redesigned the control panel and named it Kong Panel. Introduced three-part version numbers for the Igor Pro generation, major updates and individual revisions.
- Added a calculation of pair density wave (PDW) polarization.

## 2023 · September to November

### 12 Nov 2023 · Iron-based superconductor Fermi surface

- Added a three-band tight-binding simulation of the Fermi surface of iron-based superconductors.

### 12 Nov 2023 · Topological defects

- Added the Topological defect tool.

### 9 Nov 2023 · Cyclic color tables

- Added two `Cyclic_dvg` palettes to the color table collection.

### 9 Nov 2023 · Phase differences at lattice jumps

- Added FixBnd to remove artifacts that appeared when the moving window crossed a lattice phase jump while comparing two images. The correction preserved the original phase-difference algorithm.

### 6 Nov 2023 · Combined lock-in and FFT filtering

- Combined 2D lock-in analysis and filtering in Lckin/Ftd. Users could fine-tune Q vectors, save them as GlobalQA and GlobalQB, and choose saved or fitted vectors at startup.
- Aligned FFT peak searches in Launch with the threefold padding used during processing. Added FFT interpolation and updated MultiM in the 3D viewer.

### 6 Nov 2023 · Unified drift correction display

- Grouped the Lawler–Fujita drift correction plots into subwindows of one graph. Removed `LF2()` and its companion routines.

### 6 Nov 2023 · Drift correction for 3D grids

- Added separate 2D and 3D Lawler–Fujita controls. The 3D workflow used the corrected XX and YY coordinates from a 2D reference, typically the matching topograph.
- Restored the selected-area FFT option that had disappeared after its October introduction.

### 6 Nov 2023 · ZRRho map range

- Fixed the map range and added a dedicated ZRRho button.

### 4 Nov 2023 · QHZ pairing symmetries and normal bands

- Corrected the conversion between k·p and periodic forms of the QWZ and QHZ models and the complex pairing term in the Bogoliubov–de Gennes equation.
- Expanded the gap options to s, s+is, p+ip, s±, d(x²−y²), d(xy), pₓ and pᵧ. The slab calculation used complex Hamiltonians for s+is, d(xy) and pᵧ.
- Added a matching normal-state QWZ band plot to the QHZ 3D view.

### 1 Nov 2023 · Layer-resolved QHZ spectral weight

- Added a layer-weighted spectral function for QHZ slab bands. The result could be renamed and updated automatically when model parameters changed.

### 31 Oct 2023 · QHZ local density of states

- Added band-resolved local density of states (LDOS) by eigenvector index and total LDOS by energy. Corrected the calculation range, parallelized spectral weighting and added edge-mode controls.
- Added tools to merge rows or columns, sort eigenvectors by eigenvalue, map wavefunctions and LDOS, and reflect a matrix along Y.

### 29 Oct 2023 · QHZ slab bands

- Added slab calculations for the QHZ model and cursor interaction for bulk bands. Added helpers to build diagonal, superdiagonal and subdiagonal matrices.

### 28 Oct 2023 · Qi–Hughes–Zhang model

- Added the QHZ model for a two-dimensional Chern insulator coupled to a superconductor. Interactive bands covered Γ–X and Γ–M. Berry phase and Chern number calculations were limited to selected paths in parameter space.

### 28 Oct 2023 · Qi–Wu–Zhang model

- Added the QWZ model for a two-dimensional Chern insulator and a square-lattice Chern number calculation with a half-open counting range.

### 25 Oct 2023 · Topograph and spectrum extraction

- Added Extr. topo to collect topographs from Nanonis `.sxm` files loaded through KM. Added the p button to extract a single spectrum in the 3D viewer.

### 23 Oct 2023 · Graphene Landau levels

- Updated the Landau level calculation for monolayer graphene.

### 18 Oct 2023 · Fukui Berry curvature calculation

- Added `HaldaneBCFukui()` and corrected the Haldane Chern number sum to exclude the upper endpoint on both axes.

### 18 Oct 2023 · Haldane Chern number

- Improved Haldane model performance and added `ChernN_haldane()`. Added `ShrinkDigit()` to limit values to a chosen number of significant digits.

### 18 Oct 2023 · Haldane model and Berry curvature

- Added the Haldane model and a Berry curvature calculation in Igor Pro. Fixed `automatrixC()` and `automatrixT()` for 2 × 2 Hamiltonians built from a single Pauli matrix.

### 17 Oct 2023 · Odd-sized FFT inputs

- Removed the even-size requirement from the Y-direction filter for 1D and 2D waves and the low-pass filter for 2D waves.

### 17 Oct 2023 · Tight-binding simulation and vertical cuts

- Added a tight-binding simulation based on Nature Physics 15, 41 (2019) and a vertical linecut option in `d3d()`.

### 12 Oct 2023 · Spectral model fixes

- Corrected the two simulations based on Eqs. (1) and (2) of Physical Review B 98, 214503.

### 12 Oct 2023 · Sublattice-averaged spectra

- Added averaging of dI/dV curves over a selected sublattice in the 3D viewer.

### 12 Oct 2023 · Spectral functions from eigenvalues

- Added simulations of Eqs. (1) and (2) of Physical Review B 98, 214503. Both constructed the spectral function from Hamiltonian eigenvalues.

### 12 Oct 2023 · Hamiltonians from Pauli matrices

- Added `automatrixT()` and `automatrixC()` to construct symbolic and complex numerical Hamiltonians from parameter waves and Pauli matrix sequences. Included examples for both forms.
- Added Pauli matrices, tensor products, symbolic matrix addition and helpers for real, complex and text waves.

### 4 Oct 2023 · Mean-spectrum normalization

- Added normalization of STS curves by the average spectrum in the 3D FFT viewer.

### 3 Oct 2023 · Grid sublattices and regional averages

- Extended lattice segregation to grids in the 3D viewer. The mean spectrum followed the marquee selection, and grid averaging skipped spectra containing NaNs.
- Made energy changes target the active viewer and clear overlaid images. Revised FFT color inversion, added an adjustable sigma range and added a close button for the initial graph.

### 2 Oct 2023 · Selected-area FFT on the main panel

- Extended the FFT button to transform a selected region.

### 2 Oct 2023 · Marquee FFT in the 3D viewer

- Added Fourier transforms of regions selected with the marquee in the 3D viewer.

### 2 Oct 2023 · Lattice segregation in the 3D viewer

- Brought lattice segregation into the 3D viewer.

### 1 Oct 2023 · Sublattice comparisons and FFT input handling

- Added an Other category, contour and difference plots, and a `dif_ave` view to the Extracted panel.
- Changed FFT processing to replace NaNs with zeros in the original data.

### 1 Oct 2023 · Lattice segregation

- Introduced lattice segregation to separate data by sublattice.

### 28 Sep 2023 · Zero-centered low-pass filtering

- Added `FTclp()`, a 2D low-pass filter centered at (0, 0).

### 28 Sep 2023 · Manual jump removal and incomplete scans

- Enabled the manual 1D jump remover on the panel. Excluded zeros from 3σ color scaling so unfinished scans would not skew the display range.

### 21 Sep 2023 · Multi-peak figure layouts

- Extended the multi-peak layout to any number of plots. Added controls to close the generated figures or all windows belonging to the procedure.

### 19 Sep 2023 · Multi-peak extraction

- Added `t2nddpeak()` to extract multiple peaks from 1D and 2D waves.

### 16 Sep 2023 · Y normalization and 1D filtering

- Added Y-direction matrix normalization. Filter Y began detecting and processing 1D waves automatically.

### 15 Sep 2023 · Radial distribution functions

- Added RDF to extract a radial distribution function from a 2D plot such as a correlation map.

### 14 Sep 2023 · CPR and PDW simulations

- Added simulators for current–phase relations and pair-density-wave linecuts.

### 13 Sep 2023 · Y-direction linecut filter

- Added `FTlinecutc()` to filter a linecut along Y without a separate Launch step. Users could enter q manually and adjust q and the Gaussian cutoff interactively.

### 12 Sep 2023 · Shear correction across a 3D grid

- Added Go3D to apply shear correction from a 2D reference, typically a topograph, to a 3D matrix. The implementation required energy on dimension 2.

### 9 Sep 2023 · Graph transfer

- Integrated graph transfer between Igor experiments.

## 2023 · July and August

### 27 Aug 2023 · Multi 2D-Lock-IN

- Added Multi 2D-Lock-IN to the 3D viewer.

### 27 Aug 2023 · FFT stacks and Fourier linecuts

- Added FFT channel and 2D window choices to the 3D viewer. The resulting FFT stack supported arbitrary linecuts in `d3df()`, with X and Y swapped to match the ARPES layout.

### 25 Aug 2023 · Topograph overlays and map generation

- Fixed a Multimap generator bug and documented a naming issue affecting Append T(r) when the 3D viewer displayed g(r,V).

### 25 Aug 2023 · Subwindow detection and shear correction

- Added `wavelistsub()` to list waves in subwindows only and `ckfig_child()` to detect an existing multi-pane graph. Fixed Shear(V) in the 3D viewer.

### 24 Aug 2023 · Shear(V) in the 3D viewer

- Added the Shear(V) tool to the 3D viewer.

### 23 Aug 2023 · Automatic and fixed jump removal

- Revised the 2D jump remover. Auto estimated the jump size and threshold from the data. Given accepted fixed values, such as a 2π jump and a π threshold for wrapped phase.

### 23 Aug 2023 · Two-point linecuts and phase profiles

- Made two-point cuts in both viewers choose the sampling axis automatically to retain detail on steep paths. Updated the 3D linecut controls.
- Fixed jump removal, added an image color scale and introduced π normalization for profiles, with the first point shifted to zero.

### 23 Aug 2023 · Gap maps and reference overlays

- Integrated gap mapping into the 3D viewer and added overlays for topography T(r) and gap Δ(r).

### 23 Aug 2023 · Bias-linked Multimap display

- Added a 4 × 3 Multimap view for R, Z, ρ and I maps when the input was g(r,V) and the maps were available. All panes followed the bias control.
- Added tools to find the active subwindow, detect open multi-pane graphs, locate a wave in a subwindow, adjust image colors and calculate FFT magnitudes.

### 22 Aug 2023 · Automatic maps on Nanonis import

- Added automatic R, Z and ρ map generation when loading Nanonis `.3ds` grids. Fixed the Lawler–Fujita layout and the position of the reference circle.

### 21 Aug 2023 · Advanced profiles in both viewers

- Fixed outstanding issues in Advanced EMDC for 2D images and added Advanced Linecut to the 3D viewer.

### 20 Aug 2023 · Circular profile plots and jump removal

- Added a polar plot for circular EMDC profiles and an initial jump remover.

### 20 Aug 2023 · EMDC window layout

- Revised the EMDC display, window tiling and formatting.

### 19 Aug 2023 · Interactive EMDC paths

- Introduced line profiles along arbitrary paths with basic EMDC, two-point, circular and freehand modes.

### 19 Aug 2023 · Raw data protection during Z normalization

- Fixed a case where reopening `d3d()` with Z normalization enabled overwrote the raw grid. The control began reflecting the current normalization state on launch.
- Removed a check from Load Nanonis Grid.

### 18 Aug 2023 · Phase display and scale bars

- Corrected scale bar placement on phase maps and topographs, set the 2D lock-in phase range to −π through π and resized the FFT width control.
- Added a `KMexist()` check at the end of Auto Linecut and Auto Grid.

### 18 Aug 2023 · Live spectra under the cursor

- Added real-time extraction of local STS curves as the cursor moved in the 3D viewer. Updated Auto Grid Map to use the new viewer.

### 17 Aug 2023 · Interactive 3D matrix viewer

- Introduced `d3d()` to display a 3D wave directly. Choosing the energy axis and moving through Z linked the slice, FFT and position marker on the average spectrum.
- The earlier viewer, developed in 2021–22, split each grid into 2D slices and reassembled them for display.
- Added movable and rotatable linecuts with smoothing and normalization, plus a Z normalization option designed to preserve a raw copy.
- Linked the active slice to 2D lock-in analysis and FFT filtering. Linecuts could be split into traces for a Z-colored waterfall plot.

### 15 Aug 2023 · Color bar calibration

- Added a selectable numeric range for the color bar in `Intensity_digimage2()`.

### 14 Aug 2023 · Image digitization from a color bar

- Added `Intensity_digimage2()` to estimate image values from a screenshot of the image and its color bar.

### 13 Aug 2023 · Shared FFT controls and peak selection

- Renamed PreFFT to Launch and grouped an interpolated FFT, Q-vector selection and analysis controls in one view. Added marquee selection of fit limits, improved speed and window layout, and removed temporary Lawler–Fujita waves.
- The filter, drift and lock-in tools then expected QA and QB in quadrants I and IV. C4 shear correction used II and I, respectively.

### 13 Aug 2023 · Interactive color tables

- Added Matplotlib color maps and interactive palette controls for images, colored waterfall plots and Z-colored waterfall plots.

### 12 Aug 2023 · 2D lock-in analysis

- Added `t2dlockin()` for 2D lock-in processing and three custom color tables for positive and negative contrast.

### 12 Aug 2023 · Image detrending repair

- Restored the missing core procedure for removing image trends.

### 12 Aug 2023 · Automatic topograph formatting

- Expanded Quick Format with automatic color and scale bars for topographs. Fixed Z_color and linked the curvature tool to the active wave through `tpw()`.
- Added error recording to `2D_GCB`.

### 11 Aug 2023 · Batch graphs and histograms

- Added `autoallfigure()` to run commands across graphs, tiled 2D STS displays, a single-wave viewer and automatic histogram generation.

### 11 Aug 2023 · Z-colored waterfall plots

- Added Z_color to the Adjust panel and helpers to find the highest and lowest values across waterfall traces.

### 11 Aug 2023 · Image detrending before padded FFTs

- Added interactive polynomial detrending with `Conslevel()`. Large jumps at zero-padded edges could affect Lawler–Fujita correction and FFT filtering.
- Added color tables from Gwyddion.

### 9 Aug 2023 · Gate leakage correction

- Added Fix gate leak to shift individual dI/dV curves at different gate voltages and assemble a corrected 2D map.
- Added a Get information section and linear background subtraction for waterfall plots.

### 8 Aug 2023 · Extensible palette menu

- Added Cividis, Inferno, Magma, Plasma, Viridis and diverging palettes. The menu automatically detected additional waves in `root:Packages:NewColortable`.

### 31 Jul 2023 · Interactive smoothing and offsets

- Added continuous smoothing and trace offset controls through `Consmoo()` and `Consoffset()`.

### 31 Jul 2023 · Panel revision

- Updated the control panel.

### 30 Jul 2023 · EDC and MDC slicing

- Added `sEDC()` and `sMDC()` to slice a 2D matrix into 1D waves.

### 29 Jul 2023 · Automatic gate maps

- Added `gatemapauto()` and removed redundant waves from UnevenY.

### 24 Jul 2023 · Interactive FFT filter width

- Added `Const2dfilter()` for continuous adjustment of the FFT filter window and fixed a bug.

### 20 Jul 2023 · Interactive drift and shear fitting

- Added interactive adjustments for Lawler–Fujita correction and shear fitting after an initial run. Added `grabtable()` to locate a table by any wave it contained.

### 19 Jul 2023 · Shear correction refinement

- Refined the shear correction procedure.

### 19 Jul 2023 · Rotated-axis shear correction

- Added Fit Shear to estimate a rotated X shear from two FFT peaks and Go to correct the image. Different starting values could yield equally good peak fits with different final image orientations.
- Added routines to apply a rotated shear and generate paired reference and distorted images for testing.

### 16 Jul 2023 · Panel layout

- Rearranged the panel controls.

### 16 Jul 2023 · Repeated phase jump removal

- Added `cnfyj()` and a dedicated button for repeated phase jumps in Lawler–Fujita correction. Incomplete jumps and phase vortices could still require the earlier remover and manual adjustment.

### 13 Jul 2023 · Minor fixes

- Corrected several minor bugs.

### 13 Jul 2023 · Lawler–Fujita drift correction

- Introduced drift correction using the same PreFFT, GetA and GetB controls as the FFT filter. Added `grabwin()` to find the window displaying a given wave.

### 13 Jul 2023 · Single-wave tables

- Added `cktable()` to suppress duplicate tables. The new `ed()` and `ed2()` commands could keep an existing table or replace it with a fresh one.

### 13 Jul 2023 · Wavelength-to-energy conversion

- Added `LtE` to convert the x axis of a 2D wave from wavelength in nm to energy in eV.

### 12 Jul 2023 · Color limits in standard deviations

- Added an option to set the color range in multiples of the standard deviation.

### 11 Jul 2023 · FFT filter and peak picker fixes

- Fixed bugs in the FFT filter and the 2D peak picker.

### 11 Jul 2023 · FFT filtering and 2D peak detection

- Added an FFT filter and a peak picker that fitted a 2D Gaussian to each peak.

### 10 Jul 2023 · Smart FFT and line transforms

- Added Smart FFT for data with arbitrary point counts or NaN values. Line transforms could run along rows or columns of a 2D wave.
- Added `tpw()` to identify the wave in the frontmost image and `f()` to transform the first wave in the frontmost graph.

### 9 Jul 2023 · Window tiling

- Added a command to tile graph windows.

### 9 Jul 2023 · Duplicate graphs and layouts

- Added `ckfig()` and `cklayout()` to close duplicate graphs and layouts. Updated Jump Remover 2D to use these checks.

### 9 Jul 2023 · Zero padding for 2D data

- Added `padm()` to enlarge a matrix by padding its edges with zeros.

### 9 Jul 2023 · Image window reuse

- Updated `di()` to bring an existing graph to the front when it contained only the requested wave. Added `di2()` to close and redraw that graph.

### 8 Jul 2023 · Jump Remover 2D

- Added Jump Remover 2D and a demo procedure that generated sample input.

## 2023 · April to June

### 26 Jun 2023 · Linecut FFT

- Added a Fourier transform along the x axis of a linecut.

### 14 Jun 2023 · Nanonis conductance conversion

- Added a conversion from Nanonis dI/dV values to conductance G.

### 13 Jun 2023 · Forward and backward scan averaging

- Extended the Nanonis loader to average dI/dV values from forward and backward scans when the tip drifted during acquisition.

### 5 Jun 2023 · Linecut maps across energy ranges

- Extended linecut mapping to two or three datasets with different energy ranges. All datasets had to share the same energy step.

### 15 May 2023 · Uneven linecuts

- Added a way to join two sets of spectra with different energy ranges and the same energy step. Changed Uneven Y to accept a point count in place of a scale factor.

### 21 Apr 2023 · Special ARPES build

- Fixed the PXT and DA30 loaders and restored the ARPES main panel for `mat3dk` in a separate build.

### 14 Apr 2023 · Auto Grid Map

- Added Auto Grid Map and fixed a bug in Reflection Wave.

### 13 Apr 2023 · Automatic figure display

- Added `di(wave)` to display a selected wave in a figure.

### 13 Apr 2023 · Reflection Wave

- Updated the Reflection Wave tool.

### 13 Apr 2023 · FFT phase difference maps

- Added Phase Difference Map to compare the Fourier phases of two matrices with matching dimensions and axis scales.
- Converted interpolation to a function, fixed bugs and renamed `KI_panel.pxp` back to `template.pxp`.

### 8 Apr 2023 · Partial linecut analysis

- Added `partial1` and `partial2` to limit Auto Linecut analysis to a selected segment.

### 8 Apr 2023 · Lattice alignment in Auto Linecut

- Added automatic detection of the lattice offset from the gap fit. Auto Linecut calculated the effective lattice constant from the scan length and the supplied FFT peak position.
- Converted the Drawline and offset procedures to functions.

### 8 Apr 2023 · Source paths on linecut layouts

- Updated Auto Linecut to read and print the data path on the figure layout. Converted `displaymulti` to a function.

### 7 Apr 2023 · Automatic KM loading

- Updated Auto Linecut to call `KMloaddata()` automatically and added vertical guides to the layout.

### 7 Apr 2023 · Nanonis filenames in Auto Linecut

- Added automatic detection of Nanonis data filenames and updated how Auto Linecut applied layout preferences. Added an experiment with the KM package preloaded.

### 7 Apr 2023 · Embedded procedure files

- Embedded the external `.ipf` procedures in the experiment and renamed `template.pxp` to `KI_panel.pxp`.

### 7 Apr 2023 · Auto Linecut

- Added automatic linecut size detection, loading, processing and figure layout. Users could stop after any of four analysis stages.
- The first stage produced a normalized linecut and spectra. Later stages fitted the superconducting gap, compared gap and height, calculated their normalized correlation and examined their phase difference by FFT.

### 4 Apr 2023 · One-dimensional gap mapping

- Reorganized the panel and added a 1D gap map using the GCB method.

### 3 Apr 2023 · Lattice simulation

- Added a lattice simulator.

### 2 Apr 2023 · Linear background subtraction

- Added an option to combine Gaussian fitting with linear background subtraction in 2D gap maps.

### 1 Apr 2023 · Gaussian fits for gap maps

- Added Gaussian fitting to 2D gap mapping.

## 2022 · Imaging and spectroscopy

### 20 Sep 2022 · Rectangular gap maps

- Enabled 2D Gap Distribution to handle different numbers of points along x and y.

### 11 Sep 2022 · 2D STS fixes

- Fixed bugs in 2D STS.

### 8 Sep 2022 · KM detection and color tables

- Added `KMexist()` and the `bwr` color table.

### 4 Sep 2022 · Uniform spacing for linecuts

- Added Uneven Y to resample a 2D linecut onto a uniform y grid before rescaling.

### 28 Aug 2022 · Gap Distribution

- Updated the Gap Distribution tool.

### 29 Jul 2022 · Energy scaling and the STS line indicator

- Fixed the 2D STS line indicator. After a 3D to 2D conversion, dI/dV(E,x,y) automatically updated the starting energy and energy step through `startE` and `deltaE`.

### 29 Jul 2022 · Igor Pro 9.01 compatibility

- Adapted the panel and the KM package for Igor Pro 9.01.

### 21 Jul 2022 · 3D to 2D conversion

- Added 3D to 2D and introduced `index_x`, `index_y` and `index_E` to identify the axis order of a 3D matrix.

### 18 Jul 2022 · Known issue with the linecut slicer

- An experimental change to the slicer at higher rotation quality left horizontal and vertical linecuts with an unresolved out-of-range error.

### 18 Jul 2022 · 2D STS viewer fix

- Fixed a bug in the 2D STS smart viewer.

### 15 Jul 2022 · Rotation quality

- Added a rotation quality setting to the smart 2D viewer and reformatted the code.

### 15 Jul 2022 · Simultaneous rotation

- Added simultaneous rotation to the smart 2D viewer. Converted Rotate All and dI/dV(x,y,E) to functions.

### 15 Jul 2022 · Normalization and smoothing

- Added normalization and smoothing to the smart 2D viewer.

### 12 Jul 2022 · Waterfall display

- Added a waterfall plot that could be viewed alongside the 2D image.

### 12 Jul 2022 · Horizontal and vertical slices

- Added a slicer to the smart 2D viewer to show linecuts along x and y.

### 10 Jul 2022 · Default zoom

- Changed the default zoom setting.

### 9 Jul 2022 · Igor Pro 9 template

- Adapted the experiment template for Igor Pro 9, revised the loading sequence and fixed bugs. Updated the KM package for Igor Pro 9.01.

### 6 Jul 2022 · Matrix smoothing

- Added smoothing along both matrix axes and an option to smooth all matrices. Updated dI/dV(E,x,y) to recognize smoothed input by its name suffix.

### 5 Jul 2022 · ASCII import fix

- Fixed a bug in the `.asc` loader.

### 24 Jun 2022 · Jump Cal

- Added Jump Cal to calculate the number of steps needed to cover a specified distance. Set the default magnification to 175%.

### 2 Jun 2022 · Peak tracking and grid maps

- Reorganized the panel and added 2D to 1D for converting a matrix to a wave.
- Added PeakvsGate and PeakvsGrid to use the fourth derivative to track peaks against gate voltage and map their distribution across a grid.

### 1 Jun 2022 · ASCII import and QPI data

- Added `.asc` import, unlocked `analysis.ipf` and corrected 2D STS handling of dI/dV(x,y,E) data for QPI.

### 27 May 2022 · Topography colors

- Added Data Plotter 2 to apply the Mud color table to topographs.

### 4 Apr 2022 · Linecuts and Fixjump

- Updated the linecut and Fixjump tools.
- The original log dates this entry to 2022 but places it between two April 2023 entries.

### 1 Feb 2022 · Topography leveling

- Added Slope TPG to flatten topographs by subtracting the slope.

## 2021 · First log entry

### 17 Sep 2021 · Nanonis gap maps

- Adapted 2D STS and Gap Distribution for Nanonis data. The original workflow used the KM package to export a `.3ds` grid and required the matrix to be named `mat3d`.

## 2016 · Origins

### 15 Apr 2016 · The first Igor procedures

- Development of the Igor procedures that would become Kong Panel began on 15 April 2016. The first surviving update entry dates to 17 September 2021.

## About this history

The original `KP update log.rtf` records the project’s start on 15 April 2016. Its 184 dated entries run from 17 September 2021 to 8 June 2025. Separate updates on the same day are retained. The early notes describe the software as it worked at the time.

The May 2024 entries for 9.03.01 through 9.03.04 use the year in the entry headings. Their embedded version labels say 2023. The surviving log skips from 9.04.06 to 9.04.10.

The 2026 entries draw on the dated Kong Panel notes, the archived changelog, the preview notes and 44 commits from the earlier repository. The log groups related documentation commits by day and lists the color table fix under its merge date. The file lists identify Igor procedures and tests changed in those commits.

The first 9.04.43 build updated the documentation and packaging. The later build on 28 December 2026 added two-dimensional phase unwrapping for C4 drift correction. The research preview and review build were development versions.
