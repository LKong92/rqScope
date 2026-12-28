# rqScope update log

## 9.04.42 · Web manual build

- **rqScope → About rqScope… → Documentation** opens the [online manual](https://lkong92.github.io/rqScope/) from the source installation and the packaged experiment.
- The [interactive panel map](https://lkong92.github.io/rqScope/explorer.html) links visible controls to their procedures. Search includes workflows, instrument guides, the panel guide and the function book.
- The [web manual package](https://github.com/LKong92/rqScope/releases/tag/v9.04.42-web) also includes the offline site. The analysis code is unchanged. The original 9.04.42 release remains available for reproducibility.

## 9.04.42 · 27 December 2026

### Main panel and viewers

- The six-column panel opens on the right and measures 1,104 × 830 logical points. The five tabs, 431 control IDs and 420 callback bindings are preserved.
- **Launch Linecut** places the cut beside the 3D viewer on the same screen. Move the cursors on the original map to adjust **2Point** and **Circular** paths. For **FreeHand**, draw the path and click **Go**.

### C4 amplitude calibration

- **Correct Amp** overlays the moving-window and calibrated lock-in distributions for each direction. Both plots use common axes and 80 shared bins. The two amplitude maps share adjustable color limits.
- Each plot reports its effective angle and scale factor. **Gain** reports the mean of the two factors, applied once to each amplitude map.
- Editing W or either Q vector in **C4 Lckin/Ftd** refreshes the linked calibration. **Offset (°)** rotates the two sampling directions together while preserving the selected vectors and periods. The standalone **Cr** window accepts a QA angle.

[Workflow guide](WORKFLOWS.md) · [Validation](VALIDATION.md) · [Release files](https://github.com/LKong92/rqScope/releases/tag/v9.04.42)
