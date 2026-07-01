@echo off
chcp 65001 >nul
title Windows + Gaming Full Cleanup
color 0A

:: ============================================
:: Перевірка прав адміністратора
:: ============================================
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [ПОМИЛКА] Запустіть скрипт від імені Адміністратора!
    pause
    exit /b 1
)

echo ============================================
echo    ПОЧАТОК ОЧИЩЕННЯ СИСТЕМИ
echo ============================================
echo.

:: ============================================
:: TEMP / PREFETCH / HISTORY
:: ============================================
echo --- Temp / Prefetch / History ---

echo [ОЧИЩЕННЯ] %%userprofile%%\AppData\Local\Temp
cd /d "%userprofile%\AppData\Local\Temp" >nul 2>&1
del /q /f /s "%userprofile%\AppData\Local\Temp\*.*" >nul 2>&1
for /d %%x in ("%userprofile%\AppData\Local\Temp\*") do rd /s /q "%%x" >nul 2>&1

echo [ОЧИЩЕННЯ] %%windir%%\Temp
cd /d "%windir%\Temp" >nul 2>&1
del /q /f /s "%windir%\Temp\*.*" >nul 2>&1
for /d %%x in ("%windir%\Temp\*") do rd /s /q "%%x" >nul 2>&1

echo [ОЧИЩЕННЯ] C:\Windows\Temp
del /s /f /q "C:\Windows\Temp\*.*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1

echo [ОЧИЩЕННЯ] C:\Windows\Prefetch
del /s /f /q "C:\Windows\Prefetch\*.*" >nul 2>&1

echo [ОЧИЩЕННЯ] %%TEMP%%
del /s /f /q "%TEMP%\*.*" >nul 2>&1
for /d %%x in ("%TEMP%\*") do rd /s /q "%%x" >nul 2>&1

echo [ОЧИЩЕННЯ] C:\Windows\spool\printers
del /s /f /q "C:\Windows\spool\printers\*.*" >nul 2>&1

echo.

:: ============================================
:: MICROSOFT STORE
:: ============================================
echo --- Очищення кешу Microsoft Store ---

echo Очищення кешу Microsoft Store...
wsreset.exe

echo.


:: ============================================
:: WINDOWS SYSTEM
:: ============================================
echo --- Windows System ---

echo [СЛУЖБА] Зупинка Windows Update...
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1

echo [ОЧИЩЕННЯ] C:\Windows\SoftwareDistribution\Download
del /f /s /q "C:\Windows\SoftwareDistribution\Download\*.*" >nul 2>&1
for /d %%x in ("C:\Windows\SoftwareDistribution\Download\*") do rd /s /q "%%x" >nul 2>&1

net start bits >nul 2>&1
net start wuauserv >nul 2>&1

echo [ОЧИЩЕННЯ] C:\Windows\Minidump
del /f /s /q "C:\Windows\Minidump\*.*" >nul 2>&1

echo [ОЧИЩЕННЯ] C:\Windows\LiveKernelReports
del /f /s /q "C:\Windows\LiveKernelReports\*.*" >nul 2>&1

echo [ОЧИЩЕННЯ] C:\Windows\CrashDumps
del /f /s /q "C:\Windows\CrashDumps\*.*" >nul 2>&1

echo [ОЧИЩЕННЯ] C:\Windows\Logs
del /f /s /q "C:\Windows\Logs\*.*" >nul 2>&1
for /d %%x in ("C:\Windows\Logs\*") do rd /s /q "%%x" >nul 2>&1

echo.

:: ============================================
:: GPU CACHE (NVIDIA / AMD / DirectX)
:: ============================================
echo --- GPU Cache ---

echo [ОЧИЩЕННЯ] %%PROGRAMDATA%%\NVIDIA
del /f /s /q "%PROGRAMDATA%\NVIDIA\*.*" >nul 2>&1

echo [ОЧИЩЕННЯ] %%PROGRAMDATA%%\AMD
del /f /s /q "%PROGRAMDATA%\AMD\*.*" >nul 2>&1

echo [ОЧИЩЕННЯ] %%LOCALAPPDATA%%\NVIDIA\DXCache
del /f /s /q "%LOCALAPPDATA%\NVIDIA\DXCache\*.*" >nul 2>&1

echo [ОЧИЩЕННЯ] %%LOCALAPPDATA%%\NVIDIA\GLCache
del /f /s /q "%LOCALAPPDATA%\NVIDIA\GLCache\*.*" >nul 2>&1

echo [ОЧИЩЕННЯ] %%LOCALAPPDATA%%\AMD\DxCache
del /f /s /q "%LOCALAPPDATA%\AMD\DxCache\*.*" >nul 2>&1

echo [ОЧИЩЕННЯ] %%LOCALAPPDATA%%\Microsoft\DirectX Shader Cache
del /f /s /q "%LOCALAPPDATA%\Microsoft\DirectX Shader Cache\*.*" >nul 2>&1

echo.

