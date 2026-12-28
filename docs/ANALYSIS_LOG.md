# Analysis Log in rqScope 9.04.43

Choose **rqScope → Analysis Log…** or enter `RQL_Open()` in Igor. The log opens in a separate window. You can work with the window closed, open it after a calculation and click **Refresh** to see the latest entries. Save the packed experiment (PXP) to keep the records and the selected level.

[Try a layer mean](#check-a-layer-mean) · [Interpret a GapMap](#read-a-viewer-gapmap) · [Look up a field](#event-fields) · [Check before sharing](#before-sharing-an-experiment)

## C6 history

[Launch C6](WORKFLOWS.md#sixfold-analysis) keeps a separate text wave, `r6History`, in the image’s C6 results folder. It timestamps launches, accepted Q selections, calculation updates and **Save Q**. An update records the mode, W and whether LF was needed. The recording levels and CSV export below apply only to the standard Analysis Log. Check `r6History` for Igor wave paths before sharing an experiment.

## Choose a recording level

| Level | Igor command | What changes |
|---|---|---|
| Off | `RQL_Set(0)` | Stops adding events. Existing rows remain available. |
| Standard | `RQL_Set(1)` | Default. Records button callbacks, procedure entries and arguments, popup and checkbox changes, and selected calculation details. |
| Detailed | `RQL_Set(2)` | Adds frequent events from editable controls, sliders, tabs and list boxes, plus selected marquee and cursor spectrum calls. |

Choose a level in **Recording** or use the command for the current experiment. Use `Print RQL_Mode()` to check the active value. A successful `RQL_Set` call returns the requested level. A return value of −1 means the change failed. Standard and Detailed capture rows quietly. Igor still shows its usual commands, messages and errors in History. Use Detailed when investigating a sequence of edits and return to Standard afterwards to limit log growth.

## Reading filter and fit records

The `args` entries retain their original parameter order. For the Gaussian workflows, `avedia` is W in spatial axis units. Selected `call` entries, including `lockinpnew` and `FTnew`, also report `FWHM_real` as W/π. The two empirical spectroscopy buttons add `model=empirical_real_numerator` to their `button` entries. A direct call can omit the button event. Record the procedure name, fixed coefficients and input waves as well as the fitted values.

The suggested command uses only the original `args` fields. [Check the suggestions](../scripts/test_width_log.itx) for an example with W = 40. See the [Gaussian width convention](WORKFLOWS.md#gaussian-width) and [empirical fit parameters](WORKFLOWS.md#spectral-fits).

## Check a layer mean

To see the difference between requested coordinates and sampled layers, use a fresh copy of the [template](https://github.com/LKong92/rqScope/releases/download/v9.04.43/rqScope_Template_20261228_v90443.pxp). Enter each line in Igor. The example creates a small test cube and a result wave.

```igorpro
Make/D/N=(4,3,5) logCube=2*r+10*p+100*q
SetScale/P z,-2,1,"mV",logCube
RQS_MeanLayers(logCube,1,-1,2)
Print logCube_integ[0][0], logCube_integ[3][2]
RQL_Open()
```

Expect **4** and **234**. With Standard recording, the calculation adds four rows for `RQS_MeanLayers` under one run ID. The window lists the newest event at the top, so read these rows from the bottom up.

| Stage | How to read this example |
|---|---|
| `call` | The requested endpoints are +1 and −1 mV on dimension 2. A direct function call can start here without a button row. |
| `input` | Check the full wave path and the five layers starting at −2 mV with a 1 mV step. |
| `axis` | The requested order gives indices 3 and 1. The calculation uses indices 1 through 3 inclusive, so `layers=3`. |
| `output` | Look for `logCube_integ`. The result retains the first two dimensions. |

The following commands reuse the same output name. Duplicate the first output now if you need to keep it.

1. Enter `RQS_MeanLayers(logCube,2,1,2)`. The mean at the origin should now be **7**.
2. Click **Refresh**. Select the newest `axis` row for `RQS_MeanLayers` and click **Compare previous**. The new interval uses layers 3 and 4. The earlier interval used layers 1 through 3.
3. To try a parameterized procedure, enter `SumlayerFFT3D2("logCube",1,-1,2)`. Refresh and select its `args` row. Check the suggestion under **Selected event** before using **Copy command**.

For a viewer FFT stack, choose **Apply 3D FFT** in the 3D viewer. Keep the folder containing the stack active and choose **Sum(E)** in the FFT window. Check `args` for the accepted limits and `axis` for the layer count. In the viewer test, +1 to −1 mV resolved to indices 110 through 90, or 21 layers. Seven rows shared a run ID from the button callback to the output. Your indices depend on the stack's bias coordinates.

## Read a viewer GapMap

Choose **Gap map** in the 3D viewer, then check the mode and window limits. The `call` row captures the arguments of the calculation function. The `axis` row includes the bias dimension, offset, step, units and rounded point indices. For two windows, check both pairs of indices.

At the end of the map calculation, the `summary` row gives counts from the QC wave. The two-window categories are `both`, `left`, `right` and `fallback`. The single-window categories are `G` and `L`. Check `zero`, `noFinite`, `noEstimate` and `pending` for missing or unfinished estimates.

The fit flags can overlap these categories. In GCB(±), the routine attempts both linear fits even when it uses a Gaussian estimate. Check the pixel’s QC code to identify the estimate that contributed to the map. `errorPixels` and `nonzeroQuitPixels` count pixels with a recorded nonzero fit error or termination code. `negativeAmpPixels` counts pixels with a negative Gaussian amplitude. Inspect the [QC codes and fit layers](WORKFLOWS.md#gapmap) before interpreting a peak. A recorded output does not establish convergence or peak quality. Preserve the map, QC and fit waves before changing the settings.

Detailed can produce the same number of events as Standard. In the three-level viewer check, each recorded GCB(±) calculation added nine rows. The gap map and both diagnostic waves matched the Off run byte for byte.

## Inspect, compare and export

The upper list shows up to **1,000 recent events**, newest first. The status line shows how many events are displayed and how many are stored. Select a row to see the full details, data folder, run and build in **Selected event**.

- **Refresh** reloads the list and selects the newest event. Until you refresh, the window keeps the displayed rows so another calculation cannot shift your selection to a different event.
- **Compare previous** finds the nearest earlier row from a different run with the same procedure and stage. It compares the recorded details as text. When a stage has several waves, check that the two paths refer to the inputs or outputs you meant to compare. Matching details alone do not establish that all settings or results matched.
- **Copy event** puts one CSV row with all nine fields on the clipboard. The row has no header.
- **Copy command** is enabled for supported `args` rows with finite numbers or simple quoted identifiers such as `"logCube"`. Free text, missing values and ambiguous details can leave the command blank. The **Sum(E)** callback and `makeshearXimagec` have no command suggestion because they record wave references. Check the data folder, active graph, input waves and global settings before running a suggestion. Copying a command never runs it.
- **Export CSV…** writes a header followed by **all stored events**, oldest first, including entries outside the visible list. Both CSV actions quote fields and double embedded quotes. Fields beginning with `=`, `+`, `-` or `@` after optional whitespace receive a leading apostrophe. Use the event wave for the original text.

## Event fields

The experiment stores a text wave named `root:Packages:rqScope:AnalysisLog:Events`. Each row has nine fields. A saved `Level` variable in the same folder overrides Standard. To count the rows after logging starts, enter `Print DimSize(root:Packages:rqScope:AnalysisLog:Events,0)`. The window uses `Recent`, `Headings` and `Fields` in that folder only for display. Use `Events` for the full record and leave its note and row order intact.

| Field | Meaning |
|---|---|
| `ID` | Sequential row identifier in this log. |
| `Time` | Local date and time recorded by Igor. Use ID to order entries within the same second. |
| `Stage` | The kind of event recorded. See the table below. |
| `Procedure` | Callback, procedure, window macro or function that recorded the event. |
| `Folder` | Igor data folder active at that point. Check the full wave path in Detail when a wave lives elsewhere. |
| `Detail` | Named values, wave descriptions or a message specific to the stage. |
| `Version` | rqScope build that wrote the row. |
| `Command` | Optional command suggestion. Empty when reconstruction is unavailable. |
| `Run` | Groups related events while the enclosing operation is active. A later command can start a separate group. |

### What each stage establishes

| Stage | Evidence |
|---|---|
| `button`, `control` | A callback started. A script can invoke the same callback as a click. |
| `window`, `proc` | A window macro or a procedure without arguments started. |
| `args` | A parameterized procedure or macro received these arguments, or the Sum(E) dialog returned accepted parameters. Values can also come from a script. |
| `prompt` | A selected internal prompt returned. Check its flag before using the values. |
| `call`, `state`, `region` | Selected function arguments, settings or marquee coordinates observed at the recorded point. |
| `input`, `output` | A selected wave was inspected. A numeric wave description can include a data checksum, dimension lengths, offsets, steps and units. |
| `axis` | Axis or index choices for selected calculations. |
| `summary` | A calculation reached a point that reports counts or results. Inspect the actual output for scientific quality. |
| `cancel`, `reject` | A specifically monitored dialog returned without a selection, or a monitored validation branch rejected the input. |

A lone `button` row can mean that a dialog was dismissed, a window opened or a procedure returned early. Check later rows, the result waves and Igor History. Many callbacks have no explicit completion or cancellation event.

## Coverage and limits

Use the [panel guide](PANEL_GUIDE.md) to identify a control and the [function index](FUNCTION_INDEX.md) to look up its callback.

The logger captures selected steps in imports, map processing, Fourier analysis, strain analysis and simulation. A viewer GapMap supplies a QC summary. The separate Map76 calculation records its own input, indices and output without the viewer's QC and fit waves.

Some details need a separate check. The two MATRIX folder loaders use one exit for both cancellation and an invalid path. In the legacy `ReturnFermiEandRes` procedure, the temperature prompt uses `FTemp1` while the signature uses `FTemp`. The log identifies that mismatch and records the prompt value.

Keep scripts, original inputs and settings needed to reproduce the analysis. The log omits some internal functions, dialog outcomes, cursor positions and graph settings. Arbitrary Igor commands can bypass the logger. Wave names can be reused. A changed checksum can flag different data under the same name, but the log cannot restore overwritten samples.

## Before sharing an experiment

The log can include file and folder paths, wave names and entered parameters. Check the PXP, copied text and exported CSV before sending them to someone else. **Off** leaves earlier entries intact. The logger stores events in the experiment and writes a separate file only on explicit export. Saving a PXP retains its event data independently of the length of Igor History.
