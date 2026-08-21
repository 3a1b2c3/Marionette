@echo off
REM Thin wrapper around fetch_weights.sh (real logic stays in the .sh, this just runs it
REM under Git Bash with PY pointed at our stage-2 venv, which has huggingface_hub installed).
REM Usage: fetch_weights.bat  (downloads ~10.5 GB into weights\)

set "PY=%~dp0.venv-wan\Scripts\python.exe"
"C:\Program Files\Git\usr\bin\bash.exe" "%~dp0fetch_weights.sh" %*
