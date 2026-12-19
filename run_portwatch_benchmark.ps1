<#
.SYNOPSIS
    Vodka-RDNA PortWatch Lab Benchmark Runner

.DESCRIPTION
    Runs the exact PortWatch VI benchmark protocol for apples-to-apples comparison:
    - 1440p internal → 4K output (DLSS/FSR Quality, XeSS Ultra Quality)
    - Ray tracing: ON
    - Frame generation: OFF
    - Reference hardware target: RTX 4070 / Ryzen 7 7700X class
    - Evidence required: Screenshot or frame-time log

.NOTES
    PortWatch Lab Protocol (https://portwatch-vi.xyz/news/2026-11-29-portwatch-lab)
    Current leaderboard: PengVIn 97.3% / 33.1 FPS (AMD: 32.5 FPS)
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$GameDir,

    [string]$CacheDir = "$env:LOCALAPPDATA\Vodka\cache",

    [string]$DataDir = "$env:LOCALAPPDATA\Vodka\data",

    [ValidateSet('dlss', 'fsr', 'xess')]
    [string]$Upscaler = 'dlss',  # Protocol: DLSS/FSR Quality, XeSS Ultra Quality

    [ValidateSet('quality', 'ultra quality')]
    [string]$UpscalerMode = 'quality',  # Protocol: Quality for DLSS/FSR, Ultra Quality for XeSS

    [ValidateSet('on', 'off')]
    [string]$RayTracing = 'on',  # Protocol: RT ON

    [ValidateSet('on', 'off')]
    [string]$FrameGeneration = 'off',  # Protocol: Frame Gen OFF (baseline)

    [ValidateSet('on', 'off', 'boost')]
    [string]$Reflex = 'on',

    [ValidateSet('on', 'off')]
    [string]$AntiLag = 'off',

    [ValidateSet('on', 'off')]
    [string]$HDR = 'on',

    [int]$FrameRate = 60,

    [int]$BenchmarkDurationSeconds = 120,  # 2 minute run for stable average

    [string]$OutputJson = "portwatch_result_$(Get-Date -Format 'yyyyMMdd_HHmmss').json"
)

# ========================================
# VALIDATION
# ========================================
Write-Host "=== Vodka-RDNA PortWatch Lab Benchmark ===" -ForegroundColor Cyan
Write-Host "Protocol: https://portwatch-vi.xyz/news/2026-11-29-portwatch-lab" -ForegroundColor Gray
Write-Host ""

$GameExe = Join-Path $GameDir "game_scarlett_master.exe"
if (-not (Test-Path $GameExe)) {
    Write-Error "Game executable not found: $GameExe"
    exit 1
}

$VodkaPath = Get-Command "vodka" -ErrorAction SilentlyContinue
if (-not $VodkaPath) {
    Write-Error "vodka not found in PATH. Build/install vodka-rdna first."
    exit 1
}

# Check GPU
try {
    $Gpu = Get-CimInstance Win32_VideoController | Select-Object -First 1 Name, AdapterRAM
    Write-Host "GPU: $($Gpu.Name)" -ForegroundColor White
    Write-Host "VRAM: $([math]::Round($Gpu.AdapterRAM / 1GB, 1)) GB" -ForegroundColor White
} catch {}

Write-Host ""

# ========================================
# APPLY PORTWATCH PROTOCOL SETTINGS
# ========================================
$env:LARP_GAME_DIR = $GameDir
$env:LARP_CACHE_DIR = $CacheDir
$env:LARP_DATA_DIR = $DataDir

# PortWatch Protocol: 1440p→4K, Quality upscaler, RT ON, Frame Gen OFF
$env:LARP_RESOLUTION = "3840x2160"
$env:LARP_UPSCALER = $Upscaler
$env:LARP_UPSCALER_SCALE = $UpscalerMode
$env:LARP_SHARPENING = "0.3"
$env:LARP_SHARPENER = "rcas"
$env:LARP_RR = $RayTracing  # Ray Reconstruction follows RT
$env:LARP_NEURAL_RENDERING = "off"
$env:LARP_FRAME_GENERATION = $FrameGeneration
$env:LARP_FRAME_GENERATOR = $Upscaler
$env:LARP_REFLEX = $Reflex
$env:LARP_ANTI_LAG = $AntiLag
$env:LARP_HDR = $HDR
$env:LARP_DISPLAY_MODE = "borderless"
$env:LARP_FRAME_RATE = $FrameRate.ToString()
$env:LARP_TEXTURE_DETAIL = "full"
$env:LARP_VIGNETTE = "on"
$env:LARP_AIM_VIGNETTE = "on"
$env:LARP_DARK_EDGES = "on"
$env:LARP_HEAT_HAZE = "on"
$env:LARP_DEPTH_OF_FIELD = "on"
$env:LARP_DRAW_SCALE = "100%"
$env:LARP_CROWD_DENSITY = "100%"
$env:LARP_TRAFFIC_DENSITY = "100%"

