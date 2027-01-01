@echo off
:: A local hook replaces conda-smithy's standard setup call, so run it first.
call run_conda_forge_build_setup
if errorlevel 1 exit /b %ERRORLEVEL%

:: Rattler-build repodata indexing can fail in the runner's default temporary
:: directory and build-output directory, but succeeds on the checkout
:: filesystem. Do not use SETLOCAL: these values must reach the build process.
for %%I in ("%~dp0..") do set "REPO_ROOT=%%~fI"
set "TEMP=%REPO_ROOT%\.rattler-build-tmp"
set "TMP=%TEMP%"
if not exist "%TEMP%\" mkdir "%TEMP%"
if errorlevel 1 exit /b %ERRORLEVEL%
echo Using Cgl build temporary directory: %TEMP%
set "CONDA_BLD_PATH=%REPO_ROOT%\.rattler-build-bld"
if not exist "%CONDA_BLD_PATH%\" mkdir "%CONDA_BLD_PATH%"
if errorlevel 1 exit /b %ERRORLEVEL%
echo Using Cgl build output directory: %CONDA_BLD_PATH%
set "EXTRA_CB_OPTIONS=%EXTRA_CB_OPTIONS% --keep-build"
exit /b 0
