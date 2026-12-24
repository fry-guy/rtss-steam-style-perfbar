# RTSS Steam-Style Perf Bar (v34)

A clone of **Steam's in-game performance overlay** for **RivaTuner Statistics Server (RTSS)**, built with RTSS's OverlayEditor plugin. One slim, centred strip shows FPS with 1-second min/max, frame-generation status with base FPS, a 90-second FPS graph with a red dip line, CPU load with colour-zoned per-core bars, temperatures, clocks, GPU load/temp/VRAM, RAM and, in the Full edition, fans and UPS.

Repo: https://github.com/fry-guy/rtss-steam-style-perfbar

> Inspired by Steam's performance overlay; not affiliated with or endorsed by Valve.

**Full** (with UPS)

![Full, top](preview-full-top.png)

**Medium** (PSU, no UPS)

![Medium, top](preview-medium-top.png)

**Light** (no FAN or power)

![Light, top](preview-light-top.png)

*Previews: v34, rendered from the `.ovl` files with sample values (approximate, not RTSS screenshots). Bottom versions: `preview-*-bottom.png`.*

## Editions and files

Three detail levels, each as **Top** (flush with the top edge, the default) and **Bottom**, for 1920x1200 and 1920x1080:

| Folder | Files | What it shows |
|---|---|---|
| `Full/` | `Perf Bar - Full - Top - 1200p.ovl`, `... - Full - Bottom - 1200p.ovl`, `... - 1080p.ovl` | Everything: FPS/FG, graph, CPU, GPU, RAM, FAN, `PSU W/%` and `UPS %/min` |
| `Medium/` | `Perf Bar - Medium - Top - 1200p.ovl`, ... | As Full without the UPS section (ends with `PSU W/%`) |
| `Light/` | `Perf Bar - Light - Top - 1200p.ovl`, ... | FPS/FG, graph, CPU, GPU, RAM only (no FAN or power), centred in both FPS-only and FG states |
| each folder | `perfbar_atlas.png` | Image atlas: arrows, the coloured section labels (FPS, FG, CPU, GPU, RAM, FAN, PSU, UPS) in Motiva Sans ExtraBold, the red indicator dot |
| | `preview-*.png` | Previews of each edition, Top and Bottom, 1200p and Deck (v34) |

1080p layouts are the 1200p layouts (20-thread CPU, FAN = CPU / exhaust / intake / GPU) positioned for a 1080-pixel-high screen. The layouts reference the atlas by file name only (`EmbeddedImage=perfbar_atlas.png`), so keep the PNG next to the `.ovl`. **When updating, overwrite any older `perfbar_atlas.png` in the Overlays folder**: an atlas from v20 or earlier has no PSU label or red indicator dot, so those labels silently disappear (the v25 atlas is 304x38 px).

### Extended edition (1440p)

A larger 2560x1440 bar with frame generation detection that does not need Reflex, CPU and GPU busy time, input latency and coolant temperature. It has its own setup steps: see [Extended/README.md](Extended/README.md).

### Steam Deck / 1280x800 set

Each edition also comes as `Perf Bar - <Edition> - Top|Bottom - 1280x800.ovl` for streaming to a Steam Deck (or any 1280x800 screen). It is the 1200p layout scaled to 75 % (12 px font; Full uses 11 px so it fits 1280 px even with frame generation on), with its own scaled atlas (`perfbar_atlas_deck12.png` / `perfbar_atlas_deck11.png`, keep it next to the `.ovl`). Spacing, dots and graph behave exactly like the 1200p set.

**Steam Deck (1280x800)**: ![Full, Deck](preview-full-top-deck.png) ![Medium, Deck](preview-medium-top-deck.png) ![Light, Deck](preview-light-top-deck.png)

## Requirements

| Program | Version | Why |
|---|---|---|
| **RivaTuner Statistics Server** | **7.3.7 or newer** | Draws the overlay. Needs the OverlayEditor and HotkeyHandler plugins. Uses `<IF>` blocks, formula sources (`validate()`, `swmin`/`swmax`, `reflextime()`), alignment tags, embedded images and visibility sources. |
| **HWiNFO64** | Recent, with **Shared Memory Support ON** | Supplies CPU, GPU, RAM, fan and UPS readings. Run it in Sensors-only mode and leave it running. The free version limits shared memory to 12 hours per session. |
| **Motiva Sans** (Regular) | | Font for the values (see "Fonts"). A Windows fallback works. |
| NVIDIA GPU + Reflex game *(optional)* | | Needed only for frame-generation detection. |

### HWiNFO sensors: use the ORIGINAL names

