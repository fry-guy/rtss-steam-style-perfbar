# Extended edition (2560x1440, bottom)

A larger bar for a 1440p screen, 35 px high. It adds frame generation detection without Reflex data, CPU and GPU busy time, input latency, coolant temperature, and fan speed in percent.

![Extended](preview-extended.png)

*Preview rendered with sample values and a stand-in font.*

## Files

| File | Use |
|---|---|
| `Perf Bar - Extended - Bottom - 1440p.ovl` | The layout |
| `make-atlas.ps1` | Draws `perfbar_atlas_extended.png` from the Segoe UI font on your PC |

## Install

You need HWiNFO64 with Shared Memory Support on, and the PresentMon data provider in RTSS. Frame generation, busy time and input latency come from PresentMon.

1. Run `make-atlas.ps1` once: `powershell -ExecutionPolicy Bypass -File .\make-atlas.ps1`. It creates `perfbar_atlas_extended.png` next to it.
2. Copy the PNG and the `.ovl` into `C:\Program Files (x86)\RivaTuner Statistics Server\Plugins\Client\Overlays\`.
3. Load the layout in OverlayEditor, as described in the main README.
4. Set the RTSS on-screen display position to the bottom left corner (`PositionX=1`, `PositionY=-1` in the profile). This differs from the other editions, which use 0/0 and absolute positions.
5. Point the sensors below at your own hardware.

Close your game before you restart RTSS. A restart with a game open can crash the game.

## What it shows

| Section | Contents |
|---|---|
| **DLSS** | All frames shown, generated ones included. Hidden when frame generation is off. The label says DLSS for any type of frame generation. |
| **FG** | Frame generation multiplier (estimate) |
| **FPS** | Rendered frames. With frame generation off, the RTSS framerate. |
| **Graph** | Rendered FPS, drops in red, with the highest and lowest value |
| **CPU** | Load / ↑ busiest thread, one bar per thread, temperature, average / ↑ highest clock, busy time |
| **GPU** | Load, temperature / ↑ hot spot, power, VRAM used, busy time |
| **RAM** | Used |
| **FAN** | Fastest radiator or case fan (percent estimated from RPM), then the average of the GPU fans |
| **LIQ** | Coolant temperature and pump speed |
| **LAT** | Input latency |

## Frame generation without Reflex

RTSS counts every frame shown. PresentMon reports `CPUFrametime`, which is close to zero for generated frames. The layout takes the 90th percentile as a typical rendered frame (`CFtop`) and the 25th percentile as a typical generated one (`CFgen`):

    multiplier = framerate x (CFtop - CFgen) / (1000 - framerate x CFgen)

Rendered FPS is the framerate divided by that value before rounding. This keeps it accurate when the game changes the multiplier by itself.

On a 12 second recording with frame generation switching between x4 and x5, a simulation of this formula was within about 3% of the real rendered FPS on average. The number can be wrong for a second or more after frame generation turns on or off, a loading screen, or alt-tabbing. Some games turn frame generation off when they lose focus, which includes taking a screenshot with the Snipping Tool.

## Sensors to change

The layouts were built for a Ryzen 7 9800X3D, an RTX 5080 and an NZXT Kraken cooler.

| Source | Reads | Change it when |
|---|---|---|
| `K0` to `K7` | `Core N Clock (perf #N)` | Always. The perf numbers differ on every CPU. With a core count other than 8, change `ClkA` and `ClkM` too. |
| `CPUt` | `CPU (Tctl/Tdie)` | You have an Intel CPU |
| `U1` to `U16` | Usage per thread | Your CPU does not have 16 threads. Change the matching `Y` and `G` sources and the `Cores` layers too. |
| `GF1` to `GF3` | `GPU Fan1` to `GPU Fan3`, in percent | Your card does not have three fans. Change `GFan` too, because it divides by 3. |
| `FanR`, `FanA`, `FanB` | Radiator and case fans, in RPM | Always |
| `FanTop` | Converts RPM to percent with assumed top speeds of 1800, 2000 and 1800 RPM | Always |
| `LIQt`, `Pump` | Coolant and pump | You have a different cooler, or none |

## HDR games

One layout covers SDR and HDR. RTSS can convert the overlay for HDR games by itself. If the bar looks too dim or oversaturated in HDR, set `HDR=-1` (automatic) under `[RendererDirect3D11]` in the RTSS `Profiles\Global` file. Screenshots of HDR games can make the bar look brighter than it does on the screen.

## Tested

One PC: RTSS 7.3.5, Windows 11, 2560x1440 HDR, Star Wars: Galactic Racer with frame generation on and off. The frame generation formula changed after the last test. RTSS 7.3.7, the version the main README asks for, has not been tested either.

## Credits

Based on the design of the main perf bar by fry-guy. The two PresentMon timing settings (`PM_RefreshPeriod`, `PM_DisplayDelay`) come from [TrueFrame](https://github.com/apbrandom/trueframe-overlay) by apbrandom (MIT), which also detects frame generation from PresentMon data.
