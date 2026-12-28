# OMICRON MATRIX loader in rqScope

rqScope imports MATRIX voltage grids, Z topographs, and independent voltage spectra directly in Igor Pro 9. The loader reads parameter chains and channel payloads without a Python runtime.

## Menu

Choose **Data → Load Waves → Load OMICRON Matrix**.

| Command | Igor entry point | Use |
|---|---|---|
| Load Grid: all channels | `MatrixLoadGrid()` | Load a voltage-grid channel and all matching grid channels |
| Load Topology: folder | `MatrixLoadTopologyGraph()` | Batch-load Z topographs from one acquisition folder |
| Load Spectra: folder | `MatrixLoadSpectra()` | Batch-load independent voltage spectra |

## Voltage grids

Choose a channel result such as `--39_1.I(V)_mtrx`. The matching `_0001.mtrx` parameter chain and all selected acquisition channel files must remain together in the original folder.

The loader validates every matching channel before creating permanent output. A successful import uses a unique `root:Matrix_<run>_<serial>_` prefix for the following outputs.

- one calibrated 3D wave per channel
- `xAxis` and `yAxis` waves in metres
- `biasAxis` in volts
- a text `channels` table recording wave names, units, and source files
- wave notes containing acquisition parameters and calibration metadata.

The loader requires a complete forward/up CITS subgrid of at least 2 × 2 spatial points, with at least two distinct voltages on Spectroscopy Device 1. It supports a single sweep without ramp reversal. A missing parameter link, incomplete channel or unsupported layout stops the grid import.

## Topography folders

Choose a folder containing `*.Z_mtrx` files and the matching parameter-chain files. Each acquired direction is written as a separate `root:DataN` 2D wave. By default trace/retrace directions are included. The function arguments can control retrace import and x-axis flipping.

Output wave notes record the source file, direction, spatial convention, calibration, acquisition parameters, and whether the scan was incomplete. Pixels not acquired before an interrupted scan remain `NaN`. `root:File_Name` and a collision-safe `root:TopoSourceFilesN` table map each `DataN` wave to its file. An older text `File_Name` list is archived first.

## Independent spectra folders

Choose a folder containing `*(V)_mtrx` spectra and their matching parameter-chain files. Curves are written as collision-safe `root:STSN` waves. Bias is scaled in volts, signal data uses the recorded calibrated unit, and the default orientation is ascending bias.

Trace and retrace are stored as separate waves by default when both are available. `root:File_Name` and `root:STS_SourceFiles` describe the latest successful batch. The loader archives earlier text lists. Unacquired points in incomplete spectra remain `NaN`.

## Aligning grids and topographs

Before overlaying a grid and a Z image, check `Trace`, `FlipX` and `SpatialConvention` in both wave notes. Even with matching array sizes, the default x orientation and sample positions differ.

| Import | Default x order | Sample positions along x for width W and N points |
|---|---|---|
| Voltage grid | Reversed (`flipX=1`) | Both endpoints are included. The first point is at 0 and the spacing is W / (N − 1). |
| Z topograph | Forward (`flipX=0`), with retrace aligned to trace | Pixel centers. The first point is at W / (2N) and the spacing is W / N. |

The same spacing conventions apply along y using the scan height and number of rows. The topograph stores scan offsets and angle in the notes without applying them to the local axes. Check registration with a feature visible in both images before transferring a displacement field.

## Programmatic use

Run one command at a time. These examples use the menu defaults and open a file or folder picker.

```igorpro
MatrixLoadGrid(biasAscending=1, flipX=1)
MatrixLoadTopologyGraph(includeRetrace=1, flipX=0)
MatrixLoadSpectra(biasAscending=1, includeRetrace=1)
```

To supply a path in a script, add the named argument `filePath` for a grid or `folderPath` for a batch. Set `biasAscending=0` to keep acquisition order or `includeRetrace=0` to load only the trace.

## Data integrity and current limits

- MATRIX magic, block bounds, parameter chains, payload sizes, sample type, calibration, dimensions, and generated names are validated.
- Supported sample payloads are signed 32-bit MATRIX samples with supported linear or multilinear transfer functions.
- Folder imports can skip individual files. Check History for skipped and partial files, then compare the imported wave names with the source list. The two folder loaders share `root:File_Name`, which holds the latest successful batch.
- Source tables and wave notes can include full file paths. Check them before sharing an experiment.
- Incomplete topographs and spectra preserve their original geometry and mark unacquired data as `NaN`.
- The loader does not guess how to combine unknown multi-curve layouts, interleaved spatial spectra, or unsupported reversal/repetition modes.

The [loader source](../src/OmicronMatrixLoader.ipf) credits [access2theMatrix 0.4.4](access2theMatrix-LICENSE.txt) (BSD) for the MATRIX format definitions.
