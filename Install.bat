@echo off
setlocal EnableDelayedExpansion
chcp 65001 >nul
title VaultBreach Mod - Installer

echo ====================================================================
echo   VaultBreach Mod (GTA VI / VODKA + ViceHook) - Installer
echo ====================================================================
echo.

set "SRC_DIR=%~dp0files"
if not exist "%SRC_DIR%\VaultBreach.asi" (
    echo [FEHLER] "%SRC_DIR%\VaultBreach.asi" wurde nicht gefunden!
    echo Bitte das komplette Paket zuerst entpacken und Install.bat erneut starten.
    echo.
    pause
    exit /b 1
)

set "DEFAULT_VODKA=%LOCALAPPDATA%\VODKA"

:ASK_PATH
echo Bitte gib deinen VODKA-Ordnerpfad ein (z. B. C:\Users\DeinName\AppData\Local\VODKA)
if exist "%DEFAULT_VODKA%" (
    echo [Tipp] Standardpfad erkannt: %DEFAULT_VODKA%
    echo        Druecke einfach ENTER fuer diesen Pfad oder gib einen anderen Pfad ein:
) else (
    echo        Pfad eingeben (du kannst den Ordner auch einfach hier reinziehen):
)
echo.
set "USER_PATH="
set /p "USER_PATH=VODKA-Pfad: "

if "%USER_PATH%"=="" (
    if exist "%DEFAULT_VODKA%" (
        set "USER_PATH=%DEFAULT_VODKA%"
    ) else (
        echo.
        echo [FEHLER] Kein Pfad eingegeben. Bitte erneut versuchen.
        echo.
        goto ASK_PATH
    )
)

rem Anfuehrungszeichen und abschliessenden Backslash entfernen
set "USER_PATH=%USER_PATH:"=%"
if "%USER_PATH:~-1%"=="\" set "USER_PATH=%USER_PATH:~0,-1%"

if not exist "%USER_PATH%" (
    echo.
    echo [FEHLER] Der Ordner "%USER_PATH%" existiert nicht!
    echo Bitte Pfad pruefen und erneut eingeben.
    echo.
    goto ASK_PATH
)

rem Falls der Benutzer direkt ...\VODKA\mods angegeben hat, automatisch erkennen
for %%I in ("%USER_PATH%") do set "LAST_DIR=%%~nxI"
if /i "%LAST_DIR%"=="mods" (
    set "MODS_DIR=%USER_PATH%"
) else (
    set "MODS_DIR=%USER_PATH%\mods"
)

if not exist "%MODS_DIR%" (
    mkdir "%MODS_DIR%" 2>nul
    if errorlevel 1 (
        echo.
        echo [FEHLER] Konnte Zielordner "%MODS_DIR%" nicht erstellen.
        echo.
        pause
        exit /b 1
    )
)

echo.
echo Zielordner: %MODS_DIR%

if not exist "%MODS_DIR%\ViceHook.dll" (
    echo [HINWEIS] ViceHook.dll wurde in "%MODS_DIR%" nicht gefunden.
    echo           VaultBreach benoetigt ViceHook in VODKA, um geladen zu werden.
    set /p "CONT=Trotzdem installieren? (J/N): "
    if /i not "!CONT!"=="J" (
        echo Installation abgebrochen.
        echo.
        goto ASK_PATH
    )
)

echo.
echo Kopiere VaultBreach.asi ...
copy /y "%SRC_DIR%\VaultBreach.asi" "%MODS_DIR%\VaultBreach.asi" >nul
if errorlevel 1 (
    echo [FEHLER] VaultBreach.asi konnte nicht kopiert werden (laeuft GTA VI gerade?).
    echo Bitte Spiel schliessen oder erst nach dem Kopieren mit EINFG neu laden.
    echo.
    pause
    exit /b 1
)

if exist "%MODS_DIR%\VaultBreach.ini" (
    echo.
    echo Eine bestehende VaultBreach.ini wurde gefunden.
    set /p "OVERWRITE_INI=Vorhandene VaultBreach.ini ueberschreiben? (J/N, Standard=N): "
    if /i "!OVERWRITE_INI!"=="J" (
        copy /y "%MODS_DIR%\VaultBreach.ini" "%MODS_DIR%\VaultBreach.ini.bak" >nul
        copy /y "%SRC_DIR%\VaultBreach.ini" "%MODS_DIR%\VaultBreach.ini" >nul
        echo VaultBreach.ini aktualisiert (Backup: VaultBreach.ini.bak).
    ) else (
        echo Vorhandene VaultBreach.ini wurde beibehalten.
    )
) else (
    copy /y "%SRC_DIR%\VaultBreach.ini" "%MODS_DIR%\VaultBreach.ini" >nul
    echo Kopiere VaultBreach.ini ...
)

echo.
echo ====================================================================
echo   Installation erfolgreich abgeschlossen!
echo ====================================================================
echo   Installiert in:
echo     %MODS_DIR%\VaultBreach.asi
echo     %MODS_DIR%\VaultBreach.ini
echo.
echo   Ingame:
echo     - 2 Haftbomben (C4) an eine Bank-Tresortuer kleben und zuenden
echo     - EINFG (Insert) laedt die Mod im Spiel neu und schliesst Tueren
echo     - Alle Optionen sind in VaultBreach.ini anpassbar
echo ====================================================================
echo.
pause
endlocal