# Ray tracing quality maxed
$env:LARP_RAY_RECONSTRUCTION = $RayTracing

# ========================================
# COPY PORTWATCH SETTINGS
# ========================================
$SettingsSource = Join-Path $PSScriptRoot "settings_portwatch.ini"
$SettingsDest = Join-Path $DataDir "settings.ini"
if (Test-Path $SettingsSource) {
    Copy-Item $SettingsSource $SettingsDest -Force
    Write-Host "Applied PortWatch Lab settings.ini" -ForegroundColor Green
}

# Create directories
foreach ($dir in @($CacheDir, $DataDir)) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
}

# ========================================
# DISPLAY CONFIGURATION
# ========================================
Write-Host "=== PORTWATCH LAB BENCHMARK CONFIG ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Resolution:          3840x2160 (4K output)" -ForegroundColor White
Write-Host "Internal Render:     1440p (via $Upscaler Quality)" -ForegroundColor White
Write-Host "Upscaler:            $Upscaler ($UpscalerMode)" -ForegroundColor White
Write-Host "Ray Tracing:         $RayTracing" -ForegroundColor White
Write-Host "Frame Generation:    $FrameGeneration (PROTOCOL: OFF for baseline)" -ForegroundColor White
Write-Host "Reflex:              $Reflex" -ForegroundColor White
Write-Host "Anti-Lag 2:          $AntiLag" -ForegroundColor White
Write-Host "HDR10:               $HDR" -ForegroundColor White
Write-Host "Frame Rate Cap:      $FrameRate FPS" -ForegroundColor White
Write-Host "Texture Detail:      full" -ForegroundColor White
Write-Host "Draw Distance:       100%" -ForegroundColor White
Write-Host "Crowd/Traffic:       100%" -ForegroundColor White
Write-Host ""
Write-Host "Quality Settings (ALL ULTRA):" -ForegroundColor Yellow
Write-Host "  Shadows, GI, Lighting, Reflections, Volumetrics, Water, Tessellation" -ForegroundColor White
Write-Host ""
Write-Host "Benchmark Duration:  $BenchmarkDurationSeconds seconds" -ForegroundColor White
Write-Host "Output JSON:         $OutputJson" -ForegroundColor White
Write-Host ""

# ========================================
# PRE-BENCHMARK WARMUP
# ========================================
Write-Host "=== WARMUP (30 seconds) ===" -ForegroundColor Yellow
Write-Host "Letting shaders compile and caches populate..." -ForegroundColor Gray

