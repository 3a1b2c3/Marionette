@echo off
REM Thin wrapper around run_stage2_wan.sh, PY pointed at the wan venv (.venv-wan).
REM Overrides pass through as env vars, same as the .sh: N_CHUNKS, WAN2_2_SEED, CKPT, PROMPT,
REM OUT_DIR, SAVE_DIR. Example:
REM   set N_CHUNKS=6 && run_stage2_wan.bat

set "PY=%~dp0.venv-wan\Scripts\python.exe"
"C:\Program Files\Git\usr\bin\bash.exe" "%~dp0run_stage2_wan.sh" %*
