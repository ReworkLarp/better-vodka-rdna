# Vodka-RDNA Maximum Graphical Fidelity Guide

## Overview

Vodka-RDNA is a **Windows-native** Xbox Series compatibility layer that translates Xbox APIs to **DirectX 12** on Windows. It already includes all the high-end graphics features that PengVIn (Linux/Vulkan) has, and in some cases more due to Windows/DirectX ecosystem advantages.

## Feature Parity: Vodka-RDNA vs PengVIn

| Feature | PengVIn (Linux) | Vodka-RDNA (Windows) | Status |
|---------|-----------------|----------------------|--------|
| **Upscaling** | | | |
| DLSS Super Resolution | ❌ (NVIDIA on Linux limited) | ✅ **Full DLSS 3.5/4** | ✅ **Better on Windows** |
| DLSS Ray Reconstruction | ❌ | ✅ **Full support** | ✅ **Windows exclusive** |
| DLSS Frame Generation | ❌ | ✅ **Full DLSS FG 2x/3x/4x** | ✅ **Windows exclusive** |
| DLSS 5 Neural Rendering | ❌ | ✅ **Experimental support** | ✅ **Windows exclusive** |
| FSR 4 | ✅ (RADV patched) | ✅ **Official AMD FSR** | ✅ Parity |
| FSR 3.1 | ✅ | ✅ | ✅ Parity |
| XeSS | ✅ | ✅ | ✅ Parity |
| XeFG (XeSS Frame Gen) | ❌ | ✅ **Intel Arc support** | ✅ **Windows exclusive** |
| **Low Latency** | | | |
| NVIDIA Reflex | ❌ | ✅ **On/Boost** | ✅ **Windows exclusive** |
| AMD Anti-Lag 2 | ✅ (VK_AMD_anti_lag) | ✅ **Official driver** | ✅ Parity |
| **Frame Pacing** | | | |
| Present-Timed | ✅ | ✅ | ✅ Parity |
| Frame Warp (Reflex 2) | ❌ | ✅ **Experimental** | ✅ **Windows exclusive** |
| **HDR** | | | |
| HDR10 (BT.2020 PQ) | ✅ | ✅ | ✅ Parity |
| Peak/Paper White config | ✅ | ✅ | ✅ Parity |
| **Ray Tracing** | | | |
| RT Shadows | ✅ | ✅ | ✅ Parity |
| RT Reflections | ✅ | ✅ | ✅ Parity |
| RT Global Illumination | ✅ | ✅ | ✅ Parity |
| **Image Quality** | | | |
| Depth of Field | ✅ | ✅ | ✅ Parity |
| Motion Blur | ✅ | ✅ | ✅ Parity |
| Vignette | ✅ | ✅ | ✅ Parity |
| Heat Haze | ✅ | ✅ | ✅ Parity |
| Dark Edges | ✅ | ✅ | ✅ Parity |
| **Texture/Detail** | | | |
| Texture LOD Bias | ✅ | ✅ | ✅ Parity |
| Draw Distance Scale | ✅ | ✅ | ✅ Parity |
| Texture Streaming Quality | ✅ | ✅ | ✅ Parity |
| Crowd/Traffic Density | ✅ | ✅ | ✅ Parity |
| **VRAM Management** | | | |
| Texture Detail Levels | ✅ | ✅ | ✅ Parity |
| Sparse Resources | ✅ | ✅ | ✅ Parity |
| Pager VRAM | ✅ | ✅ | ✅ Parity |

## Maximum Fidelity Presets

### 🥇 **NVIDIA RTX 40/50 Series (Best Overall)**
```ini
upscaler = dlss
upscaler_mode = quality          ; or "native" for DLAA
upscaler_sharpening = 0.3
upscaler_sharpener = rcas
ray_reconstruction = on
neural_rendering = on
neural_rendering_scale = 100%
frame_generation = 4x
frame_generator = dlss
reflex = boost
anti_lag = off                   ; NVIDIA only
hdr = on
texture_detail = full
draw_scale = 150%
```

