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

set "COMMON=--set VICTORY_MEMORY_CARD_MB=768 --set VICTORY_MOUSE_CAPTURE=1 --set VICTORY_BIND_AUTO=1 --set VICTORY_MOUSE_LOOK=0.03 --set VICTORY_MFG_UNLOCKER=0 --set VICTORY_DLSS_PRESET=e --set VICTORY_LAZY_COMPARE_MB=64 --set VICTORY_LAZY_NARROW=1 --set VICTORY_AMBIENT_LEAN=7 --set VICTORY_SUBMIT_SPLIT=1 --set VICTORY_OFF_LINE=1 --set VICTORY_CARD_STEPS_JOIN=4096 --set VICTORY_LATE_WAIT_LISTS=512 --set VICTORY_LAZY_LAND=1 --set VICTORY_PORT_CONSTANTS=1 --set VICTORY_FILE_BUFFERED=1 --set VICTORY_WIDE_THREADS=6 --set VICTORY_THIN_THREADS=10 --set VICTORY_JOIN_PARTS=16 --set VICTORY_WATER_LIGHT=0 --set VICTORY_AMBIENT=0.5 --set VICTORY_AMBIENT_AIR=1 --set VICTORY_AMBIENT_SPECULAR=0 --set VICTORY_LEAVE_OUT=02384a60fda6f2d0,731a39171b568298 --set VICTORY_LEVELS_ON_DEMAND=0 --set VICTORY_TEXTURE_STAGE_MS=10 --set VICTORY_WC_NO_BACK_MIN_KB=512 --set VICTORY_CARD_AWAKE=0 --set VICTORY_LOG=error"

:menu
echo.
echo ===========================================================================
echo  GTA VI — v2026.11.28.01 ULTRA FPS (RTX 3060 6GB + Ryzen 7 6800H)
echo  360p + #1184 #1193 #1197 #1095 #448 #347 #1137 #1014 #1066 #801 #814 #501
echo  F1=настр  F2=курсор  F3=FPS  F8=клавиши  F11=экран  CapsLock=Пешком/Лодка
echo ===========================================================================
echo  [1] ОКНО 1270x720 + УЛЬТРА FPS (360p DLSS UltraPerf, без FG) [Enter]
echo  [2] ОКНО 1270x720 + Чётче (540p DLSS Perf, без FG)
echo  [3] МАКС ПЛАВНОСТЬ: 360p UltraPerf + AMD FSR 3 2X (F11 = окно)
echo  [4] ЧЁТКО + ПЛАВНО: 540p Perf + AMD FSR 3 2X (F11 = окно)
echo  [5] Прогреть кэш шейдеров и пайплайнов драйвера
echo  [6] Сбросить настройки F1/F8 (удалить victory-settings.txt)
echo  [7] VI-BR-PORT, Series S 1080p, буферы 768 МиБ
echo  [0] Выход
echo.
set "CHOICE=1"
set /p "CHOICE=Выбор [1]: "

if "%CHOICE%"=="1" goto :run_win_360
if "%CHOICE%"=="2" goto :run_win_540
if "%CHOICE%"=="3" goto :run_fsr_360
if "%CHOICE%"=="4" goto :run_fsr_540
if "%CHOICE%"=="5" goto :warm_all
if "%CHOICE%"=="6" goto :reset_cfg
if "%CHOICE%"=="7" goto :run_br
if "%CHOICE%"=="0" exit /b 0
goto :menu

:run_br
call "%~dp0Play-GTA6-VI-BR-PORT.bat"
set "BR_RESULT=%errorlevel%"
pause
exit /b %BR_RESULT%

:clean_vram
if /i not "%VICTORY_CLOSE_BACKGROUND_APPS%"=="1" exit /b 0
echo.
echo Освобождаю фоновую VRAM...
for %%P in (chrome.exe msedge.exe Discord.exe Blitz.exe GameBar.exe XboxGameBarWidgets.exe "NVIDIA Overlay.exe" "NVIDIA App.exe" RadeonSoftware.exe OneDrive.exe steamwebhelper.exe CrossDeviceResume.exe) do (
    taskkill /f /im %%P >nul 2>&1
)
exit /b 0

:run_win_360
call :clean_vram
"%VICTORY%" play "%EXE%" --series-s --dlss ultraperformance --no-framegen-ready --set VICTORY_DLSS_MODE=ultraperformance --set VICTORY_WINDOW_SIZE=1270x720 --set VICTORY_WINDOW_MAX=1270x720 --set VICTORY_TEXTURE_ROOM_PERCENT=80 %COMMON%
pause
exit /b %errorlevel%

:run_win_540
call :clean_vram
"%VICTORY%" play "%EXE%" --series-s --dlss performance --no-framegen-ready --set VICTORY_DLSS_MODE=performance --set VICTORY_WINDOW_SIZE=1270x720 --set VICTORY_WINDOW_MAX=1270x720 --set VICTORY_TEXTURE_ROOM_PERCENT=80 %COMMON%
pause
exit /b %errorlevel%

:run_fsr_360
call :clean_vram
"%VICTORY%" play "%EXE%" --series-s --dlss ultraperformance --framegen 2 --fg-type fsr --set VICTORY_DLSS_MODE=ultraperformance --set VICTORY_FULLSCREEN=1 --set VICTORY_TEXTURE_ROOM_PERCENT=72 %COMMON%
pause
exit /b %errorlevel%

:run_fsr_540
call :clean_vram
"%VICTORY%" play "%EXE%" --series-s --dlss performance --framegen 2 --fg-type fsr --set VICTORY_DLSS_MODE=performance --set VICTORY_FULLSCREEN=1 --set VICTORY_TEXTURE_ROOM_PERCENT=72 %COMMON%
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