@echo off
chcp 65001 >nul
setlocal EnableExtensions

set "GAME=%~dp0"
if "%GAME:~-1%"=="\" set "GAME=%GAME:~0,-1%"
set "EXE=%GAME%\game_scarlett_master.exe"
if not defined VICTORY_DIR set "VICTORY_DIR=%~dp0.."
set "VICTORY=%VICTORY_DIR%\target\release\victory.exe"

if not exist "%EXE%" (
    echo ОШИБКА: не найден %EXE%
    pause
    exit /b 1
)
if not exist "%VICTORY%" (
    echo ОШИБКА: не найден %VICTORY%
    pause
    exit /b 1
)

set "VICTORY_CACHE_DIR=%LOCALAPPDATA%\victory\cache-nvidia"
set "VICTORY_STREAMLINE_DIR=%VICTORY_DIR%\nvidia-sdk\Streamline\bin\x64"
set "VICTORY_FIDELITYFX_DIR=%VICTORY_DIR%\amd-sdk\FidelityFX\bin"

:menu
echo.
echo ================================================================
echo  GTA VI — v2026.11.28.01 AVX2+LTO (RTX 3060 6GB + Ryzen 7 6800H)
echo  MemoryStack + 540p + InstantPresent + PR#1014 #1066 #1038 #801 #501 #814 #961
echo  F1=настр  F2=курсор  F3=FPS  F8=клавиши  F11=экран  CapsLock=Пешком/Лодка
echo ================================================================
echo  [1] ОКНО 1270x720 + МАКС FPS (без FG, 540p DLSS Perf E, CPU+GPU бусты) [Enter]
echo  [2] ОКНО 1270x720 + Чётче (без FG, DLSS Balanced E, лица ВКЛ)
echo  [3] Полный экран + AMD FSR 3 2X (DLSS Balanced E)
echo  [4] Прогреть кэш шейдеров и пайплайнов драйвера
echo  [5] Сбросить настройки F1/F8 (удалить victory-settings.txt)
echo  [0] Выход
echo.
set "CHOICE=1"
set /p "CHOICE=Выбор [1]: "

if "%CHOICE%"=="1" goto :run_win_maxfps
if "%CHOICE%"=="2" goto :run_win_sharp
if "%CHOICE%"=="3" goto :run_fs_fsr
if "%CHOICE%"=="4" goto :warm_all
if "%CHOICE%"=="5" goto :reset_cfg
if "%CHOICE%"=="0" exit /b 0
goto :menu

:clean_vram
echo.
echo Освобождаю фоновую VRAM...
for %%P in (chrome.exe msedge.exe Discord.exe Blitz.exe GameBar.exe XboxGameBarWidgets.exe "NVIDIA Overlay.exe" "NVIDIA App.exe" RadeonSoftware.exe OneDrive.exe steamwebhelper.exe CrossDeviceResume.exe) do (
    taskkill /f /im %%P >nul 2>&1
)
exit /b 0

:run_win_maxfps
call :clean_vram
"%VICTORY%" play "%EXE%" --series-s --dlss performance --no-framegen-ready --set VICTORY_DLSS_MODE=performance --set VICTORY_WINDOW_SIZE=1270x720 --set VICTORY_WINDOW_MAX=1270x720 --set VICTORY_MOUSE_CAPTURE=1 --set VICTORY_BIND_AUTO=1 --set VICTORY_MOUSE_LOOK=0.03 --set VICTORY_MFG_UNLOCKER=0 --set VICTORY_DLSS_PRESET=e --set VICTORY_LAZY_COMPARE_MB=64 --set VICTORY_LAZY_NARROW=1 --set VICTORY_AMBIENT_LEAN=7 --set VICTORY_SUBMIT_SPLIT=1 --set VICTORY_OFF_LINE=1 --set VICTORY_PORT_CONSTANTS=1 --set VICTORY_FILE_BUFFERED=1 --set VICTORY_WIDE_THREADS=6 --set VICTORY_JOIN_PARTS=16 --set VICTORY_WATER_LIGHT=0 --set VICTORY_AMBIENT=0.5 --set VICTORY_AMBIENT_AIR=1 --set VICTORY_AMBIENT_SPECULAR=0 --set VICTORY_LEAVE_OUT=02384a60fda6f2d0,731a39171b568298 --set VICTORY_LEVELS_ON_DEMAND=0 --set VICTORY_TEXTURE_STAGE_MS=10 --set VICTORY_WC_NO_BACK_MIN_KB=512 --set VICTORY_TEXTURE_ROOM_PERCENT=80 --set VICTORY_LOG=error
pause
exit /b %errorlevel%

