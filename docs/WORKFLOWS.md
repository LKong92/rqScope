# rqScope analysis workflows

This guide follows an STM/STS measurement from the instrument file to a spectrum, map or Fourier analysis in rqScope 9.04.43. For a first run, open a copy of the [experiment template](https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_Template_20261228_v90443.pxp) and try the [five-layer example](#a-five-layer-example) without loading any data. See the [README](../README.md) for installation and the [panel guide](PANEL_GUIDE.md) for individual controls.

| I want to… | Start here | Check before interpreting the result |
|---|---|---|
| Load an instrument file | [Nanonis](#nanonis-channel-calibration) · [OMICRON MATRIX](OMICRON_MATRIX_LOADER.md) | Channel identity, sweep order, units and modulation |
| Explore a grid | [Auto GridMp](#auto-gridmp) · [Bias maps](#bias-maps) · [Viewer and linecuts](#viewer-and-linecuts) | Which biases pair, which pixels enter the average and which maps share a scale |
| Combine spectra | [Layer means](#layer-means) · [Batch spectra](#batch-spectra) | Axis order, finite counts and the common bias range |
| Estimate a gap | [Spectral fits](#spectral-fits) · [GapMap](#gapmap) | Fit model, window limits, fit errors and the method used at each pixel |
| Compare opposite biases in Fourier space | [PR-QPI](#pr-qpi) | Uniform bias step, reference phase and symmetry averaging |
| Measure lattice modulations | [C4 and C6](#c4-and-c6) · [Gaussian width](#gaussian-width) · [C4 calibration](#c4-amplitude-calibration) · [Sixfold analysis](#sixfold-analysis) | Physical units of Q, Gaussian width and amplitude gain |
| Correct distortion | [Drift and strain](#drift-and-strain) | Grid registration, displacement signs and boundary coverage |
| Interpret a simulation | [Models](#models) | Energy grid, broadening convention, pairing and output basis |
| Keep a record | [Analysis records](#analysis-records) | Input files, parameters, output waves and settings omitted from the log |

Keep the acquisition files and a separate copy of the original waves. Some commands change their input in place. Others reuse output names even when the fit window, mode or selected region changes.

## Nanonis channel calibration

Retain the original file, acquisition settings, channel headers and unprocessed sweeps. Record the chosen column or channel, units, sweep order, bias convention, lock-in gain, phase, modulation amplitude and amplitude convention with each analysis.

To open the file picker for the direct reader, enter `KP_LoadNanonisData("")` in Igor. Find the imported waves in the new folder under `root:`. Paired sweeps are [combined by default](#forward-and-backward-sweeps). For a grid with Current, LI Demod 1 Y and a height channel, [Auto GridMp](#auto-gridmp) also builds maps and opens a viewer. For text spectra, select columns in the [.dat loader](#text-spectra).

### Direct grid import

`KP_LoadNanonisData` reads `.3ds`, `.sxm` and `.nsp`. For a regular `.3ds` grid, the spatial axes and height are converted from metres to ångströms (Igor spatial label `A`). The channel header `(A)` denotes amperes. For a linear bias sweep, the reader takes `Sweep Start` and `Sweep End` from the first pixel, converts volts to mV on dimension 2 and applies `Reverse/DIM=2` to every channel for descending endpoints. Check the returned bias coordinates and sample order against a known spectrum, especially if the pixel endpoints vary. Multiline segments use layer labels in mV. For a segmented cube named `grid`, use `KP_LoadNanonis3dsGetMLSBias(grid,1)` to retrieve the measured layer coordinates. The second argument selects the output convention. A value of 1 requests the layer centers. Other values return bin edges. Check the spacing before assuming a uniform step.

| Header example | Conversion in the direct reader | Interpretation to verify |
|---|---|---|
| `Current (A)` | ×10⁹, nA | Check polarity and current gain. |
| `LI Demod 1 X (A)` or `LI Demod 1 Y (A)` | ×10⁹, nA | These names use the current fallback. Select the calibrated in-phase response. |
| `LIX (A)` or `LIY (A)` with `Lock-in>Modulated signal` = `Bias (V)` and a valid amplitude | ×10⁹ / amplitude in volts, nS | The amplitude must represent the bias at the sample in the same convention as the measured response. |
| `Bias (V)` | ×10³, mV | Confirm the bias reference and energy sign. |
| `Current PSD` | ×10¹⁵, fA/√Hz | Confirm the input quantity is an amplitude spectral density. |

The compact-name rule `LI([RXY]|phi)` also matches magnitude and phase descriptors. A numerical unit assigned by a name match cannot establish that the channel measures differential conductance. A missing amplitude leaves compact lock-in channels in A and triggers a warning. For Z modulation the scaling is A/m. For unknown descriptors the fallback can assign nA to a different physical quantity. Inspect header values and verify that the amplitude is finite and nonzero. Avoid dividing a calibrated conductance channel a second time.

For a current response Y, use `g = Y/α` only after establishing the effective conversion α in volts from the gain, phase, bias modulation at the sample and peak or RMS conventions. The small-signal interpretation also requires that modulation broadening is negligible at the scale of the features under study. With Y in nA, I in nA, V in mV and α in mV, `VY/I` has units of mV and `VY/(αI)` is dimensionless. [Auto GridMp](#auto-gridmp) specifically expects LI Demod 1 Y and stores it in `_G` in nA. Preserve the signal and conversion separately.

### Forward and backward sweeps

The direct reader turns a terminal `[bwd]` channel marker into the suffix `_bwd`. By default a matching pair F and B is combined **at the same array indices**. The forward wave becomes `(F+B)/2`, `_sub` holds `F−B`, and the matched backward wave is removed. Single channels survive. Pairing is skipped when `GetKeyState(1) & 4` is set during import. The global descending-sweep reversal does not align a backward channel independently. Verify that both arrays refer to the same bias at each index before interpreting their average. If necessary, preserve the individual sweeps, align them on a common bias grid and inspect their difference first.

For a single `.3ds` file, the reader returns the topograph followed by the surviving channels in input order. The `_sub` difference waves remain in the import folder and are excluded from that return list. Identify each wave by name when a file mixes paired and unpaired channels.

### Text spectra

Under **Spectroscopy → Load individual STS**, **Ld_Nnis** (`LoadDataFromNewmk`) uses zero-based column numbers for bias and one signal. **Ave** (`LoadDataFromNewmkfab`) uses bias and two already aligned signal columns. Read each file's header before choosing columns. The defaults are examples. These paths interpolate to a regular axis using `Interpolate2/T=2` with the original point count. They do not apply the `.3ds` channel conversions. Preserve the original sampling and perform any required voltage, current and conductance conversions explicitly.

**Ave** rescales the sum to the first forward sample. Before interpolation the result at index i is `(Fᵢ+Bᵢ)F₀/(F₀+B₀)`. It agrees with an arithmetic mean when the first forward and backward samples match and are nonzero. Check both F₀ and F₀+B₀ for zero or instability. For separate sweeps or an unscaled mean, load each column independently and keep the original files.

## Auto GridMp

Choose **Workspace → Automatic loading → Auto GridMp** and select a Nanonis `.3ds` file. Confirm the channel names in the header. The viewer opens on the Y signal. **Duplicate the height wave before opening Multi-map**, which levels the topograph in place.

For example, importing `GridTest.3ds` creates the following seven waves in `root:`. If a folder, output wave or viewer already uses the name, all seven waves receive a new common prefix such as `GridTest_1`.

| Wave on first import | Quantity | Data unit |
|---|---|---|
| `GridTest_G` | LI Demod 1 Y signal, Y | nA |
| `GridTest_T` | Scan height | Å |
| `GridTest_I` | Current, I | nA |
| `GridTest_G_Z_map` | Y(V) / Y(−V) | Dimensionless |
| `GridTest_G_R_map` | I(V) / I(−V), signed | Dimensionless |
| `GridTest_G_Rho_map` | I(V) − I(−V) | nA |
| `GridTest_G_L_map` | V × Y(V) / I(V) | mV |

The spatial axes are in ångströms and the bias is in mV. With Y and I both in nA, the stored L map has units of mV. To interpret L as dimensionless normalized conductance, establish the [effective bias modulation](#nanonis-channel-calibration) and use a calibrated conductance in consistent units.

**For scripts**, call `KP_ImportGridMaps(pathStr)` with a `.3ds` path to import without opening the viewer. Use the returned `_G` name to locate the output waves. Stop on an empty string. If the decoded grid lacks Current, LI Demod 1 Y or the height wave, check the import folder reported in Igor's history. The available raw waves stay there. On success the loader removes the temporary folder. The panel command also opens the viewer.

## Bias maps

To calculate the four maps from existing channels, call `Z_R_Rhomap(GridTest_G,GridTest_I,2)` on copies in the same data folder. The final argument gives the bias dimension (0, 1 or 2). Match the input dimensions, spatial calibration and bias order first. The command replaces existing output waves of the same names.

**Check which layers pair.** The routine reads the bias scale from the signal wave. For Nanonis multi-segment grids with an unscaled third dimension, it reads the numeric layer labels in mV. Use a strictly increasing or decreasing sweep. Two samples pair when the absolute sum of their biases is at most 0.001 times the smallest step. The routine does not interpolate. For a sweep of −1.5, −0.5, +0.5, +1.5 and +2.5 mV, the first four layers pair and +2.5 mV has no partner.

| Quantity | At a measured pair | At nominal zero | Without a partner |
|---|---|---|---|
| Z | G(V) / G(−V) | 1 for finite, nonzero G(0) | `NaN` |
| Signed R | I(V) / I(−V) | 1 for finite, nonzero I(0) | `NaN` |
| ρ | I(V) − I(−V) | 0 for finite I(0), including zero | `NaN` |
| L | V × G(V) / I(V) | `NaN` | V × G(V) / I(V) |

Each expression requires finite inputs and a nonzero divisor. If a requirement fails, that pixel is `NaN`. The 1 and 0 values at nominal zero follow from pairing a sample with itself. They provide no independent comparison across polarities. For Auto GridMp, G is the measured Y signal. See the [wave names and units](#auto-gridmp).

For example, suppose Y(+V) = 3 nA, Y(−V) = 2 nA, I(+V) = 6 nA and I(−V) = −4 nA at V = 2 mV. The maps at positive bias give Z = 1.5, R = −1.5, ρ = 10 nA and L = 1 mV. The sign of R comes from the current polarity.

## Viewer and linecuts

Open **Workspace → Smart Displayer → 3D Multifunc. Displayer** and choose the layer dimension. Start with the whole field, then select a region or inspect one pixel. Set the bias in the parent viewer. **Multi-map** displays g, I, T, Z, R, ρ and L next to their Fourier magnitudes. Its bias field is read-only. A matching `_L_map` provides the L layer. Otherwise the viewer derives it from the signal, current and bias.

**Check the viewer before exporting.** Whole and marquee spectra use the finite pixel count separately at each bias. A layer with no finite pixels leaves a gap. The viewer divides a spectrum by its finite-sample mean only when that mean is finite and nonzero. Color limits have a fallback for constant and missing images. In slice and Multi-map Fourier previews, missing pixels are set to zero in a temporary copy. A fully missing layer yields a missing Fourier map. For quantitative FFT comparisons, use the same finite region across layers because the mask can change the Fourier magnitude.

### Linecut paths

In the 3D viewer, choose **Launch Linecut**. Select **Path** in the Linecut window and move the cursors on the original image.

- **2Point** uses A and B as endpoints. Moving either cursor updates the cut.
- **FreeHand** records the path as you move A. Return to Linecut and click **Go** to extract the spectra.
- **Circular** uses B as the center and the distance from B to A in pixels as the radius. Moving either cursor updates the cut.

The circular path axis gives sample order normalized to 0–2π. Angular and arc-length increments can vary along the path. To infer a physical wavevector, check the actual sampling distances before interpreting the path FFT.

### Image color limits

On the lower-left **2** tab, choose the image in **Matrix color scale** using **#** (starting at zero). Click **Capture**, then set the limits in either order. The initial σ is 3. Both panel windows share the same capture. Capture again after changing the target or fit so σ uses the intended center and width.

## Layer means

Choose **Matrices → Matrix Engineer → It3/2** for a real 3D wave. Select **All range? → No** for an interval or **Yes** for the entire sweep. For a Fourier stack, choose **Apply 3D FFT** in the 3D viewer, switch to the data folder containing the stack and choose **Sum(E)** in the FFT window. Both tools return an arithmetic mean of finite samples at each pixel. Three values 2, 4 and 6 give 4. If the last sample is missing, the mean becomes 3. A pixel without finite values gives `NaN`.

### A five-layer example

In a fresh experiment, enter these commands one at a time in Igor.

```igorpro
Make/D/N=(4,3,5) logCube=2*r+10*p+100*q
SetScale/P z,-2,1,"mV",logCube
RQS_MeanLayers(logCube,1,-1,2)
Print logCube_integ[0][0], logCube_integ[3][2]
```

Expect **4** and **234**. The last argument selects dimension 2. The endpoints +1 and −1 mV select layers 3 through 1, including layer 2. At the origin these layers contain 6, 4 and 2. At (3, 2) each value is larger by 230. Save `logCube_integ` under another name before changing the interval.

Enter coordinates in the layer axis units, in either order. Each endpoint snaps to the nearest sample, with ties going to the higher index. Both endpoints count. A single selected layer returns its finite values. Each finite sample has equal weight, even on an uneven sweep. The map keeps the other two axes in their original order, with their scales, units and the input data unit.

Check the dimension and layer indices printed in Igor’s history. The command first reads `rqScopeEnergyDim` from the wave note, then checks the saved dimension of the matching grid window. Otherwise it uses the only axis with recognized voltage or energy units, such as mV or meV. If no axis qualifies or several do, it uses the matching legacy viewer setting if available and otherwise dimension 2. For a unitless index axis starting at 0 with step 1, a numeric first label tells the command to read the layer labels as coordinates. Use the mV labels on multi-segment Nanonis grids.

Coordinates must be finite and strictly increasing or decreasing. The endpoint tolerance allows single-precision voltage rounding, up to 0.1% of the smallest layer spacing. Invalid coordinates or out-of-range endpoints leave a previous output in place. In scripts, use the output only when `SumlayerFFT3D` or `RQS_MeanLayers` returns 0.

Use `SumlayerFFT3D(grid,-2,2)` for automatic axis selection or `RQS_MeanLayers(grid,-2,2,0)` to specify dimension 0. Both write `grid_integ` in the current folder. FFT stacks report spatial frequencies in cycles per input length unit. **Sum(E)** also takes an arithmetic mean of phase values in radians, so check for phase wrapping.

### Normalize along Y

**Norm Matrix → along Y** divides each column by its finite mean. A column containing 2, 4 and `NaN` becomes 2/3, 4/3 and `NaN`. If any column lacks a finite, nonzero mean, the command leaves the matrix and backup unchanged.

On success, Igor saves the input as `Raw_<name>`. If that name already exists, look in the history for the unique `RQSPrevRaw…` copy of the previous backup. The operation changes the input in place, promotes integers to double precision, keeps both axes and clears the data unit.

## Batch spectra

Use a separate data folder for each series. Put real 1D spectra named `sts1`, `sts2`, … or real 2D maps named `Data1`, `Data2`, … in the current folder. Automatic counting for the commands below starts at 1 and requires consecutive indices. Names such as `sts01`, `stsCL1` and `sts4copy` do not extend the `sts` series. A gap or wrong dimension in a numbered series prevents automatic processing. A leftover `sts4` after `sts1`–`sts3` counts as a fourth spectrum.

| Panel command | Example | What to expect |
|---|---|---|
| **Max in Batch** | `findmaxBatch("sts",-2,2)` | Uses **x coordinates** in the input axis units. `maxinten[0]` holds the maximum of `sts1`, followed by one maximum per spectrum. Igor prints the largest of these values. |
| **Individual Shift** | `autoclbzero("sts",3,10,110)` | Fits a Gaussian with constant background over **point indices** 10 through 110 on each of the first three spectra. `peakpclb` stores the fitted centers and `peakhclb` the fitted peak values including background. |
| **Norm for map** | `normlizeformap("norm")` | With three matrices, supply three real, finite, nonzero values in the 1D wave `norm`. The command checks the whole vector, then divides `Data1` by `norm[0]`, `Data2` by `norm[1]` and `Data3` by `norm[2]` **in place**. |

Integer maps are promoted to double precision for division.

For **Individual Shift**, use cursors A and B or enter integer limits spanning at least four points within every trace. When changing the prefix in a dialog, check the count as well. The initial count refers to the default series. Enter 0 to recount the prefix you typed. Explicit counts select just the requested range. For example, `autoclbzero2("spec",2,10,110)` uses `spec1` and `spec2` without the final table or displays.

For a single unnumbered spectrum, enter its full name and a count of 1. If both `spec` and `spec1` exist, the alignment procedures use `spec1`. For **Max in Batch**, an exact unnumbered name works when there is no numbered series for that prefix.

Inspect the fitted centers before averaging. The fit window check cannot establish that the chosen peak is well described by a Gaussian. Each aligned copy retains its samples, increment and units. Its new x origin is the old origin minus the fitted center. Different shifts leave different x grids. Resample onto a shared grid over their common range before averaging. Repeated fits replace the summary waves and the requested copies. Higher-numbered copies from a longer run may remain.

### Group and average spectra

Use **AverSlice (R9)** or call `addper` to average consecutive groups. For a single inclusive range, `summul("spec",3,5)` returns the mean of `spec3`, `spec4` and `spec5` in `addsts`.

| Command | Result |
|---|---|
| `summul2("spec",3,5,"spec")` | `addsts` holds the mean of `spec3`, `spec4` and `spec5`. The first requested spectrum supplies the axis and units. The fourth argument remains for compatibility. The procedure works without `spec1` and opens no graph. |
| `addper("spec",3,3,5)` | Five spectra starting at index 3 give two groups. `dest1` averages indices 3–5. `dest2` averages 6–7 with divisor 2. `addsts` retains the last mean. |
| `addper("E3_",4,0,256)` | The panel defaults average `E3_0` through `E3_255` in groups of four, writing `dest1` through `dest64`. |

**Check the count in scripts.** In `addper(mat,per,fromz,size)`, `size` counts spectra. For a last index of `endIndex`, pass `endIndex − fromz + 1`. Use positive integers for `size` and `per`. Read only the first `ceil(size/per)` outputs. Higher-numbered waves from earlier runs may remain. Even when `per > size`, the procedure returns one mean over all requested spectra.

Use nonnegative integer indices and real, one-dimensional inputs with matching lengths, offsets and increments. Axis and data units must match exactly, including capitalization. This check also applies to `summul`. Missing or incompatible inputs anywhere in the range leave previous results intact. `addper` rejects inputs that overlap its destination waves. Scripts can check the return value of `RQS_BatchMean` or `RQS_GroupMean` before reading outputs. A zero indicates failure.

**Line scans require complete groups.** `autodisplay` requires a real 2D matrix with at least `per × number` spectra along dimension 0, starting at index 0. Reduce `number` for a shorter scan. To include a partial last group, use `addper` on the extracted spectra. In `autodisplay`, `size` denotes scan length in nm.

### Correct a gate map

Keep the gate scale of `mapsts`, the waterfall trace order and the zero-bias offsets aligned. Activate the original waterfall and run **Fix Gate Leak** with those offsets or call `correct2Dmap(zerobiaswave)`. Each row uses its own shifted voltage endpoints and one-dimensional Keys cubic interpolation. Values beyond that spectrum’s bias range become `NaN`. The gate coordinates and number of rows stay fixed.

## Spectral fits

Choose the model before interpreting a fitted width. The **Empirical SC Fit** and **Empirical SC-SC Fit** buttons use the sample factor

`Nₑ(E) = Re[√(E² + Γ²) / √((E − iΓ)² − Δ²)]`.

The separate `DyneS` function uses the Dynes expression

`Nᴅ(E) = |Re[(E − iΓ) / √((E − iΓ)² − Δ²)]|`.

For Γ > 0, the bare empirical factor is zero at E = 0, whereas the Dynes value is `Γ/√(Δ² + Γ²)`. At Δ = 0 the empirical result is `|E|/√(E² + Γ²)` and the Dynes value is one. These checks apply to the bare factors. The panel calculates a tunneling current and differentiates it, so temperature, tip weighting and the energy grid affect the plotted conductance.

| Button and procedure | Free coefficients | Held coefficients |
|---|---|---|
| **Empirical SC Fit** · `STSFiTDyne` | Empirical width Γ, sample gap Δ, linear tip slope and offset | Temperature T |
| **Empirical SC-SC Fit** · `STSFiTDyneS` | Shared empirical width Γ and temperature T | Sample gap, tip gap, tip slope and offset |

The SC-SC calculation uses the same empirical form for the tip with the shifted energy. `Db` and the gaps are in meV and T is in K. Keep the energy coordinate consistent with those units. The `Wfitdyne` coefficient wave stores Γ, Δ, T, slope and offset in that order, followed by the tip gap in the SC-SC case. Save copies of `Wfitdyne`, `W_sigma` and the fit curve before another fit. Identify the model and fixed parameters when reporting the result. Γ in these fits describes an empirical shape and does not by itself measure a quasiparticle lifetime.

## GapMap

Open the cube with **Workspace → Smart Displayer → 3D Multifunc. Displayer**. Confirm the energy dimension and inspect a spectrum. Click **Gap map** in the viewer, choose the **Mode** and enter each search window from lower to higher energy in the units of that axis. The **Spectroscopy → Gap Map** group on the main panel provides separate tools for curves and linecuts.

The viewer converts the window limits to point indices using the bias offset and step. For a segmented sweep, first check the [individual layer coordinates](#direct-grid-import). If they are uneven, resample a copy onto a calibrated uniform axis and record the interpolation method.

**Copy all three output waves before comparing modes or changing the limits.** A new run on the same cube replaces them. The `<name>_Gap_map` holds the estimate at each spatial pixel. The `<name>_Gap_QC` records how the value was selected. The `<name>_Gap_fit` records the input and fit diagnostics separately. For example, the outputs for `demo_G` are `demo_G_Gap_map`, `demo_G_Gap_QC` and `demo_G_Gap_fit`.

The notes on both diagnostic waves identify the source, rqScope version, mode, energy dimension, units and windows. Run `Print note(demo_G_Gap_QC)` to review those settings. If an unrelated object already uses either diagnostic name, choose another name for a copy of the input cube.

### Read the map and QC together

| QC | Meaning | Map value |
|---:|---|---|
| −1 | All-zero spectrum, skipped | `NaN` |
| −2 | No finite sample, skipped | `NaN` |
| −3 | No finite estimate | `NaN` |
| 0 | Pixel not yet processed | Ignore this pixel |
| 1 | **GCB(±)** used both Gaussian centers | Mean of their magnitudes |
| 2 | **GCB(±)** used only the negative window | Magnitude of the negative center |
| 3 | **GCB(±)** used only the positive window | Positive center |
| 4 | **GCB(±)** used both maxima after linear background subtraction | Mean of the magnitudes of the two peak positions |
| 5 | **G(+)** or **G(−)** | Signed Gaussian center |
| 6 | **L(+)** or **L(−)** | Absolute peak position after linear background subtraction |

For **GCB(±)** the algorithm applies Igor’s `Smooth 5` to the trace and accepts each Gaussian center strictly inside its window. If neither qualifies it uses the two background-subtracted maxima. For example, centers of −1.8 and +2.2 inside the chosen windows give 2.0 with QC 1. If only −1.8 qualifies, the estimate is 1.8 with QC 2. The single-window **G(−)** mode keeps the sign.

### Inspect a pixel in the fit wave

Read `<name>_Gap_fit[x][y][layer]` at the same spatial indices as the map. The 13 layers are labeled in this order.

| Layer | Label | Meaning |
|---:|---|---|
| 0 | `input` | 0 for fully finite, varying data, 1 for partial missing data, 2 for a finite nonzero constant, −1 for all zeros and −2 for no finite samples |
| 1–4 | `G1Err`, `G1Quit`, `G1Center`, `G1Amp` | First Gaussian fit error and termination codes, signed center and amplitude |
| 5–8 | `G2Err`, `G2Quit`, `G2Center`, `G2Amp` | Second Gaussian fit, in the same order |
| 9–10 | `L1Err`, `L1Quit` | First linear fit error and termination codes |
| 11–12 | `L2Err`, `L2Quit` | Second linear fit error and termination codes |

In **GCB(±)**, window 1 is negative and window 2 is positive. In every single-window mode, window 1 is the selected side, including **G(+)** or **L(+)**. Fields for unattempted fits remain `NaN`. For example, inspect the first pixel of a **G(+)** result with `Print demo_G_Gap_QC[0][0], demo_G_Gap_fit[0][0][3]`. The second number is the center from `G1Center`.

**A positive QC code identifies the calculation used.** Inspect the corresponding `Err` and `Quit` fields (Igor's `V_FitError` and `V_FitQuitReason`) and the original spectrum before interpreting a peak. A finite map value alone cannot establish fit quality. In **GCB(±)** both linear fits run even if the Gaussian centers qualify. A recorded linear fit therefore does not tell you whether the fallback was used. Check for QC 4. The second linear fit uses the residual after the first subtraction.

The input check covers the whole trace before smoothing. A single zero, a mixture of zeros and missing values, or a constant nonzero spectrum still reaches the fitting routine. An in-bounds window needs at least four finite points for the Gaussian fit or two for the line. A fit with a nonzero error code supplies no estimate.

The viewer attempts an automatic histogram fit only when all pixels are finite, at least five are present and the map is nonconstant. **An open histogram can still show the previous run.** If the map contains `NaN` or otherwise fails these checks, the viewer skips the fit. Inspect the current map and diagnostic waves directly.

**Copy any `W_coef` values you need before using the full viewer.** Display and histogram routines can reuse these coefficients.

## PR-QPI

Choose **Fourier analysis → PR-QPI → Do it**. For a conductance cube named `grid`, the equivalent command for the default mode is `DBD_PRQPI("grid",1)`. All four modes write `<input>_PR_QPI`. Record the mode and duplicate the result before changing it.

**Use a uniform bias axis in dimension 2.** For an origin V₀ and increment ΔV, layer i pairs with `round(−2V₀/ΔV) − i`. The mirror index −2V₀/ΔV must be within 0.001 of an integer. Zero can fall halfway between samples. If only some layers have opposite-bias partners, unmatched layers become `NaN`. If none pair, the procedure stops. A list of bias labels alone cannot calibrate this calculation.

At the same wavevector, let A be the complex Fourier coefficient at the selected bias and B the coefficient at the opposite bias.

| Mode | Method | Spatial grid |
|---|---|---|
| 1 · Phase FFT & cvtcmplx(src) | Default. Multiply the magnitude of A by the cosine of the phase difference. | Full complex FFT |
| 2 · Phase FFT & real(src) | Same phase calculation, with the missing half of the real-input spectrum reconstructed. | Even first dimension of at least four samples |
| 3 · Phase Cal. & cvtcmplx(src) | Project A onto the phase of B. | Full complex FFT |
| 4 · Phase Cal. & real(src) | Project first, then average over four rotations. | Same requirement as mode 2 plus a square grid and equal absolute spacing on both axes |

Modes 3 and 4 compute `Re(A × conj(B)) / abs(B)`. Only mode 4 applies a subsequent rotational average. A zero reference B gives `NaN`. If A is zero and B is nonzero, the projection is zero. For example, A = 3 + 4i and B = 2i give a projection of 4. Reversing the reference phase by π changes the sign.

Mode 4 rotates Fourier bins around the zero-frequency bin with periodic indexing. On a 16 × 16 grid this keeps the origin at (8, 8). A missing contribution leaves the fourfold average undefined. Choose a mode without averaging to inspect directional differences.

## C4 and C6

Open a calibrated real 2D image. In **Fourier analysis → FFT Engineer**, choose **Launch C4** for two directions or **Launch C6** for three directions on a triangular or honeycomb lattice. Use the A and B peak controls beside the selected launch button. The C6 workspace stores its own vectors and results. The coordinates in both windows are in cycles per spatial unit.

For **C4**, draw a marquee around the first Bragg peak in the FFT window and click **Get A**. Repeat for the second peak with **Get B**. Choose **Lckin/Ftd** and leave **Which Q?** on **Just Fitted** to use the measured vectors. Edit **QAX/QAY** or **QBX/QBY** below the enlarged peaks. To reuse that selection, click **Save Q** in this window. This replaces `GlobalQA` and `GlobalQB` in the source data folder. Choose **Global** in a subsequent calculation to read those waves.

For **C6**, the FFT window has its own **Save Q** and **Global Q** controls. See [sixfold analysis](#sixfold-analysis) for the third peak and the constrained QCX/QCY fields.

The standalone C4 **Old** lock-in shows read-only coordinates. Its separate **FFT Filter** shows the stored half-spectrum at the same reciprocal scale as the full spectrum. Partial coverage is expected.

For C4, missing values are zero-filled in a working image. Check the mask around defects. The combined filter can address the conjugate peak in a real FFT half-spectrum while demodulation keeps the signed Q.

### Gaussian width

**W** is the positive input `avedia`, in the spatial units of the wave. Where shown, the reference circle has diameter W. In the combined 2D lock-in and Lawler–Fujita windows, the footer gives both W and the corresponding real-space Gaussian full width at half maximum (FWHM). For a target FWHM of D, enter **W = πD**.

| Setting or target | W and reference diameter | Gaussian FWHM |
|---|---:|---:|
| Repeat a run with W = 40 Å | 40 Å | 12.7324 Å |
| Express W in lattice periods a | 6.4a | 2.0372a |
| Request a 2 nm FWHM | 6.2832 nm | 2 nm |

The FFT axes use spatial frequency f in cycles per unit length. Each Gaussian factor is proportional to `exp(−|f − f₀|²/w²)` with `w = 2√(ln 2)/W`. Its continuous real-space envelope is proportional to `exp(−π² w² |r|²)`. The full width between the half-height points is `2√(ln 2)/(πw) = W/π`. The corresponding standard deviation is `W/(2π√(2 ln 2))`. This is an amplitude-envelope width. Sampling, padding, boundary normalization and nearby Fourier components affect the measured response. The width alone cannot establish experimental resolution.

The same width convention applies to the Gaussian in the 2D lock-in, Lawler–Fujita correction, viewer layer lock-in and matching low-pass, peak and linecut filters. A Fourier peak fit reports widths in reciprocal units. The low-pass filter can replace its working image, so use a copy.

### C4 amplitude calibration

Choose **Correct Amp** in **C4 Lckin/Ftd**. For each selected Q, the moving window uses the direction `atan2(QY,QX)` and the period `1/|Q|` in spatial units. The QA and QB vectors are independent. Record W, the two vectors, angular offset, individual factors and common gain.

The sampler converts each direction to pixel coordinates using the physical X and Y increments. It steps along the axis with the larger absolute pixel component. A window must start on a finite pixel and contain at least two finite samples with a positive peak-to-peak range. Short windows at the edge count if they meet those conditions. Histograms span the full finite range. Scale bars on the amplitude and contrast maps use the source image calibration.

For each direction, divide half the mean accepted peak-to-peak range by the mean finite lock-in amplitude. Both amplitude means must be positive. **Gain** is the arithmetic mean of the two factors. If the factors are 1.90 and 2.18, the software multiplies both raw amplitude maps by 2.04, preserving their relative contrast wherever defined.

The QA and QB plots share amplitude and probability axes. Blue shows half the peak-to-peak range in accepted moving windows. Orange shows the calibrated lock-in amplitude. Each curve uses the same 80 bins and reports the percentage of samples per bin. The two maps below share an amplitude scale. The last row shows signed and absolute contrast.

| Control | Effect |
|---|---|
| **Offset (°)** in **Lckin/Ftd → Correct Amp** | Starts at 0°. Adds the same rotation to each direction calculated from its own Q vector. Only the moving windows rotate. Q, both periods and the raw lock-in waves stay fixed. |
| **QA (°)** in standalone **Cr** | Sets the absolute direction of A. B follows at A minus 90°. Both keep the window length entered at launch. |
| **Reset** | Restores zero offset in the linked window or the original angle in **Cr**. |
| **Refresh** | Repeats calibration. An edit to W or Q in **Lckin/Ftd** also refreshes a linked window for the same source image. |
| **Map min** and **Map max** | Set display limits for both calibrated amplitudes. The limits persist across refreshes. Gain, data and contrast limits stay unchanged. |
| **Auto range** | Restores a shared scale from zero to the largest value in either calibrated amplitude map. |

### Signed contrast

In **Lckin/Ftd**, standalone lock-in and **Correct Amp**, each C4 or C6 signed contrast map gets its own color limits. For a map F, the viewer takes the largest absolute value M among finite pixels and displays [−M, +M]. The custom `dvg_seismic` table runs from dark blue through white at zero to dark red. An all-zero map stays white. If all finite pixels are zero or none are finite, the viewer uses [−1, +1] and leaves the wave intact. If `dvg_seismic` is unavailable, the viewer uses `dvg_LKong3`. If both tables are missing, load `KP_NewColorTables.itx`.

For example, a contrast range from −0.08 to +0.03 displays with limits of ±0.08. Changing W, Q or the amplitude calibration can change the limits. Read the color bars or compare the underlying waves across directions.

### Sixfold analysis

1. Open a calibrated real 2D image and choose **Launch C6**. Find the first shell of Bragg peaks. Box one peak and click **Get A**, then box another about 60° or 120° away and click **Get B**. Each button fits the peak in the marquee. The FFT marks all six positions.
2. For an acute pair QC = QB − QA, and for an obtuse pair QC = QB + QA. Optionally box either member of the third pair and choose **Get C**. The fit adjusts all three measurements with equal weight to satisfy the relation. Q coordinates are cycles per spatial unit.
3. **Save Q** writes `root:Packages:rqScopeC6:globalQ`. Use **Global Q** to recall the selection on a compatible image. The results folder normally sits beside the source as `C6_<wave>`. It contains the working image `r6Raw`, measured peaks `r6Measured` and final vectors `r6Q`. Launch replaces nonfinite values with zero in its working copy.
4. Open **Lckin/Ftd** to compare A, B and C. W is the reference diameter in spatial units and the Gaussian envelope has FWHM = W/π. **2D Lock-in** and **FFT Filter** also run separately.
5. Edit **QAX/QAY**, **QBX/QBY** or **QCX/QCY** below the corresponding column. An edit to QA or QB updates QC. An edit to QC splits the change equally between QA and QB while preserving the vector relation. For example, increasing QCX by 0.01 for an acute pair decreases QAX by 0.005 and increases QBX by 0.005. For an obtuse pair both increase by 0.005. A manual edit clears the extra **Get C** measurement.

For a closer look at a peak, draw a small marquee and use **Refine Q**. The calculation searches an N × N grid for the smallest median phase gradient. Use **Save A**, **Save B** or **Save C** to accept the selection. Larger N increases the number of lock-in calculations quadratically.

| Tool | Read the result |
|---|---|
| Lock-in | `r6AmpA` and `r6PhiA` give amplitude and phase in radians for A, with corresponding B and C waves. For amplitudes a, b and c, `r6FrA` is (2a − b − c)/(2a + b + c). The other two contrasts cycle the labels. |
| Correct Amp | The three ratios in `r6AmpRatios` give one common gain, their arithmetic mean. The corrected amplitudes are `r6GainA`, `r6GainB` and `r6GainC`. |
| FFT Filter | `r6FtdA`, `r6FtdB` and `r6FtdC` each retain a pair of opposite peaks. `r6FtdAll` combines their contributions. |
| LF drift | The fit unwraps and subtracts the mean of each phase separately. It fits two displacement components to all three phases by least squares, using φᵢ = 2π Qᵢ · u. Inspect `r6Ux`, `r6Uy` and the residuals `r6ResA`, `r6ResB`, `r6ResC` in radians. The corrected image is `r6LF`. Apply the field to a stack on the same XY grid to obtain `r6LF3D`. |
| Cal Tensor | Inspect the signed strain components `r6Exx`, `r6Eyy`, `r6Exy` and the rotation `r6Rotation` in radians. Plane subtraction changes the uniform part of the strain. |
| Coef 6 and Strain 6 | The table shows a copy of the selected vectors in `r6CoefQ`, the corrected vectors `r6FitQ`, the area-preserving matrix `r6Corrections` and the apparent strain `r6Strain`. Editing the copy leaves `r6Q` unchanged. Changing the selection closes the table. Apparent strain can include scanner distortion. Absolute isotropic dilation requires an independent length reference. |
| Shear | Use **Go** for an image or the adjacent **3D** for a stack. The corrected waves are `r6Sheared` and `r6Sheared3D`. |
| Symmetrization | Use a real FFT magnitude image with both axes spanning Q = 0. **C6** averages six rotations. **D6** also includes the six reflections. **M0** through **M150** use individual mirror axes spaced by 30° from the reference axis. **Sym. All** compares all eight averages with the input. |

**How C6 calibrates amplitudes.** For each direction, the routine first subtracts the lock-in reconstructions of the other two directions. It measures half the peak-to-peak range along a centered line segment on that residual image. **Periods** sets the segment length in periods of the selected Q vector. The default is one period. **Offset (°)** rotates all three segments. Each segment must fit entirely inside the image. The calibration ratio uses the mean half range and mean lock-in amplitude over the same valid pixels. Keep these settings with the gain when comparing images.

## Drift and strain

Choose **LF drift** in the C4 or C6 FFT window after selecting the Bragg peaks. Open **Results** to compare the input, corrected image and both displacement components. Both symmetries provide **Phase** and **FFT**. C4 adds **Jumps** and **Padded IFFT**. C6 adds **Residual** for the phase left after the displacement fit. Switching tabs only changes what is visible. W edits recalculate the data and keep the active tab.

### Inspect the C4 phase maps

Open **C4 2D → Phase**. The upper maps show the wrapped phases for QA and QB. With **Cond A** and **Cond B** set to 1, a circle marks the center of each pixel cell with nonzero phase winding. The count above each map refers to that direction alone. Changing a threshold from 1 changes its label to **Residues** because the jump criterion then differs from π.

The lower maps show the unwrapped phases. For each direction, `cnfyj2D` routes branch cuts between opposite residues or to the image boundary, favoring paths with low local lock-in amplitude. It adds integer multiples of 2π to the original phase samples. The standalone **Jump 2D** tool still calls `cnfyj`.

Check **Jumps** and compare nearby values of **W** before applying the displacement field. A circle flags a phase winding at the chosen window size. It does not by itself establish a lattice defect. If a map has more than 4096 residue cells, processing stops. Check the Bragg peaks, W and thresholds.

### Apply the displacement field

1. Run the Lawler–Fujita (LF) correction on the reference image. For C4, the `xx_` and `yy_` coordinates assign a measured point (x, y) to (x − uₓ, y − uᵧ). Keep the signs of both displacement components.
2. For a cube, use `LFt` with those coordinates and the original data in (x, y, layer) order. Check the spatial dimensions, offsets, increments and units. Equal dimensions alone cannot establish registration. Each layer must share the reference grid.
3. Inspect the first and last coordinates of both output axes. A denser sampling grid keeps the same endpoints. Crop all corresponding layers to a common finite region before computing an FFT.

`LF` maps a measured position `s` to `s − u(s)`. The `xx_` and `yy_` waves retain that mapping. For an output pixel at `R`, the sampler starts at `R` plus the mean displacement rounded to whole pixels along each axis. It then applies four updates of `s ← R + u(s)`. Each update reads both displacement components at the same previous position by bilinear interpolation. The final step samples the original image once with a 4 × 4 Keys bicubic kernel (parameter −0.5). `LFt` uses the same rule for each layer.

A source point outside the image gives `NaN`. Four updates can leave substantial position errors near discontinuities. Inspect the displacement gradients, the corrected lattice and its Fourier peaks together. In C6, inspect all three phase residuals before applying the field to a stack.

### Read strain components

On the **Fourier analysis** tab, find **Tensor 4** and **Tensor 6** under **Nano. Strain**. Check the background settings before comparing signed components. Subtracting a displacement plane changes uniform strain, and scanner distortion can contribute to apparent strain.

- **C4 · Tensor 4** starts with a polynomial order of 2. Set the order to 0 to retain the original displacement background. Each derivative uses the previous sample if finite, then the next sample if necessary. A missing center or no usable neighbor gives `NaN`. Angle scans report unsigned magnitudes.
- **C6 · Cal Tensor** starts with **Subtract fitted displacement planes** unchecked. The derivatives use centered differences in the interior and one-sided differences at the image edges. `r6Exy` stores half the sum of the two cross derivatives. `r6Rotation` stores half their signed difference in radians.

## Models

### Junctions

The P(E) panel uses the pair resistance quantum, evaluates the zero-frequency endpoint analytically and includes capacitive noise once. It normalizes the full distribution before cropping the plotted window.

- The panel starts at 65 mK, 30 Ω, 3.5 fF and 1.6 nA, with an 80 µeV antenna resonance and damping parameter 0.6. The signed frequency cutoff is 48 meV. The standalone `CalculateP0E(T)` preset uses 100 Ω, no antenna and an energy window of ±30 meV.
- `P0_E` has its own energy grid. Align it to `PN_E` or `P0_E_conv` by energy before taking any pointwise combination. The distributions use eV and eV⁻¹. The axes of `IV_pe` and `dIdV_pe` are in V, with output in A and S, respectively.
- Output grids include zero. An even requested count is reduced by one. `NW_pe` sets a lower bound for the number of signed frequency samples. Read the actual steps, cutoff and probability checks with `Print note(P0_E_conv)`. Extreme settings can exceed the grid capacity.
- The default distribution describes charge 2e. Specify a suitable single-electron environment for a quantitative single-electron calculation.

### Spectra and Chern readouts

For the signed retarded self-energy in Haldane, Qi–Wu–Zhang (QWZ) and FeSC, enter Im Σ = −Γ for a positive half-width Γ. The two curvature panels report their respective lower- and upper-band integrals. Use `Chern_QWZ1` and `Chern_QWZ2` for QWZ, or `Chern_H1` and `Chern_H2` for Haldane. Refine the mesh before assigning a phase near a gap closing. A coarse grid can give a noninteger integral.

### QHZ pairing and reference curves

Open **Models → Chiral Majorana mode → Qi-Hughes-Zhang**. Choose **Pairing** in the interactive window. The spin state follows the orbital symmetry automatically. The same numbering applies to scripts that set `pairmode` and to the starred slab, LDOS and spectral-function dialogs.

| Menu choices | Mode numbers, in order | Spin state |
|---|---|---|
| `s`, `s+is`, `s±`, `dx2-y2`, `dxy` | 1, 2, 4, 5, 6 | Even-parity singlet |
| `px+ipy`, `px`, `py` | 3, 7, 8 | Odd-parity triplet, S<sub>z</sub> = 0, **d** parallel to z |

The three odd-parity choices use the symmetric spin matrix σₓ. In the electron-up, electron-down, hole-up, hole-down basis, the upper-right block is f(k)σₓ. For `px`, `py` and `px+ipy`, f(k) is `ReD` times sin(kₓ), sin(kᵧ) and sin(kₓ) + i sin(kᵧ), respectively.

In **Slab**, the band plot identifies the pairing and spin state above the curves. Its horizontal axis gives kₓ in lattice units. Move cursor A on the gray Δ–m diagram to set m and the real gap amplitude. The fixed s-wave reference at μ = 0 is `|m| = |Δ|`, shown as `Δ = |m|` over the displayed nonnegative range. The shading stays fixed when you change pairing and cannot identify the topological phase of the selected model.

The interactive **Slab** view follows the pairing even if you close its gray reference diagram. The starred **Slab** command opens a separate plot for each calculation. Displayed bands live in individual `rqBandsN` folders. The solver writes `em1`, `em2` and subsequent waves in the working folder, so copy any of these working waves that you want to keep before the next calculation.

The **Chern** and **Z** buttons evaluate Berry curvature for fixed two-by-two reference blocks. Their definitions are independent of `pairmode`.

| Buttons | Reference calculation |
|---|---|
| **Chern(m=0)** and **Z(Δ,m=0)** | Constant pairing at m = μ = 0. The curvature maps use the magnitude of the complex gap. The line scan varies the real gap and uses its absolute value. |
| **Chern(Δ=0)** and the two **Z** scans at Δ = 0 | Unpaired particle and hole blocks. The scans vary m at fixed μ or μ at fixed m. |

To assign a topological phase to a selected pairing, check the bulk gap over the Brillouin zone and calculate the invariant for that Hamiltonian. Selecting `px+ipy` alone establishes neither a gap nor a Chern number.

### Slab spectra and layer weights

- Layer weights use squared magnitudes of the complex eigenvectors. The momentum average counts distinct points. A grid of 1,201 points including −π and +π gives 1,200 contributions.
- In **\*(LDOS)**, select **E** for `QHZ_LDOS_m` or **Index** for `QHZ_eigenvector_m`. Use at least two layers and at least four momentum points including both endpoints. Each layer sums all four Bogoliubov–de Gennes components. A tunneling conductance calculation also requires an electron projection and a tunneling model.
- In **\*(A[k,ω,L])**, choose **Weight? → No** for the entire strip. With **Yes**, positive ξ measures distance from layer 0 and negative ξ from the last layer. The weights decay with distance on the scale of |ξ| layers. Save a copy of `cut_slabQHZ` before changing the settings.
- Before calling `QHZslabcutc(m,mu,ReD,ImD,nslab,numxy,ratio,xi,Vmax,mode)`, open the QHZ model to initialize `xi_QHZ` and set A, B and the spectral half-width. Supply `xi` explicitly to choose the edge and decay length.
- Use a finite, nonzero half-width for the QHZ bulk spectra, band cuts, slab spectra and `QWZSpectralFunction2`. These routines use its absolute value.

### RCSJ and dSC

**RCSJ Model.** Set a positive β<sub>c</sub> and a nonnegative temperature. The phase evolves in double precision. The reverse sweep reaches −1.50 I<sub>c</sub> and turns there. Adjacent sweep segments share their endpoints. Changing the main temperature sets both temperatures. **Voltage only** changes the temperature of the time trace while leaving the sweep temperature unchanged.

**dSC.** In scripts that use `plotdgap` or `UserFunctionG`, the gap global is `dd`. The function argument is `delta` and the output wave is `spectra`.

## Analysis records

**Standard** is active by default, including when the log window is closed. For a workflow that must run without new analysis log entries, call `RQL_Set(0)` before the first operation. Save the PXP to retain that choice. Use `RQL_Set(1)` to resume Standard or `RQL_Set(2)` for frequent control changes. The levels apply to the current experiment.

Choose **rqScope → Analysis Log…** or enter `RQL_Open()` to inspect entries. Click **Refresh** after a calculation. The [Analysis Log guide](ANALYSIS_LOG.md) explains how to compare runs and export the records. The window can take focus. Return to your data graph before running a command that uses the front graph or its cursors. Reserve `root:Packages:rqScope:AnalysisLog:` for the logger and review saved paths and parameters before sharing the experiment.

For a reproducible comparison, save the original data, chosen channels, bias convention, axis units, calibration, selected region and processing parameters. Keep the map, diagnostic waves and any masks together. C6 writes a separate `r6History` wave. Check both histories for file paths and identifiers before sharing a PXP.

[Analysis Log guide](ANALYSIS_LOG.md) · [Startup variables](STARTUP_STATE.md) · [Function index](FUNCTION_INDEX.md)
