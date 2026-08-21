@echo off
REM Thin wrapper around fetch_base_model.sh -- puts the stage-2 venv's Scripts\ (which has
REM huggingface-cli) on PATH first, then runs the real script under Git Bash.
REM Usage: fetch_base_model.bat                              (downloads ~23 GB)
REM        fetch_base_model.bat --link C:\path\to\local\copy  (reuse a local copy)

set "PATH=%~dp0.venv-wan\Scripts;%PATH%"
"C:\Program Files\Git\usr\bin\bash.exe" "%~dp0fetch_base_model.sh" %*