:run_win_sharp
call :clean_vram
"%VICTORY%" play "%EXE%" --series-s --dlss balanced --no-framegen-ready --set VICTORY_DLSS_MODE=balanced --set VICTORY_WINDOW_SIZE=1270x720 --set VICTORY_WINDOW_MAX=1270x720 --set VICTORY_MOUSE_CAPTURE=1 --set VICTORY_BIND_AUTO=1 --set VICTORY_MOUSE_LOOK=0.03 --set VICTORY_MFG_UNLOCKER=0 --set VICTORY_DLSS_PRESET=e --set VICTORY_LAZY_COMPARE_MB=64 --set VICTORY_LAZY_NARROW=1 --set VICTORY_AMBIENT_LEAN=7 --set VICTORY_SUBMIT_SPLIT=1 --set VICTORY_OFF_LINE=1 --set VICTORY_PORT_CONSTANTS=1 --set VICTORY_FILE_BUFFERED=1 --set VICTORY_WIDE_THREADS=6 --set VICTORY_JOIN_PARTS=16 --set VICTORY_WATER_LIGHT=0 --set VICTORY_AMBIENT=0.5 --set VICTORY_AMBIENT_AIR=1 --set VICTORY_AMBIENT_SPECULAR=0 --set VICTORY_LEAVE_OUT=731a39171b568298 --set VICTORY_LEVELS_ON_DEMAND=0 --set VICTORY_TEXTURE_STAGE_MS=12 --set VICTORY_WC_NO_BACK_MIN_KB=512 --set VICTORY_TEXTURE_ROOM_PERCENT=80 --set VICTORY_LOG=error
pause
exit /b %errorlevel%

:run_fs_fsr
call :clean_vram
"%VICTORY%" play "%EXE%" --series-s --dlss balanced --framegen 2 --set VICTORY_DLSS_MODE=balanced --fg-type fsr --set VICTORY_MFG_UNLOCKER=0 --set VICTORY_DLSS_PRESET=e --set VICTORY_LAZY_COMPARE_MB=64 --set VICTORY_LAZY_NARROW=1 --set VICTORY_AMBIENT_LEAN=7 --set VICTORY_SUBMIT_SPLIT=1 --set VICTORY_OFF_LINE=1 --set VICTORY_PORT_CONSTANTS=1 --set VICTORY_FILE_BUFFERED=1 --set VICTORY_WIDE_THREADS=6 --set VICTORY_JOIN_PARTS=16 --set VICTORY_WATER_LIGHT=0 --set VICTORY_AMBIENT=0.5 --set VICTORY_AMBIENT_AIR=1 --set VICTORY_AMBIENT_SPECULAR=0 --set VICTORY_LEVELS_ON_DEMAND=0 --set VICTORY_TEXTURE_STAGE_MS=12 --set VICTORY_WC_NO_BACK_MIN_KB=512 --set VICTORY_TEXTURE_ROOM_PERCENT=72 --set VICTORY_FULLSCREEN=1 --set VICTORY_MOUSE_CAPTURE=1 --set VICTORY_BIND_AUTO=1 --set VICTORY_MOUSE_LOOK=0.03 --set VICTORY_LOG=error
pause
exit /b %errorlevel%

:warm_all
echo Прогрев шейдеров и пайплайнов драйвера в %VICTORY_CACHE_DIR%...
pushd "%VICTORY_DIR%"
"%VICTORY%" shaders --jobs 12 "%GAME%\shaders.rpf" "%GAME%\game_scarlett_master.exe" "%GAME%\XboxBvhBuilder.dll" "%GAME%\amd_fidelityfx_upscaler_xbox.dll"
"%VICTORY%" warm --used
popd
echo Готово!
pause
goto :menu

:reset_cfg
if exist "%LOCALAPPDATA%\victory\victory-settings.txt" del /f /q "%LOCALAPPDATA%\victory\victory-settings.txt"
echo Настройки F1/F8 сброшены к чистым дефолтам.
pause
goto :menu