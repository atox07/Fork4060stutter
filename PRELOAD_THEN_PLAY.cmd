@echo off
rem (local) Preloads every shader and the loading pipelines with the play settings
rem (victory preload, as the F1 menu's PRELOAD SHADERS does), then starts mode 3:
rem Series S + DLSS Quality + frame generation 2x. What is done is kept if stopped.
set "VICTORY_PRELOAD=1"
call "%~dp0PLAY_FRAMEGEN.cmd" 3
