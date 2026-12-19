<#
.SYNOPSIS
    Vodka-RDNA Maximum Fidelity Launcher (PowerShell)

.DESCRIPTION
    Sets environment variables for maximum graphical fidelity and launches
    the game through vodka. This is the PowerShell equivalent of run_max_fidelity.bat
    with better error handling and validation.

.NOTES
    Requires: NVIDIA RTX 40/50 series for DLSS 3.5/4, Frame Gen, Ray Reconstruction, Neural Rendering
              AMD RDNA 3/4 for FSR 4, Anti-Lag 2
              Intel Arc for XeSS, XeFG
    Windows HDR must be ON in OS Settings for HDR10 to work.
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$GameDir = "$env:Downloads\GTA6.Xbox.v1.0.2.1-CYBERLEEK",

    [string]$CacheDir = "$env:LOCALAPPDATA\Vodka\cache",

    [string]$DataDir = "$env:LOCALAPPDATA\Vodka\data",

    [ValidateSet('dlss', 'fsr', 'xess', 'off')]
    [string]$Upscaler = 'dlss',

    [ValidateSet('native', 'ultra quality', 'quality', 'balanced', 'performance', 'ultra performance')]
    [string]$UpscalerMode = 'quality',

    [ValidateSet('off', '2x', '3x', '4x')]
    [string]$FrameGeneration = '4x',

    [ValidateSet('dlss', 'fsr', 'xess')]
    [string]$FrameGenerator = 'dlss',

    [ValidateSet('off', 'on', 'boost')]
    [string]$Reflex = 'boost',

    [ValidateSet('off', 'on')]
    [string]$AntiLag = 'on',

    [ValidateSet('off', 'on')]
    [string]$HDR = 'on',

    [ValidateSet('off', 'on')]
    [string]$RayReconstruction = 'on',

    [ValidateSet('off', 'on')]
    [string]$NeuralRendering = 'on',

    [ValidateSet('50%', '75%', '100%')]
    [string]$NeuralRenderingScale = '100%',

    [ValidateSet('off', '1', '2', '3')]
    [string]$NeuralReuse = 'off',

    [ValidateSet('full', '1 level down', '2 levels down')]
    [string]$TextureDetail = 'full',

    [int]$FrameRate = 60,

    [int]$DrawScalePercent = 150,

    [int]$CrowdDensityPercent = 150,

    [int]$TrafficDensityPercent = 150,

    [ValidateSet('off', 'on')]
    [string]$Vignette = 'on',

    [ValidateSet('off', 'on')]
    [string]$AimVignette = 'on',

    [ValidateSet('off', 'on')]
    [string]$DarkEdges = 'on',

    [ValidateSet('off', 'on')]
    [string]$HeatHaze = 'on',

    [ValidateSet('off', 'on')]
    [string]$DepthOfField = 'on',

    [ValidateSet('rcas', 'cas')]
    [string]$Sharpener = 'rcas',

    [double]$Sharpening = 0.3,

    [ValidateSet('borderless', 'windowed')]
    [string]$DisplayMode = 'borderless',

    [ValidateSet('3840x2160', '2560x1440', '1920x1080', '3840x1600', '3440x1440', '5120x1440')]
    [string]$Resolution = '3840x2160'
)

# ========================================
# VALIDATION
# ========================================
Write-Host "=== Vodka-RDNA Maximum Fidelity Launcher ===" -ForegroundColor Cyan
Write-Host ""

$GameExe = Join-Path $GameDir "game_scarlett_master.exe"
if (-not (Test-Path $GameExe)) {
    Write-Error "Game executable not found: $GameExe"
    Write-Host "Please ensure the game is installed and GameDir is correct." -ForegroundColor Yellow
    exit 1
}

# Check vodka is in PATH
$VodkaPath = Get-Command "vodka" -ErrorAction SilentlyContinue
if (-not $VodkaPath) {
    Write-Error "vodka not found in PATH. Please build/install vodka-rdna first."
    exit 1
}

Write-Host "Found vodka: $($VodkaPath.Source)" -ForegroundColor Green
Write-Host "Game executable: $GameExe" -ForegroundColor Green
Write-Host ""

# ========================================
# SET ENVIRONMENT VARIABLES
# ========================================
$env:LARP_GAME_DIR = $GameDir
$env:LARP_CACHE_DIR = $CacheDir
$env:LARP_DATA_DIR = $DataDir

