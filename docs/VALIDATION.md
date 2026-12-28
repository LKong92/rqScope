# rqScope 9.04.43 validation

For a quick check, load [test_color_limits.itx](../scripts/test_color_limits.itx) as Igor Text with the main panel open. In a separate disposable copy of the template, load [test_junction.itx](../scripts/test_junction.itx) with the **P(E)** window closed. Each script should report zero failures in History.

## Panel and viewers

Open a fresh copy of the [template](https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_Template_20261228_v90443.pxp) in Igor Pro 9.04. See the [workflow guide](WORKFLOWS.md) for the controls and their conventions.

1. Open the main panel and check its position, dimensions, version, separator and “Developed by Lingyuan Kong” footer. Inspect all five tabs and the single-line **3D to 2Ds (Grid Map)** button. The panel contains 431 controls and 420 callback bindings. With an internet connection, choose **rqScope → About rqScope... → Documentation** and check that the [web manual](https://lkong92.github.io/rqScope/) opens in the browser.
2. Run **C4 Lckin/Ftd → Correct Amp** on a periodic test image with fixed W and Q vectors. Start at zero offset. Check the two factors and their mean, then confirm that the gain is applied once to each amplitude map. Check that all four displayed distributions use the same 80 bins, sum to 100% individually and share axis ranges.
3. Change **Map min** and **Map max**. Verify equal limits on the amplitude maps and unchanged data and gain. Adjust **Offset (°)** and compare against sampling with that angle added to both original directions. Check Q and the raw lock-in amplitudes. Use **Reset** and confirm recovery of the original factors. Test **Auto range**, then change W and QB independently and compare the live result with a new calibration. Check **Cr** separately with an absolute QA angle.
4. Open a calibrated cube and **Launch Linecut**. Verify that the map and cut fit on the same screen without overlap. Exercise **2Point**, **FreeHand → Go** and **Circular**. Compare each extracted spectrum with the corresponding source pixels.

### Ideal full-period reference

Run `python3 -B scripts/check_conventions.py` for a separate check of the gain formula. The synthetic image is 4 cos(u) + cos(3u) + 3 cos(v), with u = 2πi/8 and v = 2πj/10 on an 8 × 10 grid. The half ranges are 5 and 3. The normalized fundamental Fourier magnitudes are 2 and 1.5. The two factors are 2.5 and 2, giving a gain of 2.25 and calibrated magnitudes of 4.5 and 3.375. These values describe ideal full-period Fourier coefficients. Igor uses a finite Gaussian window.

### C4 phase check in the updated 9.04.43 build

In the Igor command line, run `Print Exists("cnfyj2D")`. The updated procedures return 6. In **C4 2D → Phase**, set both thresholds to 1. Check the two counts against the circles on the wrapped phase maps. Change W, then restore the original value and check that the same circles return.

We checked the updated template in Igor Pro 9.04 with a synthetic distorted lattice. The counts and marker coordinates persisted after saving and reopening the experiment. Changing W to a setting with zero winding cleared both sets of markers. The existing `rqScopeTestLF()` checks also passed.

### Recorded checks for 9.04.42 in Igor Pro 9.04

These measurements describe 9.04.42, before the C4 phase unwrapping update. Opening the template directly and reopening the panel from the menu both gave a 1,104 × 830 panel with 431 controls and 420 callback bindings. Use the [template checksum](https://github.com/LKong92/rqScope/releases/download/v9.04.43/SHA256SUMS.txt) to verify the 9.04.43 PXP.

**C4 Correct Amp.** Twelve comparisons against 9.04.41 used the same synthetic image and matched sampling angles, periods and lock-in settings in each pair. Cases included changes to W, QA and QB, a shared offset, manual angles and live refreshes. Both plots used the same 80 bins and identical horizontal and vertical limits. The linked calibration also refreshed with Lawler–Fujita correction enabled.

| Quantity | Largest absolute difference from 9.04.41 |
|---|---:|
| Individual QA or QB factor | 2.665 × 10⁻¹⁵ |
| Shared gain | 1.777 × 10⁻¹⁵ |
| Calibrated amplitude | 2.132 × 10⁻¹⁴ pm |
| Signed or absolute contrast | 2.221 × 10⁻¹⁶ |

For example, the initial directions of 0° and 90° gave a gain of 2.012575. An offset of +7° changed the sampling directions to 7° and 97° and the gain to 2.164478. **Reset** restored 2.012575.

**3D viewer and Linecut.** On a 1,512 × 982 screen the viewer measured 707 × 657 on the left and Linecut measured 751 × 657 on the right, with a 14-point gap. A 33-point **FreeHand** path sampled 81 biases per point. All 2,673 source values matched exactly. The exported cut matched the 9.04.41 file byte for byte. Its 13,365 interpolated values differed from an independent reference by at most 5.96 × 10⁻⁸. The straight, circular and short circular cuts matched all 8,181, 9,801 and 1,377 source values respectively.

**Additional checks.** The 768 × 768 Lawler–Fujita displacement fields, corrected image and two-layer output matched 9.04.41 byte for byte. Five synthetic gate rows retained their coordinates and the expected valid bias range. The matrix color and junction scripts each reported zero failures in separate copies of the template.

## Running the included tests

Use a separate, disposable experiment for each Igor test. Some tests create waves, replace named outputs or open windows. The [five-layer example](WORKFLOWS.md#a-five-layer-example) is a short interactive check.

| Test | How to run it |
|---|---|
| Color limits, junctions, GapMap, layer means, PR-QPI, line scans, numbered waves, summul2 and the analysis log | Load the corresponding `test_*.itx` in [scripts](../scripts/) as Igor Text. Read its first lines for setup and check the failure count in History. |
| Bias matching | Load [test_grid_maps.ipf](../scripts/test_grid_maps.ipf) alongside rqScope and run `rqScopeTestGridMaps()`. Expect `25/25 cases passed`. |
| Lattice drift | Load [test_lf.ipf](../scripts/test_lf.ipf) and run `rqScopeTestLF()`. Inspect the output in `root:rqScopeLFTest`. |
| Grid reader | From the extracted package root, run `python3 -B scripts/make_test_grids.py scratch` to create a new directory of synthetic grids. Load [test_grid.ipf](../scripts/test_grid.ipf) alongside rqScope in Igor, run `Print RqGridReadTest("")` and select `uPair.3ds` without holding modifier keys. Check for `rte=0` and three wave references (height, current and LIX). |

The synthetic grids test the direct Nanonis reader. They contain no lock-in Y channel, so use the reader test above to inspect them.

The optional Python checks use the standard library. They check mathematical conventions and generate synthetic inputs independently of Igor. Opening the template and running the analysis tools require only Igor Pro.
