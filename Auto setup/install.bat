@echo off
setlocal
chcp 65001 >nul
mode con: cols=94 lines=38
color 0B
title TOOL CAI NHANH PHAN MEM - WINGET INSTALLER

:: Tu dong lay nam hien tai tu he thong Windows
for /f "delims=" %%y in ('powershell -NoProfile -Command "(Get-Date).Year"') do set "CUR_YEAR=%%y"
if not defined CUR_YEAR set "CUR_YEAR=%date:~-4%"

:network_check
cls
echo.
echo +------------------------------------------------------------------------------------------+
echo ^|                          KIEM TRA KET NOI INTERNET ^& MANG                            ^|
echo +------------------------------------------------------------------------------------------+
echo.
powershell -NoProfile -Command "Write-Host '  COPYRIGHT   : (c) %CUR_YEAR% NguyenRadeon. All rights reserved.' -ForegroundColor Red"
echo.
echo   [*] Dang kiem tra ket noi mang, vui long doi...
echo.
ping -n 1 -w 1500 8.8.8.8 >nul 2>&1
if errorlevel 1 (
    set "NET_OK=0"
    set "WAN_IP=Khong lay duoc"
    echo   Trang thai      : [LOI] Khong co ket noi Internet!
) else (
    set "NET_OK=1"
    echo   Trang thai      : [OK] Da ket noi Internet
    for /f "delims=" %%w in ('powershell -NoProfile -Command "try { (Invoke-RestMethod -Uri 'https://api.ipify.org' -TimeoutSec 4).Trim() } catch { 'Khong lay duoc' }"') do set "WAN_IP=%%w"
)

echo   IP WAN          : %WAN_IP%
powershell -NoProfile -Command "$cfg = Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway -ne $null } | Select-Object -First 1; if ($cfg) { Write-Host ('  IPv4            : ' + $cfg.IPv4Address.IPAddress); Write-Host ('  Default Gateway : ' + $cfg.IPv4DefaultGateway.NextHop); Write-Host ('  DNS dang dung   : ' + ($cfg.DNSServer.ServerAddresses -join ', ')) } else { Write-Host '  Khong lay duoc thong tin IPv4/Gateway/DNS.' }"
echo.
echo +------------------------------------------------------------------------------------------+

if "%NET_OK%"=="0" (
    color 0C
    echo.
    echo   [!] Vui long ket noi Internet ^(Wi-Fi hoac LAN^) de su dung tool!
    echo   [*] Sau khi ket noi xong, an phim bat ky de kiem tra lai.
    echo   [*] Hoac dong cua so nay neu muon thoat.
    pause >nul
    color 0B
    goto network_check
)

echo.
echo   Nhan phim bat ky de vao menu cai dat...
pause >nul

:menu
color 0B
cls
echo.
echo +------------------------------------------------------------------------------------------+
echo ^|                     TOOL CAI NHANH PHAN MEM  ^|  WINGET MANAGER                       ^|
echo +------------------------------------------------------------------------------------------+
echo ^|  [1]  WinRAR                    ^|  [11] Microsoft Office                                 ^|
echo ^|  [2]  Google Chrome             ^|  [12] WARP 1.1.1.1                                     ^|
echo ^|  [3]  UniKey                    ^|  [13] GPU-Z                                          ^|
echo ^|  [4]  UltraViewer               ^|  [14] HWMonitor                                      ^|
echo ^|  [5]  Zalo                      ^|  [15] FurMark                                        ^|
echo ^|  [6]  Discord                   ^|  [16] Hard Disk Sentinel                             ^|
echo ^|  [7]  CPU-Z                     ^|  [17] CrystalDiskMark                                ^|
echo ^|  [8]  Steam                     ^|  [18] CrystalDiskInfo                                ^|
echo ^|  [9]  OBS Studio                ^|  [19] Revo Uninstaller                               ^|
echo ^|  [10] Notepad++                 ^|  [20] Display Driver Uninstaller (DDU)               ^|
echo +------------------------------------------------------------------------------------------+
echo ^|  [21] Cai tat ca (1-20)         ^|  [0]  Thoat                                          ^|
echo +------------------------------------------------------------------------------------------+
echo ^|  Huong dan: Nhap nhieu so cach nhau boi dau phay (vd: 1,13,14,17,20)                  ^|
echo +------------------------------------------------------------------------------------------+
echo.
set "choice="
set /p choice=^>^> Nhap lua chon cua ban: 

if "%choice%"=="0" goto end_script
if "%choice%"=="" goto menu
if /i "%choice%"=="activated" goto hidden_activated
if "%choice%"=="21" set "choice=1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20"

cls
echo.
echo +------------------------------------------------------------------------------------------+
echo ^|                                DANG TIEN HANH CAI DAT                                  ^|
echo +------------------------------------------------------------------------------------------+

for %%i in (%choice%) do call :install_item "%%~i"

echo.
echo +------------------------------------------------------------------------------------------+
echo ^|                                       HOAN TAT!                                        ^|
echo +------------------------------------------------------------------------------------------+
echo.
echo   Nhan phim bat ky de quay lai menu...
pause >nul
goto menu

:install_item
set "item=%~1"
set "item=%item: =%"
if "%item%"=="" exit /b 0

set "NAME="
set "PKG="

if "%item%"=="1"  set "NAME=WinRAR"                           & set "PKG=RARLab.WinRAR"
if "%item%"=="2"  set "NAME=Google Chrome"                    & set "PKG=Google.Chrome"
if "%item%"=="3"  set "NAME=UniKey"                           & set "PKG=UniKey.UniKey"
if "%item%"=="4"  set "NAME=UltraViewer"                      & set "PKG=DucFabulous.UltraViewer"
if "%item%"=="5"  set "NAME=Zalo"                             & set "PKG=VNGCorp.Zalo"
if "%item%"=="6"  set "NAME=Discord"                          & set "PKG=Discord.Discord"
if "%item%"=="7"  set "NAME=CPU-Z"                            & set "PKG=CPUID.CPU-Z"
if "%item%"=="8"  set "NAME=Steam"                            & set "PKG=Valve.Steam"
if "%item%"=="9"  set "NAME=OBS Studio"                       & set "PKG=OBSProject.OBSStudio"
if "%item%"=="10" set "NAME=Notepad++"                        & set "PKG=Notepad++.Notepad++"
if "%item%"=="11" set "NAME=Microsoft Office"                 & set "PKG=Microsoft.Office"
if "%item%"=="12" set "NAME=WARP 1.1.1.1"                     & set "PKG=Cloudflare.Warp"
if "%item%"=="13" set "NAME=GPU-Z"                            & set "PKG=TechPowerUp.GPU-Z"
if "%item%"=="14" set "NAME=HWMonitor"                        & set "PKG=CPUID.HWMonitor"
if "%item%"=="15" set "NAME=FurMark"                          & set "PKG=Geeks3D.FurMark"
if "%item%"=="16" set "NAME=Hard Disk Sentinel"               & set "PKG=HDSentinel.HardDiskSentinel"
if "%item%"=="17" set "NAME=CrystalDiskMark"                  & set "PKG=CrystalDewWorld.CrystalDiskMark"
if "%item%"=="18" set "NAME=CrystalDiskInfo"                  & set "PKG=CrystalDewWorld.CrystalDiskInfo"
if "%item%"=="19" set "NAME=Revo Uninstaller"                 & set "PKG=RevoUninstaller.RevoUninstaller"
if "%item%"=="20" set "NAME=Display Driver Uninstaller (DDU)" & set "PKG=Wagnardsoft.DisplayDriverUninstaller"

if not defined PKG (
    echo   [!] Bo qua lua chon khong hop le: %item%
    exit /b 0
)

echo.
echo   [+] Dang cai %NAME% (%PKG%)...
winget install --id=%PKG% -e --accept-package-agreements --accept-source-agreements
if errorlevel 1 (
    echo   [!] Co loi khi cai %NAME%. Thu lai bo qua hash...
    winget install --id=%PKG% -e --accept-package-agreements --accept-source-agreements --ignore-security-hash
)
exit /b 0

:hidden_activated
color 4F
cls
echo.
echo +------------------------------------------------------------------------------------------+
echo ^|  [!] CANH BAO KET NOI / CHAN TEN Mien (WebCmdletException)                              ^|
echo ^|                                                                                          ^|
echo ^|  Neu gap loi "underlying connection was closed" hoac khong tai duoc                    ^|
echo ^|  script, VUI LONG BAT VPN ^(hoac WARP / doi DNS^) truoc khi chay lenh.                  ^|
echo +------------------------------------------------------------------------------------------+
echo.
color 0E
set "confirm="
set /p confirm=  [?] Are you sure? ^(y/n^): 
if /i not "%confirm%"=="y" goto menu
powershell -NoProfile -Command "Start-Process powershell -Verb RunAs -ArgumentList '-NoExit','-Command','irm https://get.activated.win | iex'"
goto menu

:end_script
endlocal
exit /b 0