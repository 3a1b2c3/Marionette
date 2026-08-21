@echo off
REM Thin wrapper around control_demos.sh, PY pointed at the render venv (..\.venv-render).
REM Pose-only controllability demos -- no diffusion model needed, ~90s each on one GPU.
REM   control_demos.bat                       all four, into demos\out\
REM   set ONLY=action && control_demos.bat    just one, by name

set "PY=%~dp0..\.venv-render\Scripts\python.exe"
"C:\Program Files\Git\usr\bin\bash.exe" "%~dp0control_demos.sh" %*
