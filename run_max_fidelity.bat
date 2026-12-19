@echo off
REM Vodka-RDNA Maximum Fidelity Launcher
REM =====================================
REM This script sets environment variables for maximum graphical fidelity
REM and launches the game through vodka.

REM Set game directory (CHANGE THIS TO YOUR GAME PATH)
set LARP_GAME_DIR=C:\Games\YourGame

REM Set cache directory
set LARP_CACHE_DIR=%LOCALAPPDATA%\Vodka\cache

REM Set data directory (for settings.ini, saves)
set LARP_DATA_DIR=%LOCALAPPDATA%\Vodka\data

REM ========================================
REM MAXIMUM FIDELITY ENVIRONMENT VARIABLES
REM (These override settings.ini)
REM ========================================

REM Resolution - 4K
set LARP_RESOLUTION=3840x2160

REM Upscaler - DLSS (best quality on NVIDIA)
set LARP_UPSCALER=dlss

REM Upscaler Quality - Quality preset (0.667x render scale)
set LARP_UPSCALER_SCALE=quality

REM Upscaler Sharpening - Light sharpening
set LARP_SHARPENING=0.3

REM DLSS Sharpener - RCAS (anti-ringing + denoise)
set LARP_SHARPENER=rcas

REM Ray Reconstruction - DLSS denoising for ray tracing
set LARP_RR=on

REM Neural Rendering - DLSS 5 neural network (experimental)
set LARP_NEURAL_RENDERING=on
set LARP_NEURAL_RENDERING_SCALE=100%%
set LARP_NEURAL_REUSE=off

REM Frame Generation - 4x (maximum)
set LARP_FRAME_GENERATION=4x

REM Frame Generator - DLSS Frame Gen
set LARP_FRAME_GENERATOR=dlss

REM NVIDIA Reflex - Boost (lowest latency + highest clocks)
set LARP_REFLEX=boost

REM AMD Anti-Lag 2 (for AMD cards)
set LARP_ANTI_LAG=on

REM HDR10 - Enable HDR
set LARP_HDR=on

REM Display Mode - Borderless fullscreen
set LARP_DISPLAY_MODE=borderless

REM Frame Rate Cap - 60 FPS (remove or set higher for uncapped)
set LARP_FRAME_RATE=60

REM Texture Detail - Full quality
set LARP_TEXTURE_DETAIL=full

REM Screen Effects - All on for maximum fidelity
set LARP_DEPTH_OF_FIELD=on
set LARP_VIGNETTE=on
set LARP_AIM_VIGNETTE=on
set LARP_DARK_EDGES=on
set LARP_HEAT_HAZE=on

REM Draw Distance - Maximum
set LARP_DRAW_SCALE=150%%

REM Crowd/Traffic Density - Maximum
set LARP_CROWD_DENSITY=150%%
set LARP_TRAFFIC_DENSITY=150%%

REM ========================================
REM LAUNCH
REM ========================================

echo Launching with maximum fidelity settings...
echo Game Dir: %LARP_GAME_DIR%
echo Cache Dir: %LARP_CACHE_DIR%
echo Data Dir: %LARP_DATA_DIR%
echo.

REM Find the game executable
set GAME_EXE=%LARP_GAME_DIR%\game_scarlett_master.exe
if not exist "%GAME_EXE%" (
    echo ERROR: Game executable not found at %GAME_EXE%
    echo Please edit LARP_GAME_DIR in this script
    pause
    exit /b 1
)

REM Run vodka with the game
vodka run "%GAME_EXE%" --execute

pause