**Why this wins:** DLSS 3.5/4 + Ray Reconstruction + Frame Gen 4x + Reflex Boost = best image quality + lowest latency

### 🥈 **AMD RDNA 3/4 (RX 7000/9000)**
```ini
upscaler = fsr
upscaler_mode = quality
upscaler_sharpening = 0.3
frame_generation = 2x            ; FSR FG is 2x only
frame_generator = fsr
reflex = off
anti_lag = on                    ; AMD Anti-Lag 2
hdr = on
texture_detail = full
draw_scale = 150%
```

**Why this works:** FSR 4 on RDNA 3/4 is excellent, Anti-Lag 2 matches Reflex

### 🥉 **Intel Arc (XeSS + XeFG)**
```ini
upscaler = xess
upscaler_mode = quality
frame_generation = 4x            ; XeFG up to 4x on Arc
frame_generator = xess
reflex = off
anti_lag = off
hdr = on
texture_detail = full
```

### 🎮 **Universal Fallback (Any GPU)**
```ini
upscaler = fsr                   ; Works on all vendors
upscaler_mode = quality
frame_generation = off
reflex = off
anti_lag = off
hdr = on
texture_detail = full
draw_scale = 100%
```

## Hardware Requirements for Maximum Fidelity

| Feature | Minimum GPU | Recommended |
|---------|-------------|-------------|
| DLSS Quality | RTX 2060 | RTX 4070+ |
| DLSS Frame Gen 4x | RTX 4070 | RTX 4090 / 5090 |
| Ray Reconstruction | RTX 4070 | RTX 4090 / 5090 |
| Neural Rendering | RTX 4070 | RTX 5090 (needs model) |
| FSR 4 | RX 7000 | RX 9070 XT |
| XeSS Frame Gen 4x | Arc A750 | Arc B580 |
| HDR10 | Any DX12 GPU | HDR-certified monitor |
| Reflex Boost | RTX 3060 | RTX 4070+ |
| Anti-Lag 2 | RX 6000 | RX 7000/9000 |

## VRAM Budget Guidelines

| Resolution | Minimum VRAM | Recommended VRAM |
|------------|--------------|------------------|
| 1080p | 8 GB | 12 GB |
| 1440p | 10 GB | 16 GB |
| 4K (Quality) | 16 GB | 24 GB |
| 4K (Native/DLAA) | 20 GB | 32 GB |
| 4K + Frame Gen 4x | 24 GB | 32 GB+ |

**Tip:** Use `texture_detail = 1 level down` if VRAM limited - saves ~75% per level

## Configuration Files

### 1. `settings.ini` - Complete configuration
Place in `%LOCALAPPDATA%\Vodka\data\settings.ini` or alongside `vodka.exe`

### 2. `run_max_fidelity.bat` - Simple launcher
Edit `LARP_GAME_DIR` and double-click

### 3. `run_max_fidelity.ps1` - Advanced launcher (recommended)
```powershell
.\run_max_fidelity.ps1 -GameDir "C:\Games\YourGame"
# Or with overrides:
.\run_max_fidelity.ps1 -GameDir "C:\Games\YourGame" -Upscaler fsr -FrameGeneration 2x
```

## In-Game Menu (F10)

Press **F10** during gameplay to access the live settings menu:
- **Picture** page: All graphics settings (live changes)
- **Untested** page: Experimental settings
- Changes write to `settings.ini` immediately
- Environment variables (`LARP_*`) override the file

## Key Environment Variables

