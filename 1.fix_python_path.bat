@echo off
echo Fixing Python PATH...

set PYTHON_DIR=%LOCALAPPDATA%\Programs\Python

for /d %%i in ("%PYTHON_DIR%\Python*") do (
    set PYTHON_PATH=%%i
)

if not defined PYTHON_PATH (
    echo Python installation not found.
    pause
    exit
)

echo Found Python at: %PYTHON_PATH%

setx PATH "%PATH%;%PYTHON_PATH%;%PYTHON_PATH%\Scripts"

echo.
echo Python PATH added successfully.
echo Close and reopen your terminal.
echo Then run:
echo python --version
echo python -m pip install gradio

pause