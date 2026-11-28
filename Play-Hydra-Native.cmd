@echo off
setlocal EnableExtensions DisableDelayedExpansion

if not exist "%~dp0Play-VIctory.cmd" (
  echo Put this launcher beside Play-VIctory.cmd. 1>&2
  pause
  exit /b 2
)
if not defined VICTORY_GAME_DIR if exist "%~dp0game_scarlett_master.exe" set "VICTORY_GAME_DIR=%~dp0."
if not defined VICTORY_GAME_DIR if exist "%CD%\game_scarlett_master.exe" set "VICTORY_GAME_DIR=%CD%"

rem Isolate the native preset from settings saved by other launchers.
set "VICTORY_MENU_FILE=%TEMP%\victory-hydra-native-%RANDOM%-%RANDOM%.txt"
set "VICTORY_MENU_PLAY=%~f0"
set "VICTORY_CONSOLE=series-s"
set "VICTORY_OUTPUT=1920x1080"
set "VICTORY_UPSCALER=6"
set "VICTORY_RENDER_SCALE=1.0"
set "VICTORY_FFX_SCALE="
set "VICTORY_DLSS=0"
set "VICTORY_FRAMEGEN=0"
set "VICTORY_FSR_FRAMEGEN=0"
set "VICTORY_FRAMEGEN_X=0"
set "VICTORY_FRAME_INTERVAL_MS=0"
set "VICTORY_TITLE_FPS=0"

rem Restore the title's normal geometry and lighting quality settings.
set "VICTORY_VRS=0"
set "VICTORY_LOW_SHADOWS=0"
set "VICTORY_LOW_VOLUMETRIC=0"
set "VICTORY_LOD_SCALE=0"
set "VICTORY_SMALL_CULL=0"
set "VICTORY_VEHICLE_LOD_BIAS=0"
if /i "%~1"=="--measure" set "VICTORY_LOG=info"

pushd "%~dp0" || exit /b 2
call "%~dp0Play-VIctory.cmd"
set "hydra_exit_code=%ERRORLEVEL%"
popd
if not "%hydra_exit_code%"=="0" (
  echo Hydra exited with code %hydra_exit_code%.
  pause
)
exit /b %hydra_exit_code%