OverlayEditor binds each HWiNFO value by **original** reading name (e.g. `Total CPU Utility`, `P-core 0 Utility`, `CPU Package`, `GPU Core Load`, `GPU Memory Allocated`, `Physical Memory Used`, `GPU Fan1`, `GPU Fan2`, `Charge Level`, `Estimated Runtime`). HWiNFO exports the original label next to any custom label you set, and OverlayEditor matches the original. So renaming a reading in HWiNFO doesn't help: bind to the name HWiNFO shows after resetting labels. If a value shows N/A, open **Layouts > Edit > Data sources** and point it at the matching reading in your own sensor list. Per-core bars use one source per logical thread (`U0`…); add or remove sources and bars to match your CPU.


## Fonts

Motiva Sans is **Valve's Steam UI font. It is not included here; do not redistribute it.** The section **labels are pre-rendered text**: the atlas PNG contains them already rendered in Motiva Sans ExtraBold, so labels look right on any PC. The **values** are drawn live with the layout's master font: `Motiva Sans`, height -16, weight 400 (Regular). You need Motiva Sans installed **for all users**, or a fallback font (below). The Steam client uses Motiva Sans for its own UI but does not install it as a Windows font. If you have the TTF files from a source you're allowed to use, install them for all users and restart RTSS.

**Fallback:** in OverlayEditor open **Layouts > Edit** and set the master font to **Segoe UI**, height -16. Or edit `[Master]` in the `.ovl`: `FontFace=Segoe UI`, `FontWeight=400`.

Turn **On-Screen Display shadow off** in RTSS (Global and per-game profiles): the dark outline makes the values look bold.

## Install

