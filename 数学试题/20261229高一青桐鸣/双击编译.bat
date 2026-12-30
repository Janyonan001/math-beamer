@echo off
setlocal
cd /d "%~dp0"

echo ============================================
echo  Building student and teacher PDF files...
echo ============================================
echo.

where pwsh >nul 2>nul
if not errorlevel 1 (
    pwsh -NoProfile -ExecutionPolicy Bypass -File "%~dp0build_exam.ps1"
    goto after_build
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build_exam.ps1"

:after_build
set "EXITCODE=%ERRORLEVEL%"
echo.
if "%EXITCODE%"=="0" (
    echo Build finished. The two PDF files are in this folder.
) else (
    echo Build failed with exit code %EXITCODE%. Please read the messages above.
)
echo.
echo Press any key to close this window...
pause >nul
exit /b %EXITCODE%
