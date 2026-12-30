@echo off
title SharkFix v2.7 - Optymalizator PC i Gaming
color 0A

:menu
cls
echo ========================================================
echo            SHARKFIX v2.7 - OPTYMALIZATOR PC
echo ========================================================
echo.
echo  [0] TRYB TURBO (Wyczysc Temp + DNS + Najwyzsza Wydajnosc)
echo  --------------------------------------------------------
echo  [1] Wyczysc pliki tymczasowe (Temp)
echo  [2] Odswiez internet (Czyszczenie DNS)
echo  [3] Wlacz ukryty tryb NAJWYZSZA WYDAJNOSC
echo  [4] Cofnij do domyslnego trybu (Zrownowazony)
echo  [5] Otworz ustawienia myszy (do wylaczenia akceleracji)
echo  [6] Uruchom Oczyszczanie dysku Windows
echo  [7] Test pingu i internetu (8.8.8.8)
echo  [8] Pokaz podzespoly (CPU, GPU, RAM, Dysk)
echo  [9] Wyjscie
echo.
set /p wybor="Wybierz opcje (0-9) i nacisnij Enter: "

if "%wybor%"=="0" goto turbo
if "%wybor%"=="1" goto temp
if "%wybor%"=="2" goto dns
if "%wybor%"=="3" goto ultra
if "%wybor%"=="4" goto balans
if "%wybor%"=="5" goto mysz
if "%wybor%"=="6" goto dysk
if "%wybor%"=="7" goto pingtest
if "%wybor%"=="8" goto spec
if "%wybor%"=="9" exit
goto menu

:turbo
cls
echo [SharkFix] Uruchamianie TRYBU TURBO...
echo 1/3 Czyszczenie plikow tymczasowych...
del /s /f /q %temp%\*.* >nul 2>&1
echo 2/3 Odswiezanie polaczenia DNS...
ipconfig /flushdns >nul
echo 3/3 Wlaczanie trybu Najwyzsza Wydajnosc...
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 >nul 2>&1
for /f "tokens=4" %%i in ('powercfg -list ^| findstr /i "e9a42b02-d5df-448d-aa00-03f14749eb61"') do set "guid=%%i"
if defined guid (
    powercfg -setactive %guid% >nul 2>&1
) else (
    powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61 >nul 2>&1
)
echo.
echo GOTOWE! Tryb Turbo zakonczony sukcesem!
pause
goto menu

:temp
cls
echo [SharkFix] Czyszczenie plikow tymczasowych...
del /s /f /q %temp%\*.* >nul 2>&1
echo Gotowe! Smieci systemowe zostaly usuniete.
pause
goto menu

:dns
cls
echo [SharkFix] Odswiezanie polaczenia sieciowego...
ipconfig /flushdns >nul
echo Gotowe! Pamiec DNS zostala wyczyszczona.
pause
goto menu

:ultra
cls
echo [SharkFix] Odblokowywanie i wlaczanie trybu Najwyzsza Wydajnosc...
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 >nul 2>&1
for /f "tokens=4" %%i in ('powercfg -list ^| findstr /i "e9a42b02-d5df-448d-aa00-03f14749eb61"') do set "guid=%%i"
if defined guid (
    powercfg -setactive %guid% >nul 2>&1
) else (
    powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61 >nul 2>&1
)
echo Gotowe! Ukryty tryb Najwyzsza Wydajnosc jest aktywny.
pause
goto menu

:balans
cls
echo [SharkFix] Cofanie do domyslnego planu zasilania (Zrownowazony)...
powercfg -setactive 381b4222-f694-41f0-9685-ff5bb260df2e >nul 2>&1
echo Gotowe! Przywrocono domyslny tryb zrownowazony.
pause
goto menu

:mysz
cls
echo [SharkFix] Otwieranie ustawien myszy...
echo Wskazowka: Wejdz w "Opcje wskaznika" i odznacz "Zwieksz precyzje wskaznika".
start main.cpl
pause
goto menu

:dysk
cls
echo [SharkFix] Uruchamianie narzedzia Oczyszczanie dysku...
start cleanmgr
pause
goto menu

:pingtest
cls
echo [SharkFix] Sprawdzanie stabilnosci polaczenia i pingu...
ping 8.8.8.8
echo.
pause
goto menu

:spec
cls
echo ========================================================
echo               PODZESPOLY TWOJEGO KOMPUTERA
echo ========================================================
echo.
echo [PROCESOR - CPU]:
powershell -Command "Get-CimInstance Win32_Processor | Select-Object -ExpandProperty Name"
echo.
echo [KARTA GRAFICZNA - GPU]:
powershell -Command "Get-CimInstance Win32_VideoController | Select-Object -ExpandProperty Name"
echo.
echo [PAMIEC RAM]:
powershell -Command "'{0} GB' -f [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 0)"
echo.
echo [DYSKI I PAMIEC MASOWA]:
powershell -Command "Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object { '{0} Wolne: {1} GB / Calkowite: {2} GB' -f $_.DeviceID, [math]::Round($_.FreeSpace/1GB, 1), [math]::Round($_.Size/1GB, 1) }"
echo.
echo ========================================================
pause
goto menu
