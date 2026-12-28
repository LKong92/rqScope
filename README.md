# rqScope

**Real- and reciprocal-space analysis of STM/STS data in Igor Pro**

rqScope brings scanning tunneling microscopy and spectroscopy into one Igor Pro experiment. Open a spectroscopic grid, move a cursor across a map to inspect local spectra, then follow a scattering peak through the Fourier maps of the same grid. The maps, spectra and fitted results remain available as Igor waves for plotting and further calculations.

Developed by [Lingyuan Kong](https://www.westlake.edu.cn/faculty/lingyuan-kong.html) · **Version 9.04.43** · 28 December 2026 · [MIT license](LICENSE)

[**Online manual**](https://lkong92.github.io/rqScope/) · [**Interactive panel map**](https://lkong92.github.io/rqScope/explorer.html) · [**Download the PXP template**](https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_Template_20261228_v90443.pxp) · [**Download the complete package**](https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope-9.04.43.zip) · [Citation](#citing-rqscope) · [Update log](https://lkong92.github.io/rqScope/CHANGELOG.html)

[![rqScope main panel in Igor Pro, with six columns for Workspace, Spectroscopy, Matrices, Fourier analysis, Imaging and plots, and Models](docs/assets/rqscope_main.png)](https://lkong92.github.io/rqScope/explorer.html)

**9.04.43 update**  C4 Lawler–Fujita correction now unwraps phase in two dimensions and marks singularities separately for QA and QB. [Read the Phase panel guide](docs/WORKFLOWS.md#inspect-the-c4-phase-maps).

## What you can do with rqScope

The six columns of the [main panel](docs/PANEL_GUIDE.md) organize the tools by task. Open a viewer to work interactively, or call the same procedures from an Igor script.

| Panel column | Typical tasks |
| --- | --- |
| **Workspace** | Import Nanonis topographs, spectra, line scans and grids. Browse an energy stack, compare a local spectrum with a regional average and extract a [linecut](docs/WORKFLOWS.md#viewer-and-linecuts) along a straight, freehand or circular path. |
| **Spectroscopy** | Average and normalize spectra, fit multiple peaks or superconducting line shapes, and extract gap values. For a full grid, use [Gap map](docs/WORKFLOWS.md#gapmap) in the 3D viewer to inspect the estimate, fit diagnostics and quality code at each pixel. |
| **Matrices** | Crop, interpolate, rotate or smooth images. Convert a cube into maps or linecuts and [average layers](docs/WORKFLOWS.md#layer-means) over a bias interval. |
| **Fourier analysis** | Track quasiparticle interference (QPI) across bias, compute [phase-referenced QPI](docs/WORKFLOWS.md#pr-qpi), measure local amplitude and phase with a 2D lock-in, and use lattice peaks for [Lawler–Fujita drift correction and strain analysis](docs/WORKFLOWS.md#drift-and-strain). |
| **Imaging and plots** | Overlay a square, triangular or honeycomb lattice on a topograph. Differentiate current–voltage curves, adjust trace offsets and color ranges, and format graphs with consistent axes and units. |
| **Models** | Simulate moiré patterns, superconducting spectra, vortices and competing orders. Explore [model Hamiltonians](docs/WORKFLOWS.md#models) through band structures, local densities of states and edge spectra. |

## Getting started

Use [Igor Pro 9.04](https://www.wavemetrics.com/support/versions) from WaveMetrics. Choose one of the two setups below for each experiment. Loading both copies of the procedures can cause duplicate definitions.

### Open a self-contained experiment

1. Download the [packed Igor experiment](https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_Template_20261228_v90443.pxp). Keep the original as a blank template.
2. Copy it into your project folder, rename the copy and open it in Igor Pro. The experiment contains the procedures and color tables.
3. Choose **rqScope → Open rqScope** to bring the panel back at any time. Choose **rqScope → About rqScope… → Documentation** to open the [online manual](https://lkong92.github.io/rqScope/).

### Install the source package

For a shared installation, extract the [complete package](https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope-9.04.43.zip). Choose **Help → Show Igor Pro User Files** and copy the entire [src](src/) folder into `User Procedures`. Name the copy `rqScope` and keep `KP_NewColorTables.itx` beside the procedure files.

In a blank experiment, choose **Windows → Procedure Windows → Procedure Window**. Add this line at the left margin and click **Compile**.

```igorpro
#include "Load_rqScope"
```

Choose **rqScope → Open rqScope** or enter `rqScope()` on the command line. Igor supplies the procedure libraries **Resize Controls**, **Peak AutoFind** and **Global Fit 2**.

Earlier **Kong Panel** scripts can still call `Kong_Igor_panel()` through `Load_KongPanel` or `KongPanel`. Keep only one installation in the procedure search path. Existing packed experiments retain their embedded code.

## From a grid to a linecut

1. **Load a grid.** In **Workspace → Automatic loading → Auto GridMp**, choose a Nanonis `.3ds` grid with scan height, Current and LI Demod 1 Y. Check the [channel calibration](docs/WORKFLOWS.md#nanonis-channel-calibration) before treating the lock-in signal as differential conductance. For OMICRON files, use **Data → Load Waves → Load OMICRON Matrix** and follow the [MATRIX guide](docs/OMICRON_MATRIX_LOADER.md).
2. **Inspect the map.** Move through the bias layers in the 3D viewer. Compare spectra at individual pixels with the average inside a marquee. Duplicate the height wave before opening **Multi-map** if you need the unlevelled topograph.
3. **Follow a feature.** Choose **Launch Linecut** and place the two cursors across the feature. The adjacent plot shows how the spectrum changes along the path. Choose **FreeHand** and click **Go** after tracing a curved feature.
4. **Check the reciprocal-space signal.** Inspect the corresponding Fourier maps across bias. For a lattice analysis, use **Launch C4** for two reference directions or **Launch C6** for three. See [how to select the peaks](docs/WORKFLOWS.md#c4-and-c6).
5. **Review the calculation.** Open **rqScope → Analysis Log…** and click **Refresh**. Check the recorded parameters and output waves. Save the experiment to keep the log with the data.

To try rqScope without a measurement file, [create a small test cube and check a layer average](docs/ANALYSIS_LOG.md#check-a-layer-mean) in a blank template.

## Documentation

[Open the online manual](https://lkong92.github.io/rqScope/) and search by a button label, task or Igor procedure. Use the [interactive panel map](https://lkong92.github.io/rqScope/explorer.html) to select a control, follow a [workflow](https://lkong92.github.io/rqScope/WORKFLOWS.html) or look up a signature in the [function book](https://lkong92.github.io/rqScope/FUNCTION_BOOK.html).

For offline use, extract **Complete ZIP** or **Source code (zip)** from the [9.04.43 release](https://github.com/LKong92/rqScope/releases/tag/v9.04.43) and open `index.html`. Both archives contain the same files. Keep the folders together to search the manual, select a control on the [panel map](docs/explorer.html) and follow its links to the [function book](docs/FUNCTION_BOOK.html). The experiment is in `templates/`. Verify it with [SHA-256](templates/SHA256SUMS.txt).

Read the [update log](docs/CHANGELOG.html) or its [RTF copy](docs/rqScope-update-log.rtf). In the packed experiment, run `DoWindow/F rqScopeUpdateLog` in the Igor command line to read the same history. The [validation notes](docs/VALIDATION.md) describe the included checks.

## Citing rqScope

> Kong, Lingyuan (2026). *rqScope* (version 9.04.43) [Computer software]. [GitHub](https://github.com/LKong92/rqScope/releases/tag/v9.04.43).

This update keeps the 9.04.43 version number. If you downloaded an earlier copy, open a fresh template or update your installed procedures. Saved packed experiments retain their embedded code. Record the download checksum or commit with your analysis. The [earlier 9.04.43 build](https://github.com/LKong92/rqScope/tree/9947e2685c7f34f1aa33c9c444487e36db0ecbbb) is available for reproducibility.

Cite the version you used for the analysis. [CITATION.cff](CITATION.cff) provides the metadata for this release. To reproduce work citing **9.04.42**, download [the archived 9.04.42 release](https://github.com/LKong92/rqScope/releases/tag/v9.04.42).

Several imaging, Fourier analysis and spectroscopic mapping routines grew out of the work reported in [Kong et al., *Nature* **640**, 55–61 (2025)](https://doi.org/10.1038/s41586-025-08703-x). The experimental data accompany that article. Please cite the article when using those data.

## Credits

Lingyuan Kong began developing the Igor procedures in 2016. The control panel took the name **Kong Panel** in 2023 and became **rqScope** in 2026. The [WaveMetrics author page](https://www.wavemetrics.com/user/lykong) lists related display and simulation tools.

- Pierre Richard and Hong Ding wrote the early Igor template on which parts of the package are based.
- The Nanonis reader draws on the loading conventions of Yuhki Kohsaka’s [Kohsaka Macro](http://www2.riken.jp/lab/magmatlab/kohsaka/km/cmdlist.html). The signal enhancement tools draw on Peng Zhang’s [curvature analysis](https://github.com/zhangpengphi/curvature).
- The MATRIX reader adapts format definitions from Stephan Zevenhuizen’s [access2theMatrix 0.4.4](https://pypi.org/project/access2theMatrix/0.4.4/). See the [BSD license notice](docs/access2theMatrix-LICENSE.txt).
- Codex assisted with preparing the GitHub distribution.

Copyright © 2026 Lingyuan Kong. rqScope is distributed under the [MIT License](LICENSE).
