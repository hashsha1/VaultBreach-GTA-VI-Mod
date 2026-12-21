@echo off
setlocal EnableDelayedExpansion
chcp 65001 >nul
title VaultBreach Mod - Deinstaller

echo ====================================================================
echo   VaultBreach Mod - Deinstaller
echo ====================================================================
echo.

set "DEFAULT_VODKA=%LOCALAPPDATA%\VODKA"

:ASK_PATH
echo Bitte gib deinen VODKA-Ordnerpfad ein:
if exist "%DEFAULT_VODKA%" (
    echo [Tipp] ENTER fuer Standardpfad: %DEFAULT_VODKA%
)
echo.
set "USER_PATH="
set /p "USER_PATH=VODKA-Pfad: "

if "%USER_PATH%"=="" (
    if exist "%DEFAULT_VODKA%" (
        set "USER_PATH=%DEFAULT_VODKA%"
    ) else (
        echo [FEHLER] Kein Pfad eingegeben.
        goto ASK_PATH
    )
)

set "USER_PATH=%USER_PATH:"=%"
if "%USER_PATH:~-1%"=="\" set "USER_PATH=%USER_PATH:~0,-1%"

for %%I in ("%USER_PATH%") do set "LAST_DIR=%%~nxI"
if /i "%LAST_DIR%"=="mods" (
    set "MODS_DIR=%USER_PATH%"
) else (
    set "MODS_DIR=%USER_PATH%\mods"
)

if not exist "%MODS_DIR%" (
    echo [FEHLER] Ordner "%MODS_DIR%" nicht gefunden.
    goto ASK_PATH
)

echo.
if exist "%MODS_DIR%\VaultBreach.asi" (
    del /f /q "%MODS_DIR%\VaultBreach.asi"
    echo Entfernt: %MODS_DIR%\VaultBreach.asi
) else (
    echo Nicht vorhanden: %MODS_DIR%\VaultBreach.asi
)

if exist "%MODS_DIR%\VaultBreach.ini" (
    set /p "DEL_INI=VaultBreach.ini ebenfalls loeschen? (J/N, Standard=J): "
    if /i not "!DEL_INI!"=="N" (
        del /f /q "%MODS_DIR%\VaultBreach.ini"
        echo Entfernt: %MODS_DIR%\VaultBreach.ini
    )
)

echo.
echo Deinstallation abgeschlossen.
echo.
pause
endlocal