1. Install RTSS 7.3.7+ and HWiNFO64. In HWiNFO, open *Settings* and tick **Shared Memory Support**.
2. Pick Full, Medium or Light, Top or Bottom, and your resolution. Copy that `.ovl` **and** `perfbar_atlas.png` into
   `C:\Program Files (x86)\RivaTuner Statistics Server\Plugins\Client\Overlays\`
3. In RTSS, open **Setup > Plugins**, tick **OverlayEditor.dll** and **HotkeyHandler.dll**, then double-click OverlayEditor.
4. In OverlayEditor choose **File > Load** and pick the `.ovl`. It becomes the active layout immediately, without restarting RTSS or the game.
5. Apply the OSD settings (shadow off, OSD visible) in the **Global** profile **and every per-game profile**. Per-game profiles override Global.
6. Leave RTSS's own OSD position at 0/0. The layout uses absolute pixel positions.
7. Fix any "N/A" sensors (see above).

**Preview without a game:** run `DesktopOverlayHost64.exe` from the RTSS folder (set `WindowW`/`WindowH` in `DesktopOverlayHost.cfg` to your screen size).

## What the bar shows

| Section | Contents |
|---|---|
| **FPS** | FPS, ↓ 1-second minimum, ↑ maximum |
| **FG** | When frame generation is detected: `FG <displayed> \| FPS <base> ↓min ↑max` |
| **Graph** | 90 s history: green per-second average, red 1-second minimum, small max/min labels |
| **CPU** | Average usage / ↑ busiest thread, per-core bars, package temp, average / ↑ highest clock |
| **GPU** | Load, temperature, VRAM used/total |
| **RAM** | Used/total |
| **FAN** *(Full)* | CPU, exhaust ↑ / intake ↓, GPU (the higher of the two GPU fans) |
| **PSU** *(Full, Medium)* / **UPS** *(Full)* | `PSU <W>/<%>`: the PC's own estimated wall power and PSU load (DC output ÷ rated watts); `UPS <%>/<min>`: UPS battery charge and runtime |

Values are white and only the labels are coloured. Numbers sit in fixed-width slots so the bar doesn't jitter.

### Frame-generation detection (`reflextime`)

OverlayEditor's formula function `reflextime(1)` returns NVIDIA Reflex's **GPU frame time** of the game's real, rendered frames. RTSS's framerate counts every frame shown, generated ones included. When `displayed FPS × Reflex frame time > 1.6`, frame generation is on. The multiplier (2×/3×/4×) is taken from that ratio, and base FPS = displayed FPS ÷ multiplier. Without Reflex data (non-NVIDIA GPUs, games without Reflex) the normal FPS block is shown.

### Dynamic strip and layout

The dark translucent strip covers only the bar content plus about 7 px each side. When the wider FG block appears, the layout switches to a second set of layers: the bar re-centres, the strip widens, and the graph keeps clear gaps to its neighbours.

### Graph: green average + red minimum

Like Steam's, the graph has two lines on one scale: **green** is the per-second average FPS, and **red** (drawn underneath) is the 1-second minimum. Red only shows where the minimum falls below 75 % of the average, so smooth play stays green and dips show red. With FG on, both lines use base FPS. RTSS can't share autoscaling between two graphs, so the layout normalises both against a 90-second sliding min/max on a fixed 0–1 scale (since v26 without padding, minimum span 5 FPS or 10 % of the maximum).

### PSU section: the PC's own power (Full)

Most PSUs have no telemetry and a UPS reports only its total load, so the Full layouts estimate the PC's own draw:

- **DC power** = CPU package power + GPU board power (both from HWiNFO) + **REST**, a constant for board, RAM, SSDs, fans and USB.
- **Wall power** = DC ÷ PSU efficiency, using `eff = A − B / DC − D × DC` fitted to the PSU's published 115 V efficiency measurements.
- **PSU load %** = DC ÷ the PSU's rated watts.

| Layout | PSU | REST | Efficiency fit |
|---|---|---|---|
| Full / Medium (both resolutions) | 850 W SFX, 80 Plus / Cybenetics Platinum | 29 W | A 0.955, B 4.2, D 0.0000661 (75 % at 20 W, 90 % at 80 W, 93 % around 300 W, 89 % at 850 W) |

The constants were calibrated against the UPS's own power reading with idle, CPU-only, GPU-only and combined load steps. On the 1200p system the model stayed within about 3 % of the measured wall power. To adapt it to your PC, edit REST, the rating and the efficiency coefficients in the `PCdc`, `PSUEff` and `PSULoad` data sources.

### Uniform label spacing (v25)

Every section label has the same gap before its first number. The gap is a transparent atlas spacer (`<I=w,19,0,19,w,19>`) instead of a space: 2 px where the number slot usually has an empty leading digit (CPU, GPU); FPS/FG numbers are left-aligned after 13 px, 13 px where it's usually full (RAM, FAN, PSU, UPS).

### Red indicator dots (v23, updated v25)

Small red dots appear above the unit of a value (%, °C, GB) to flag a limit, so they never overlap a neighbouring number. They are separate overlay layers, so the numbers keep their colour and the bar keeps its width. Each dot needs its condition for about 1 s to appear and clears about 2 s after it ends.

| Dot on | Meaning | Source |
|---|---|---|
| CPU temp | CPU is throttling | HWiNFO CPU *Package/Ring Thermal Throttling*, *IA: PROCHOT*, or a power-limit flag (*Package/Ring Power Limit Exceeded*, *IA: Package-Level RAPL/PBM PL1* / *PL2,PL3*) while package power is ≥ 95 % of PL1 (so a static PL cap, e.g. from ThrottleStop, counts when it's actually hit) |
| GPU temp | GPU is throttling | HWiNFO GPU *Performance Limit – Thermal*; or *Performance Limit – Power* held for at least 2 s while *Total GPU Power [% of TDP]* is 95 % or more; or GPU temperature 83 °C or more. Utilisation, voltage and idle limit reasons are ignored |
| VRAM | VRAM nearly full | VRAM used ≥ 95 % of total |
| GPU % | GPU-limited | GPU load ≥ 95 % (2-second average) |
| CPU % | CPU-limited | GPU load < 85 % and busiest thread ≥ 90 % |

At most one limiter dot (GPU % or CPU %) shows at a time. Both are hidden when no 3D app is running or when FPS sits steadily (±3 %) on a common cap (30, 40, 45, 48, 50, 60, 72, 75, 90, 100, 120, 144, 165, 170, 175, 180, 200, 240). The dot is the 6×19 cell at x = 298 in `perfbar_atlas.png`; thresholds are in the `GpuLimRaw`, `CpuLimRaw`, `VramHiRaw`, `CpuThrRaw` and `FpsCapped` data sources. HWiNFO instance numbers for the CPU and GPU sensors may differ on your PC.

### Red ↓ rule

The ↓ minimum turns **red** when it is below **half the average** (Steam's rule). With FG on, it uses base FPS.

### CPU colour zones

Each per-core bar is stacked: **green** up to 60 %, **yellow** 60–85 %, **red** above 85 % (thresholds in the `G*`/`Y*` data sources). HWiNFO "Utility" readings can exceed 100 % when boosting, so the scale goes to 130 %.

## Hotkeys

Set in RTSS's HotkeyHandler plugin, chosen so typing capital letters can't hide the OSD:

| Action | Keys |
|---|---|
| Toggle OSD | **Ctrl+Alt+Shift+O** |
| Show OSD | **Ctrl+Alt+Shift+P** |
| Hide OSD | **Ctrl+Alt+Shift+L** |

MSI Afterburner, if installed, has its own OSD hotkeys that can also hide the OSD.

## Known limits

- Positions are absolute pixels for 1920-wide screens (1200 or 1080 tall).
- RTSS draws the OSD with a single font, so the bold labels are images.
- Fields containing ↑/↓ arrows pad with invisible digits and may shift by 1–2 px as digits change.
- Centring of the 1200p Full bar was measured on screen. The 1080p and Lite bars, and the v19 FG gaps, were calculated from those measurements, so expect a few px of difference.
- FG detection needs NVIDIA Reflex data; other frame-generation tech without Reflex isn't detected.
- Anti-cheat in some online games blocks RTSS overlays.

## Changelog

- **v34**: Even spacing inside blocks: CPU temp to clocks, GPU load to temp, GPU temp to VRAM now use the same fixed gap as the rest of the bar, and value slots are sized for worst-case widths (3-digit temps, 2-digit VRAM/RAM), so values never run into each other. Bars re-centred.
- **v33**: Every layout re-centred on its screen (content measured at typical values, FG off and on): the v31 FPS-gap change had pushed the bars 5-27 px left of centre. Background strips now hug the content with equal padding on both sides. Degree sign written as Windows-1252 0xB0 again (layouts had shown ?C).
- **v32**: Steam Deck / 1280x800 set for all three editions, Top and Bottom (75 % scale, Full at 11 px), with previews.
- **v31**: FPS, FG and base-FPS numbers are left-aligned after the same 13 px gap as RAM/FAN/PSU/UPS, so the label gap no longer shrinks at 3-digit frame rates (bar 11 px wider, 22 px with FG); ↑/↓ arrows raised 1 px to sit level with the digits.
- **v30** (packaging): the 1080p layouts are now the generic 1200p layouts re-positioned for 1080p (no custom fan sensors or separate 500 W PSU model; edit the PSU constants for your own PC as described above).
- **v30**: Red 1-second minimum line back under the green average (same line series as v26); transparent background and #2BD04A green kept.
- **v29**: Graph back to the proven v26 line graph (RTSS default direction, newest at the right) with only two changes: no black box behind it and Steam's brighter green (#2BD04A). The red dip series and the mirrored/filled/bar experiments of v27-v28 are removed (v28 rendered a solid red block in game).
- **v28**: No box at all behind the FPS graph; dips are small red bar notches at the bottom of the graph (no fill, no overlap with the green line, so the line keeps Steam's saturated #2BD04A).
- **v27**: FPS graph styled like Steam's: newest sample at the right edge, no black box behind the graph, thin brighter green line (#2BD04A, also the max/min labels), and red filled columns under the line only where FPS dips (1-s minimum below 75 % of the average).
- **v26**: FPS graph framed like Steam's: the dynamic range now runs exactly from the 90-s minimum to the 90-s maximum (no 10 % padding below the minimum), with a minimum span of 5 FPS or 10 % of the maximum so a steady frame rate doesn't jitter.
- **v25**: Editions renamed by detail level: **Full** (with UPS), **Medium** (UPS removed, ends with `PSU W/%`), **Light** (formerly Lite). Uniform label-to-number gaps everywhere; bars re-centred and no longer than before. Stricter GPU throttle dot (Thermal flag, Power flag held 2 s at ≥95 % TDP, or ≥83 °C). Dots sit above their unit so they can't overlap neighbouring values. README: note to replace an older `perfbar_atlas.png` (missing PSU label otherwise).
- **v23**: Small red indicator dots: CPU/GPU throttling (on the temps), VRAM ≥ 95 % (on VRAM), and GPU- or CPU-limited (on GPU % / CPU %, one at a time, hidden when FPS is capped or no 3D app runs). No colour changes, same bar width.
- **v22**: PSU watts/load always come from the calibrated CPU + GPU + REST model on both layouts (the UPS reading minus the monitor is only a fallback when sensors are missing); monitor re-measured at 15.6 W ± 2.2 W over 10 on/off cycles.
- **v21**: Power section relabelled `PSU <W>/<%>  UPS <%>/<min>`; single spaces between fields so the bar is no longer than v20.
- **v20**: The UPS section's W/% now show the PC's own estimated wall power and PSU load % (calibrated against the UPS meter); battery/runtime unchanged; same width as v19.
- **v19**: FG state: clear gaps on both sides of the graph and its labels, FG strip re-centred; fixed the red min line sitting 13 px behind the green graph.
- **v18**: FAN shows one GPU value (the higher of the two GPU fans).
- **v17**: Dynamic strip and re-centring when FG appears; Steam-style graph (green average + red 1-s minimum); FG avg/min in base FPS.
- **v16**: FG detection fixed (`reflextime(1)`); strip sized to the content.
- **v15**: Values back to Motiva Sans Regular; bolder graph labels; bar moved to the top (Bottom kept).
- **v14**: ExtraBold label atlas; OSD shadow off; UPS spacing.
- **v13**: Green/yellow/red CPU core-bar zones.
- **v10–v12**: Fixed-width numeric slots; tighter spacing; values always white; safer OSD hotkeys.
- **v9**: Label images, full-width background, robust FG/FPS visibility.
- **v1–v8**: Initial Steam-style bar and layout iterations.

## License

MIT © fry-guy. See [LICENSE](LICENSE). Motiva Sans is © Valve Corporation and is not covered by this license or included here.
