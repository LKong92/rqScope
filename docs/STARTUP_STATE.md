# rqScope startup state

The initial σ in **Matrix color scale** is 3. This page lists the values rqScope sets when it creates the main panel and explains which settings carry over from an existing experiment.

## Startup entry point

For a source installation, add `#include "Load_rqScope"` to the procedure window, compile and run `rqScope()`. If the panel is already open, the command brings it to the front. When creating the panel, `Kong_Igor_panel()` first calls `KP_EnsureNewColorTables()`, then `KP_EnsureStartupGlobals()`.

`KP_EnsureNewColorTables()` checks for 47 named color-table waves in `root:Packages:NewColortable`. It keeps existing tables and loads missing ones from `KP_NewColorTables.itx`. Keep that file beside [KP_ColorTables.ipf](../src/KP_ColorTables.ipf).

`KP_EnsureStartupGlobals()` calls two routines in [KP_GlobalState.ipf](../src/KP_GlobalState.ipf).

- `KP_EnsurePhysicalConstants()` assigns the listed physical constants each time it runs.
- `KP_EnsureTemplateRootGlobals()` creates missing graph, color, and popup settings while preserving existing values of those settings.

## Physical Constants

These variables are created in `root:` for command-line calculations and modeling routines.

| Variable | Default value | Meaning |
|---|---:|---|
| `q0` | `1.602176634e-19` | Elementary charge in C. |
| `h` | `6.62607015e-34` | Planck constant in J·s. |
| `G0` | `3.87404586493e-5` | Conductance per spin channel, e²/h, in S. |
| `muB` | `9.2740100783e-24` | Bohr magneton in J/T. |
| `kB` | `1.380649e-23` | Boltzmann constant in J/K. |
| `eV` | `1.602176634e-19` | Energy of 1 eV in J. |
| `meV` | `1.602176634e-22` | Energy of 1 meV in J. |
| `m0` | `9.1093837015e-31` | Electron rest mass in kg. |
| `epslon0` | `8.8541878128e-12` | Vacuum permittivity in F/m. Use the original variable name `epslon0` in commands. |

## Template Numeric Globals

`KP_EnsureTemplateRootGlobals()` supplies these defaults for missing numeric globals in `root:`.

| Variable | Default value | Typical use |
|---|---:|---|
| `timesg` | `3` | Initial σ setting on the lower-left **2** tab in a blank template. |
| `topgraphnum` | `0` | Active graph/image index used by display helper controls. |
| `topimagemin` | `3.39009e-35` | Stored lower color-scale bound for top image display. |
| `topimagemax` | `4747.39` | Stored upper color-scale bound for top image display. |
| `topimageminratio` | `2.38308e-44` | Stored lower color-scale ratio for top image display. |
| `topimagemaxratio` | `0.0432301` | Stored upper color-scale ratio for top image display. |
| `colorsetedc` | `5` | Color-table popup/index state for EDC or graph coloring workflows. |
| `colorsetedc2` | `6` | Secondary color-table popup/index state. |
| `colorinverseedc` | `1` | Inverted-color flag for EDC or graph coloring workflows. |
| `topgraphnum1` | `0` | Secondary active graph/image index used by related display helpers. |
| `topimagemin1` | `0.0234619` | Secondary lower image color-scale bound. |
| `topimagemax1` | `0.120291` | Secondary upper image color-scale bound. |
| `topimageminratio1` | `0` | Secondary lower color-scale ratio. |
| `topimagemaxratio1` | `1` | Secondary upper color-scale ratio. |
| `colorindexuser` | `1` | User color-index selector state. |
| `colorsetedc3` | `47` | Custom color-table selector state for 47 color tables. |
| `typeofdata` | `4` | Data-type selector state used by panel and loader branches. |
| `minsetvar` | `0` | Stored minimum value from display/format controls. |
| `maxsetvar` | `0` | Stored maximum value from display/format controls. |
| `zn_cons` | `2` | 3D matrix Z/energy-plane selector used by smart display and graph controls. |
| `V_Flag` | `0` | Branch flag retained for compatibility with older procedures. |

## Template String Globals

`KP_EnsureTemplateRootGlobals()` creates the following string globals when they are missing. The initial values `Graph11` and `Zslice_g2_padFFT_Modula` are placeholders. Creating the strings does not create a graph or load experimental data.

| String | Default value | Typical use |
|---|---|---|
| `topgraphimage` | `Zslice_g2_padFFT_Modula` | Stored image-wave name for active graph display workflows. |
| `topgraphname` | `Graph11` | Stored graph/window name used by graph helper routines. |
| `topgraphcolor` | `root:Packages:NewColortable:dvg_bwr_20_95_c54` | Stored color table path for the active image. |
| `topgraphcolorinv` | `0` | Stored inverse-color flag as a string. |
| `topgraphimage1` | empty string | Secondary stored image-wave name. |
| `topgraphname1` | empty string | Secondary stored graph/window name. |
| `topgraphcolor1` | `Rainbow256` | Secondary stored color-table name. |
| `topgraphcolorinv1` | `0` | Secondary inverse-color flag as a string. |
| `S_info` | `""` | Empty on a fresh start. An existing string is preserved. No file-open hook is installed. |

## Validation Commands

In a blank experiment, compile `Load_rqScope` and run `rqScope()`. Enter these commands at the root data folder.

```igorpro
SetDataFolder root:Packages:NewColortable:
print ItemsInList(WaveList("*",";",""))
SetDataFolder root:
// Expected: 47

print timesg
// Expected: 3

print topgraphnum, colorsetedc3, G0, epslon0
// Expected: 0  47  3.87405e-05  8.85419e-12

print topgraphcolor, S_info
// Expected: root:Packages:NewColortable:dvg_bwr_20_95_c54 followed by an empty string
```

Repeat the checks in a separate blank experiment using `Load_KongPanel` or `KongPanel` and the original `Kong_Igor_panel()` command to check the legacy entry point.