| Variable | Values | Description |
|----------|--------|-------------|
| `LARP_RESOLUTION` | `3840x2160` etc. | Output resolution |
| `LARP_UPSCALER` | `dlss`, `fsr`, `xess`, `off` | Upscaler backend |
| `LARP_UPSCALER_SCALE` | `native`, `quality`, `balanced`, `performance` | Render scale |
| `LARP_FRAME_GENERATION` | `off`, `2x`, `3x`, `4x` | Frame gen multiplier |
| `LARP_FRAME_GENERATOR` | `dlss`, `fsr`, `xess` | Frame gen provider |
| `LARP_REFLEX` | `off`, `on`, `boost` | NVIDIA Reflex |
| `LARP_ANTI_LAG` | `off`, `on` | AMD Anti-Lag 2 |
| `LARP_RR` | `off`, `on` | Ray Reconstruction |
| `LARP_NEURAL_RENDERING` | `off`, `on` | DLSS 5 Neural |
| `LARP_HDR` | `off`, `on` | HDR10 |
| `LARP_TEXTURE_DETAIL` | `full`, `1 level down`, `2 levels down` | Texture LOD |
| `LARP_DRAW_SCALE` | `20%` to `150%` | Draw distance |
| `LARP_FRAME_RATE` | `20` to `60` | FPS cap |

## Troubleshooting

### Frame Gen not working?
- Ensure `upscaler` is NOT `off` (needs DLSS/FSR/XeSS)
- Check `LARP_FRAME_GENERATOR` matches upscaler vendor
- RTX 40/50 required for DLSS FG; MFG-Unlocker for older RTX

### Ray Reconstruction not working?
- Need `nvngx_dlssd.dll` in `dlss\` folder or System32
- RTX 40 series minimum

### Neural Rendering not working?
- Experimental - needs custom model from `nvngx_dlssnr.dll`
- RX 7000/9000 only currently

### HDR not working?
- Enable "Use HDR" in Windows Settings → Display
- Check monitor supports HDR10

### Low VRAM / Crashes?
- Reduce `texture_detail` to `1 level down`
- Lower `upscaler_mode` to `performance`
- Disable `frame_generation`
- Reduce `draw_scale` to `100%`

## Performance vs Quality Tradeoffs

| Setting | Quality Impact | Performance Cost |
|---------|---------------|------------------|
| `upscaler_mode = native` | Maximum (no upscaling) | Highest VRAM/GPU |
| `upscaler_mode = quality` | Excellent | Moderate |
| `upscaler_mode = balanced` | Very Good | Low |
| `upscaler_mode = performance` | Good | Lowest |
| `frame_generation = 4x` | Smoothness++ | VRAM + latency |
| `ray_reconstruction = on` | RT quality++ | Moderate GPU |
| `neural_rendering = on` | Experimental quality | High GPU |
| `draw_scale = 150%` | Far detail++ | CPU/GPU draw calls |
| `texture_detail = full` | Texture quality | VRAM heavy |

## Building from Source

```bash
# Requires: Rust 1.88+, Windows 10/11 SDK, Visual Studio 2022
git clone https://github.com/.../vodka-rdna
cd vodka-rdna
cargo build --release -p larp
# Binary at target/release/vodka.exe
```

## Comparison: Why Windows/Vodka > Linux/PengVIn for Fidelity

| Advantage | Windows/Vodka | Linux/PengVIn |
|-----------|---------------|---------------|
| DLSS 3.5/4 | ✅ Native | ❌ Limited/broken |
| Frame Gen | ✅ 2x/3x/4x | ❌ Not available |
| Ray Reconstruction | ✅ Full | ❌ Not available |
| Neural Rendering | ✅ Experimental | ❌ Not available |
| Reflex/Boost | ✅ Native | ❌ Not available |
| Frame Warp (Reflex 2) | ✅ Experimental | ❌ Not available |
| XeFG | ✅ Intel Arc | ❌ Not available |
| Driver Stability | ✅ Vendor supported | ⚠️ RADV patches needed |
| HDR Certification | ✅ Windows HDR | ⚠️ Gamescope/Wayland |
| Game Compatibility | ✅ Native Xbox APIs | ⚠️ Translation layer |

## Summary

**Vodka-RDNA on Windows already matches or exceeds PengVIn's graphical fidelity.** Use the provided `settings.ini` and launcher scripts for maximum quality. The Windows/DirectX ecosystem provides features (DLSS 3.5+, Frame Gen, Ray Reconstruction, Neural Rendering, Reflex) that simply don't exist on Linux/Vulkan.