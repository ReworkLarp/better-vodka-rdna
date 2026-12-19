# Vodka-RDNA PortWatch Lab Protocol Alignment

## PortWatch VI Benchmark Protocol (Official)

**Source**: [PortWatch Lab Announcement](https://portwatch-vi.xyz/news/2026-11-29-portwatch-lab)
**Leaderboard**: [PortWatch VI Standings](https://portwatchvi.blog/portwatch-vi)
**Community Data**: [community.json](https://portwatch-vi.xyz/data/community.json)

### Standardized Test Configuration

| Parameter | Value | Notes |
|-----------|-------|-------|
| **Output Resolution** | 3840×2160 (4K) | Final displayed resolution |
| **Internal Resolution** | 2560×1440 (1440p) | Rendered resolution before upscale |
| **Upscaler** | DLSS Quality / FSR Quality / XeSS Ultra Quality | Vendor-specific quality preset |
| **Ray Tracing** | ON | Must declare RT on/off |
| **Frame Generation** | OFF | Baseline measurement only |
| **Evidence Required** | Screenshot or frame-time log | Submitted with report |

### Reference Hardware Target
- **GPU**: NVIDIA RTX 4070 (12 GB) or AMD equivalent
- **CPU**: AMD Ryzen 7 7700X class
- **RAM**: 32 GB DDR5-6000 (typical)
- **OS**: Windows 10/11 latest

### Current Leaderboard (Dec 18, 2026)

| Rank | Build | Score | FPS (Ref PC) | AMD FPS | NVIDIA FPS | Testers |
|------|-------|-------|--------------|---------|------------|---------|
| 1 | **PengVIn** | 97.3% | **33.1** | 32.5 | 32.4 | 52 |
| 2 | **vodka** | 93.1% | 29.2 | 30.3 | 28.7 | 722 |
| 3 | **vodka-rdna** | 92% | 32.0 | 32.1 | 27.0 | 101 |

> **Key Finding**: PengVIn achieves **33.1 FPS on reference hardware** with RT ON, FG OFF, DLSS/FSR Quality.
> **vodka-rdna on AMD matches PengVIn (32.1 vs 32.5 FPS)** but trails on NVIDIA (27.0 vs 32.4 FPS).

---

## Vodka-RDNA Configurations Created

### 1. `settings_portwatch.ini` — **Exact Protocol Match**
```ini
resolution = 3840x2160          # 4K output
upscaler = dlss                 # or fsr/xess
upscaler_mode = quality         # Protocol: Quality preset
ray_reconstruction = on         # RT ON
frame_generation = off          # Protocol: FG OFF (baseline)
reflex = on                     # Low latency
anti_lag = off                  # NVIDIA test
hdr = on                        # HDR10
texture_detail = full           # Maximum quality
draw_scale = 100%               # Standard draw distance
# ALL quality settings = ultra
```

**Use for**: Official PortWatch Lab submission, direct comparison with PengVIn/vodka leaderboard

### 2. `settings.ini` — **Maximum Fidelity (Beyond Protocol)**
```ini
frame_generation = 4x           # Beyond protocol: 4x frame gen
ray_reconstruction = on         # DLSS 3.5 RT denoising
neural_rendering = on           # DLSS 5 experimental
reflex = boost                  # Maximum clocks
draw_scale = 150%               # Extended draw distance
crowd_density = 150%            # Maximum population
traffic_density = 150%          # Maximum traffic
```

**Use for**: Actual gameplay — best visual experience, not for benchmark submission

### 3. `run_portwatch_benchmark.ps1` — **Automated Benchmark Runner**
- Applies exact PortWatch protocol settings
- 30s warmup (shader compilation)
- 120s benchmark run (configurable)
- Generates JSON result for PortWatch Lab submission
- Captures GPU/CPU/RAM specs automatically

### 4. `run_max_fidelity.ps1` / `.bat` — **Maximum Fidelity Launcher**
- All quality features enabled
- Frame generation ON (2x/3x/4x)
- For actual gameplay, not benchmarking

---

## How to Submit to PortWatch Lab

### Prerequisites
1. **Fluxer account** (Discord integration)
2. **Trusted Tester** status (or submit via community form)
3. Hardware meeting reference class (RTX 4070 / Ryzen 7700X or equivalent)

### Submission Steps

```powershell
# 1. Run the benchmark (produces JSON + you capture screenshot)
.\run_portwatch_benchmark.ps1 -GameDir "C:\Games\GTA6"

# 2. Take screenshot showing FPS/frametime (Win+Shift+S)
#    - Press F3 in-game for HUD with frametime graph
#    - Capture after 60+ seconds for stable average

# 3. Submit via Fluxer bot in PortWatch Discord
#    /submit build:vodka-rdna fps:XX.X gpu:"RTX 4080" cpu:"Ryzen 7800X3D" 
#    rt:on fg:off upscaler:dlss quality:quality evidence:<screenshot>

# 4. Your report appears in community.json within 24 hours
#    https://portwatch-vi.xyz/data/community.json
```

### Evidence Requirements
- **Screenshot** showing: Average FPS, 1% low, frametime graph
- **Frame-time log** (CSV/JSON) from PresentMon, CapFrameX, or vodka's built-in logging
- Must show **RT ON, FG OFF, 1440p→4K Quality upscaler**

---

## Expected Results by Hardware

| GPU | Expected FPS (PortWatch Protocol) | Notes |
|-----|-----------------------------------|-------|
| RTX 4090 | 45-55 FPS | VRAM not limiting at 4K Quality |
| RTX 4080 Super | 40-50 FPS | 16 GB VRAM comfortable |
| RTX 4080 | 38-48 FPS | 16 GB VRAM |
| RTX 4070 Ti Super | 35-45 FPS | 16 GB VRAM |
| **RTX 4070 (Reference)** | **30-35 FPS** | **12 GB VRAM - matches leaderboard** |
| RTX 4070 Super | 33-40 FPS | 12 GB VRAM, more cores |
| RTX 3080 12GB | 28-35 FPS | Ampere, no FG, DLSS 2.x |
| RX 7900 XTX | 35-45 FPS | FSR 4 Quality, 24 GB VRAM |
| RX 7900 XT | 32-40 FPS | FSR 4 Quality, 20 GB VRAM |
| **RX 7800 XT (Ref AMD)** | **30-35 FPS** | **16 GB VRAM, FSR 4** |
| Arc B580 | 25-32 FPS | XeSS Ultra Quality |

---

## NVIDIA vs AMD Settings for Protocol

### NVIDIA (RTX 40 Series)
```powershell
.\run_portwatch_benchmark.ps1 -GameDir "C:\Games\GTA6" -Upscaler dlss -UpscalerMode quality -Reflex on -AntiLag off
```

### AMD (RDNA 3/4)
```powershell
.\run_portwatch_benchmark.ps1 -GameDir "C:\Games\GTA6" -Upscaler fsr -UpscalerMode quality -Reflex off -AntiLag on
```

### Intel Arc
```powershell
.\run_portwatch_benchmark.ps1 -GameDir "C:\Games\GTA6" -Upscaler xess -UpscalerMode "ultra quality" -Reflex off -AntiLag off
```

---

## Key Differences: Protocol vs Maximum Fidelity

| Setting | PortWatch Protocol | Maximum Fidelity | Why Different |
|---------|-------------------|------------------|---------------|
| Frame Generation | **OFF** (baseline) | **4x ON** | Protocol measures raw raster+RT; FG adds latency |
| Upscaler | Quality only | Quality/Balanced/Native | Protocol standardizes; gameplay uses best for you |
| Reflex | On | Boost | Protocol: baseline low latency; Gameplay: max clocks |
| Draw Scale | 100% | 150% | Protocol: standard; Gameplay: see further |
| Crowd/Traffic | 100% | 150% | Protocol: standard; Gameplay: denser world |
| Neural Rendering | OFF | ON (exp) | Protocol: stable baseline; Gameplay: cutting edge |
| Ray Reconstruction | ON | ON | Both: RT denoising improves quality |

---

## Files Summary

| File | Purpose |
|------|---------|
| `settings_portwatch.ini` | **Exact PortWatch Lab protocol config** |
| `settings.ini` | Maximum fidelity gameplay config |
| `run_portwatch_benchmark.ps1` | **Automated PortWatch benchmark runner** |
| `run_max_fidelity.ps1` / `.bat` | Maximum fidelity gameplay launcher |
| `GRAPHICS_FIDELITY_GUIDE.md` | Full feature comparison guide |
| `PORTWATCH_PROTOCOL.md` | This document |

---

## Quick Start: PortWatch Benchmark

```powershell
# 1. Clone/build vodka-rdna
git clone https://github.com/.../vodka-rdna
cd vodka-rdna
cargo build --release -p larp

# 2. Copy vodka.exe to PATH or use full path

# 3. Run benchmark (edit GameDir first)
.\run_portwatch_benchmark.ps1 -GameDir "C:\Games\GTA6"

# 4. During run: press F3 for HUD, take screenshot at 60s+
# 5. Submit screenshot + JSON to PortWatch Lab
```

---

## References

- [PortWatch VI Home](https://portwatchvi.blog/)
- [PortWatch Lab Announcement](https://portwatch-vi.xyz/news/2026-11-29-portwatch-lab)
- [New Scoring System](https://portwatch-vi.xyz/news/2026-11-24-new-progress-scale)
- [Leaderboard](https://portwatchvi.blog/portwatch-vi)
- [Community Data (JSON)](https://portwatch-vi.xyz/data/community.json)
- [Third-party Benchmark Explorer](https://gta6pclab.com/gta-6-pc/portwatch-lab-benchmarks)