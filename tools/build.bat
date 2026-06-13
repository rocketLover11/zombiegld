@echo off
setlocal EnableDelayedExpansion

:: ============================================================
::  build.bat - mygame build script (Windows)
::  Usage:
::    build.bat              -> Release build
::    build.bat Debug        -> Debug build
::    build.bat clean        -> Delete build directory
::    build.bat run          -> Build then launch the game
:: ============================================================

set BUILD_TYPE=Release
set BUILD_DIR=build
set GAME_DIR=game
set ENGINE_DIR=engine
set JOBS=%NUMBER_OF_PROCESSORS%

if /I "%~1"=="clean" goto :clean
if /I "%~1"=="debug" set BUILD_TYPE=Debug
if /I "%~1"=="run" goto :run_after_build

:build
echo.
echo [1/3] Configuring CMake (%BUILD_TYPE%)..
echo.

cmake -B %BUILD_DIR% -A Win32 -DCMAKE_BUILD_TYPE=%BUILD_TYPE%
if errorlevel 1 (
    echo.
    echo [ERROR] CMake configuration failed.
    echo Make sure CMake is installed and on your PATH.
    pause
    exit /b 1
)

echo.
echo [2/3] Building game DLLs...
echo.

cmake --build %BUILD_DIR% --config %BUILD_TYPE% -- /m:%JOBS%
if errorlevel 1 (
    echo.
    echo [ERROR] Build failed. Check the output above.
    pause
    exit /b 1
)

echo.
echo [3/3] Build complete!
echo    DLLs are in: %GAME_DIR%\dlls\
echo.
goto :end

:run_after_build
call :build
if errorlevel 1 exit /b 1
goto :launch

:launch
echo Launching game...
if not exist "%ENGINE_DIR%\xash3d.exe" (
    echo.
    echo [ERROR] xash3d.exe not found in %ENGINE_DIR%\
    echo Build the engine first or copy binaries there.
    pause
    exit /b 1
)
start "" "%ENGINE_DIR%\xash3d.exe" -game %GAME_DIR% -dev 2
goto :end

:clean
echo Cleaning build directory...
if exist %BUILD_DIR% (
    rmdir /s /q %BUILD_DIR%
    echo Deleted: %BUILD_DIR%\
) else (
    echo Nothing to clean.
)
goto :end

:end
endlocal