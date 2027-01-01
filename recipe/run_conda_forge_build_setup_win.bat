@echo off
:: A local hook replaces conda-smithy's standard setup call, so run it first.
call run_conda_forge_build_setup
if errorlevel 1 exit /b %ERRORLEVEL%

:: Rattler-build's temporary test-channel indexing fails on Windows with
:: repodata.json permission errors (rattler-build issue #2841). This recipe
:: only has package_contents tests, which still run during packaging, so skip
:: the queued test environments instead.
set "EXTRA_CB_OPTIONS=%EXTRA_CB_OPTIONS% --test skip"
exit /b 0