:: ============================================
:: STEAM
:: ============================================
echo --- Steam Shader Cache ---
if exist "C:\Program Files (x86)\Steam\steamapps\shadercache" (
    echo [ОЧИЩЕННЯ] C:\Program Files ^(x86^)\Steam\steamapps\shadercache
    for /d %%x in ("C:\Program Files (x86)\Steam\steamapps\shadercache\*") do rd /s /q "%%x" >nul 2>&1
)
if exist "C:\Program Files\Steam\steamapps\shadercache" (
    echo [ОЧИЩЕННЯ] C:\Program Files\Steam\steamapps\shadercache
    for /d %%x in ("C:\Program Files\Steam\steamapps\shadercache\*") do rd /s /q "%%x" >nul 2>&1
)
if exist "D:\Steam\steamapps\shadercache" (
    echo [ОЧИЩЕННЯ] D:\Steam\steamapps\shadercache
    for /d %%x in ("D:\Steam\steamapps\shadercache\*") do rd /s /q "%%x" >nul 2>&1
)
if exist "E:\Steam\steamapps\shadercache" (
    echo [ОЧИЩЕННЯ] E:\Steam\steamapps\shadercache
    for /d %%x in ("E:\Steam\steamapps\shadercache\*") do rd /s /q "%%x" >nul 2>&1
)

echo.

:: ============================================
:: EPIC GAMES
:: ============================================
echo --- Epic Games ---

echo [ОЧИЩЕННЯ] Epic Games Launcher\Portal\...\webcache
del /f /s /q "C:\Program Files (x86)\Epic Games\Launcher\Portal\Binaries\Win32\webcache\*.*" >nul 2>&1
for /d %%x in ("C:\Program Files (x86)\Epic Games\Launcher\Portal\Binaries\Win32\webcache\*") do rd /s /q "%%x" >nul 2>&1

echo [ОЧИЩЕННЯ] EpicGamesLauncher\Saved\webcache
del /f /s /q "%LOCALAPPDATA%\EpicGamesLauncher\Saved\webcache\*.*" >nul 2>&1
for /d %%x in ("%LOCALAPPDATA%\EpicGamesLauncher\Saved\webcache\*") do rd /s /q "%%x" >nul 2>&1

echo.

:: ============================================
:: ROCKSTAR GAMES
:: ============================================
echo --- Rockstar Games ---

echo [ОЧИЩЕННЯ] Rockstar Games\Launcher\Cache
del /f /s /q "%LOCALAPPDATA%\Rockstar Games\Launcher\Cache\*.*" >nul 2>&1
for /d %%x in ("%LOCALAPPDATA%\Rockstar Games\Launcher\Cache\*") do rd /s /q "%%x" >nul 2>&1

echo [ОЧИЩЕННЯ] Rockstar Games\Launcher\webCache
del /f /s /q "%LOCALAPPDATA%\Rockstar Games\Launcher\webCache\*.*" >nul 2>&1
for /d %%x in ("%LOCALAPPDATA%\Rockstar Games\Launcher\webCache\*") do rd /s /q "%%x" >nul 2>&1

echo.

:: ============================================
:: UBISOFT
:: ============================================
echo --- Ubisoft Game Launcher ---

echo [ОЧИЩЕННЯ] Ubisoft Game Launcher\cache
del /f /s /q "C:\Program Files (x86)\Ubisoft\Ubisoft Game Launcher\cache\*.*" >nul 2>&1
for /d %%x in ("C:\Program Files (x86)\Ubisoft\Ubisoft Game Launcher\cache\*") do rd /s /q "%%x" >nul 2>&1

echo [ОЧИЩЕННЯ] Ubisoft Game Launcher\webcache
del /f /s /q "%LOCALAPPDATA%\Ubisoft Game Launcher\cache\*.*" >nul 2>&1
for /d %%x in ("%LOCALAPPDATA%\Ubisoft Game Launcher\cache\*") do rd /s /q "%%x" >nul 2>&1

echo.

:: ============================================
:: BATTLE.NET
:: ============================================
echo --- Battle.net ---

echo [ОЧИЩЕННЯ] Battle.net\Cache
del /f /s /q "%PROGRAMDATA%\Battle.net\Cache\*.*" >nul 2>&1
for /d %%x in ("%PROGRAMDATA%\Battle.net\Cache\*") do rd /s /q "%%x" >nul 2>&1

echo [ОЧИЩЕННЯ] Battle.net\Data\Cache
del /f /s /q "%PROGRAMDATA%\Battle.net\Data\Cache\*.*" >nul 2>&1
for /d %%x in ("%PROGRAMDATA%\Battle.net\Data\Cache\*") do rd /s /q "%%x" >nul 2>&1

echo [ОЧИЩЕННЯ] Blizzard Entertainment\Battle.net\Cache
del /f /s /q "%PROGRAMDATA%\Blizzard Entertainment\Battle.net\Cache\*.*" >nul 2>&1
for /d %%x in ("%PROGRAMDATA%\Blizzard Entertainment\Battle.net\Cache\*") do rd /s /q "%%x" >nul 2>&1

echo.
pause