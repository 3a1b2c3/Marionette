@echo off
REM Thin wrapper around run_demo.sh -- PY1 = stage 1 (render) venv, PY2 = stage 2 (wan) venv.
REM   run_demo.bat                          the shipped aligned window -> RGB (default)
REM   set MODE=generate && run_demo.bat     generate new motion first, then render it
REM   set N_CHUNKS=6 && run_demo.bat        longer (6 x 81 frames = 16.2 s)

set "PY1=%~dp0.venv-render\Scripts\python.exe"
set "PY2=%~dp0.venv-wan\Scripts\python.exe"
"C:\Program Files\Git\usr\bin\bash.exe" "%~dp0run_demo.sh" %*
