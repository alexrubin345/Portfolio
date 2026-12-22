@echo off
setlocal enabledelayedexpansion

set "GIT=C:\Program Files\Git\bin\git.exe"

echo.
echo =====================================
echo   Portfolio Update - Git Push
echo =====================================
echo.

cd /d "%~dp0" || goto failure

if not exist "%GIT%" (
    echo Error: Git was not found at "%GIT%".
    goto failure
)

echo Checking for changes...
"%GIT%" status
if errorlevel 1 goto failure

echo.
echo =====================================
echo.

set /p message="Enter your commit message: "

if not defined message (
    echo Error: You must enter a commit message
    goto failure
)

echo.
echo Staging changes...
"%GIT%" add .
if errorlevel 1 goto failure

echo Committing changes...
"%GIT%" commit -m "!message!"
if errorlevel 1 goto failure

echo Pushing to GitHub...
"%GIT%" push
if errorlevel 1 goto failure

echo.
echo =====================================
echo   SUCCESS! Your portfolio is updated
echo =====================================
echo.
echo Your changes are now live at:
echo https://alexrubin345.github.io/Portfolio/
echo.
echo Press any key to exit...
pause >nul
exit /b 0

:failure
echo.
echo The update did not complete. Review the message above.
echo Press any key to exit...
pause >nul
exit /b 1