$WarmupArgs = @("run", "`"$GameExe`"", "--execute")
$WarmupProcess = Start-Process -FilePath "vodka" -ArgumentList $WarmupArgs -PassThru -WindowStyle Hidden
Start-Sleep -Seconds 30
if (-not $WarmupProcess.HasExited) {
    Stop-Process -Id $WarmupProcess.Id -Force
    Write-Host "Warmup complete, stopping warmup process..." -ForegroundColor Green
}
Start-Sleep -Seconds 2

# ========================================
# BENCHMARK RUN
# ========================================
Write-Host ""
Write-Host "=== BENCHMARK RUN ($BenchmarkDurationSeconds seconds) ===" -ForegroundColor Cyan
Write-Host "DO NOT INTERACT - Let it run for stable frametime data" -ForegroundColor Red
Write-Host "Evidence: Screenshot or frame-time log required for PortWatch Lab submission" -ForegroundColor Yellow
Write-Host ""

$BenchmarkArgs = @("run", "`"$GameExe`"", "--execute")
$StartTime = Get-Date

# Use PresentMon or built-in frametime capture if available
# For now, run the game and user captures evidence manually
$BenchmarkProcess = Start-Process -FilePath "vodka" -ArgumentList $BenchmarkArgs -PassThru -WindowStyle Normal

Write-Host "Benchmark started at $($StartTime.ToString('HH:mm:ss'))" -ForegroundColor Green
Write-Host "Process ID: $($BenchmarkProcess.Id)" -ForegroundColor Gray
Write-Host ""
Write-Host "INSTRUCTIONS FOR PORTWATCH LAB SUBMISSION:" -ForegroundColor Cyan
Write-Host "1. Let the game run for $BenchmarkDurationSeconds seconds" -ForegroundColor White
Write-Host "2. Press F3 to cycle HUD modes (shows frametime graph)" -ForegroundColor White
Write-Host "3. Take a screenshot (Win+Shift+S) showing FPS/frametime" -ForegroundColor White
Write-Host "4. Or enable frame-time logging in vodka settings" -ForegroundColor White
Write-Host "5. Submit to PortWatch Lab via Fluxer/Discord" -ForegroundColor White
Write-Host ""

# Wait for benchmark duration or user interrupt
try {
    $Elapsed = 0
    while ($Elapsed -lt $BenchmarkDurationSeconds -and -not $BenchmarkProcess.HasExited) {
        $Remaining = $BenchmarkDurationSeconds - $Elapsed
        Write-Progress -Activity "PortWatch Benchmark" -Status "Running... $Remaining seconds remaining" -PercentComplete (($Elapsed / $BenchmarkDurationSeconds) * 100)
        Start-Sleep -Seconds 5
        $Elapsed += 5
    }

    if (-not $BenchmarkProcess.HasExited) {
        Write-Host ""
        Write-Host "Benchmark duration reached. Stopping..." -ForegroundColor Yellow
        Stop-Process -Id $BenchmarkProcess.Id -Force
    }
} catch {
    Write-Host ""
    Write-Host "Interrupted. Stopping benchmark..." -ForegroundColor Yellow
    if ($BenchmarkProcess -and -not $BenchmarkProcess.HasExited) {
        Stop-Process -Id $BenchmarkProcess.Id -Force
    }
}

$EndTime = Get-Date
$ActualDuration = ($EndTime - $StartTime).TotalSeconds

# ========================================
# RESULTS SUMMARY
# ========================================
Write-Host ""
Write-Host "=== BENCHMARK COMPLETE ===" -ForegroundColor Cyan
Write-Host "Started:  $($StartTime.ToString('yyyy-MM-dd HH:mm:ss'))" -ForegroundColor White
Write-Host "Ended:    $($EndTime.ToString('yyyy-MM-dd HH:mm:ss'))" -ForegroundColor White
Write-Host "Duration: $([math]::Round($ActualDuration, 1)) seconds" -ForegroundColor White
Write-Host ""

# Generate result JSON for PortWatch Lab submission
$Result = @{
    build = "vodka-rdna"
    gpu = $Gpu.Name
    vram_gb = [math]::Round($Gpu.AdapterRAM / 1GB, 1)
    cpu = (Get-CimInstance Win32_Processor).Name
    ram_gb = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 1)
    resolution_output = "3840x2160"
    resolution_internal = "2560x1440"
    upscaler = $Upscaler
    upscaler_mode = $UpscalerMode
    ray_tracing = $RayTracing
    frame_generation = $FrameGeneration
    reflex = $Reflex
    anti_lag = $AntiLag
    hdr = $HDR
    texture_detail = "full"
    draw_scale = 100
    crowd_density = 100
    traffic_density = 100
    quality_preset = "ultra_all"
    benchmark_duration_seconds = $ActualDuration
    timestamp = $StartTime.ToString("o")
    protocol_version = "PortWatch Lab 2026-11-29"
    notes = "Baseline measurement per PortWatch protocol: 1440p→4K, RT ON, FG OFF, Quality upscaler"
}

$ResultJson = $Result | ConvertTo-Json -Depth 5
$ResultJson | Out-File -FilePath $OutputJson -Encoding utf8

Write-Host "Result JSON saved: $OutputJson" -ForegroundColor Green
Write-Host ""
Write-Host "=== NEXT STEPS FOR PORTWATCH LAB SUBMISSION ===" -ForegroundColor Cyan
Write-Host "1. Attach screenshot/frame-time log showing average FPS" -ForegroundColor White
Write-Host "2. Submit via Fluxer (Discord) or PortWatch Lab web form" -ForegroundColor White
Write-Host "3. Your report will appear in community.json within 24h" -ForegroundColor White
Write-Host "4. Compare: PengVIn 32.5 FPS (AMD) / 33.1 FPS (Ref PC)" -ForegroundColor White
Write-Host ""
Write-Host "Reference: https://portwatch-vi.xyz/news/2026-11-29-portwatch-lab" -ForegroundColor Gray
Write-Host "Leaderboard: https://portwatchvi.blog/portwatch-vi" -ForegroundColor Gray