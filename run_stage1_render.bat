@echo off
REM Thin wrapper around run_stage1_render.sh, PY pointed at the render venv (.venv-render).
REM Overrides pass through as env vars, same as the .sh: SEG, SEED_FRAMES, HORIZON, TEMP,
REM TORCH_SEED, OUT_DIR. Example:
REM   set SEG=408 && run_stage1_render.bat

set "PY=%~dp0.venv-render\Scripts\python.exe"
"C:\Program Files\Git\usr\bin\bash.exe" "%~dp0run_stage1_render.sh" %*
