@echo off
rem Branch lucas-3080: Series S, DLSS Quality, 6 copy threads, pool discard.
rem Drag game_scarlett_master.exe (from your own dump) onto this file, or:
rem   Play-Lucas-3080.cmd "D:\MyDump\game_scarlett_master.exe"
rem DLSS needs NVIDIA Streamline: set VICTORY_STREAMLINE_DIR to its bin\x64 folder (README), else it runs without.
setlocal
if "%~1"=="" (
  echo Drag game_scarlett_master.exe onto this file. 1>&2
  pause
  exit /b 2
)
powershell -NoProfile -ExecutionPolicy Bypass -Command "& '%~dp0scripts\play-foxhound.ps1' -Exe '%~1' -SeriesS -Dlss quality"
pause