# Maximum fidelity overrides
$env:LARP_RESOLUTION = $Resolution
$env:LARP_UPSCALER = $Upscaler
$env:LARP_UPSCALER_SCALE = $UpscalerMode
$env:LARP_SHARPENING = $Sharpening.ToString()
$env:LARP_SHARPENER = $Sharpener
$env:LARP_RR = $RayReconstruction
$env:LARP_NEURAL_RENDERING = $NeuralRendering
$env:LARP_NEURAL_RENDERING_SCALE = $NeuralRenderingScale
$env:LARP_NEURAL_REUSE = $NeuralReuse
$env:LARP_FRAME_GENERATION = $FrameGeneration
$env:LARP_FRAME_GENERATOR = $FrameGenerator
$env:LARP_REFLEX = $Reflex
$env:LARP_ANTI_LAG = $AntiLag
$env:LARP_HDR = $HDR
$env:LARP_DISPLAY_MODE = $DisplayMode
$env:LARP_FRAME_RATE = $FrameRate.ToString()
$env:LARP_TEXTURE_DETAIL = $TextureDetail
$env:LARP_VIGNETTE = $Vignette
$env:LARP_AIM_VIGNETTE = $AimVignette
$env:LARP_DARK_EDGES = $DarkEdges
$env:LARP_HEAT_HAZE = $HeatHaze
$env:LARP_DEPTH_OF_FIELD = $DepthOfField
$env:LARP_DRAW_SCALE = "$DrawScalePercent%"
$env:LARP_CROWD_DENSITY = "$CrowdDensityPercent%"
$env:LARP_TRAFFIC_DENSITY = "$TrafficDensityPercent%"

# ========================================
# DISPLAY CONFIGURATION
# ========================================
Write-Host "=== MAXIMUM FIDELITY CONFIGURATION ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Resolution:          $Resolution" -ForegroundColor White
Write-Host "Upscaler:            $Upscaler ($UpscalerMode)" -ForegroundColor White
Write-Host "Sharpener:           $Sharpener @ $Sharpening" -ForegroundColor White
Write-Host "Ray Reconstruction:  $RayReconstruction" -ForegroundColor White
Write-Host "Neural Rendering:    $NeuralRendering ($NeuralRenderingScale, reuse: $NeuralReuse)" -ForegroundColor White
Write-Host "Frame Generation:    $FrameGeneration via $FrameGenerator" -ForegroundColor White
Write-Host "Reflex:              $Reflex" -ForegroundColor White
Write-Host "Anti-Lag 2:          $AntiLag" -ForegroundColor White
Write-Host "HDR10:               $HDR" -ForegroundColor White
Write-Host "Display Mode:        $DisplayMode" -ForegroundColor White
Write-Host "Frame Rate Cap:      $FrameRate FPS" -ForegroundColor White
Write-Host "Texture Detail:      $TextureDetail" -ForegroundColor White
Write-Host "Draw Distance:       $DrawScaleScale%" -ForegroundColor White
Write-Host "Crowd Density:       $CrowdDensityPercent%" -ForegroundColor White
Write-Host "Traffic Density:     $TrafficDensityPercent%" -ForegroundColor White
Write-Host ""
Write-Host "Screen Effects:" -ForegroundColor Yellow
Write-Host "  Depth of Field:    $DepthOfField" -ForegroundColor White
Write-Host "  Vignette:          $Vignette" -ForegroundColor White
Write-Host "  Aim Vignette:      $AimVignette" -ForegroundColor White
Write-Host "  Dark Edges:        $DarkEdges" -ForegroundColor White
Write-Host "  Heat Haze:         $HeatHaze" -ForegroundColor White
Write-Host ""
Write-Host "Directories:" -ForegroundColor Yellow
Write-Host "  Game:    $GameDir" -ForegroundColor White
Write-Host "  Cache:   $CacheDir" -ForegroundColor White
Write-Host "  Data:    $DataDir" -ForegroundColor White
Write-Host ""

# ========================================
# CREATE DIRECTORIES
# ========================================
foreach ($dir in @($CacheDir, $DataDir)) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
        Write-Host "Created directory: $dir" -ForegroundColor Green
    }
}

# ========================================
# COPY SETTINGS.INI TO DATA DIR
# ========================================
$SettingsSource = Join-Path $PSScriptRoot "settings.ini"
$SettingsDest = Join-Path $DataDir "settings.ini"
if (Test-Path $SettingsSource) {
    Copy-Item $SettingsSource $SettingsDest -Force
    Write-Host "Copied settings.ini to $DataDir" -ForegroundColor Green
}

# ========================================
# LAUNCH
# ========================================
Write-Host "=== LAUNCHING ===" -ForegroundColor Cyan
Write-Host ""

$Args = @("run", "`"$GameExe`"", "--execute")

Write-Host "Command: vodka $($Args -join ' ')" -ForegroundColor Gray
Write-Host ""

try {
    & vodka @Args
} catch {
    Write-Error "Launch failed: $_"
    exit 1
}