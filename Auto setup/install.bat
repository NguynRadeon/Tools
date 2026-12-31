@echo off
setlocal
chcp 65001 >nul
mode con: cols=94 lines=40
color 0B
title AUTO SETUP - WINGET APP MANAGER

:: Tu dong lay nam hien tai tu he thong Windows
for /f "delims=" %%y in ('powershell -NoProfile -Command "(Get-Date).Year"') do set "CUR_YEAR=%%y"
if not defined CUR_YEAR set "CUR_YEAR=%date:~-4%"

:network_check
cls
echo.
echo +------------------------------------------------------------------------------------------+
echo ^|                               KIEM TRA KET NOI - INTERNET                                ^|
echo +------------------------------------------------------------------------------------------+
echo.
powershell -NoProfile -Command "Write-Host '  COPYRIGHT       : (c) %CUR_YEAR% NguyenRadeon. All rights reserved.' -ForegroundColor Red"
echo.
echo   [>] Dang kiem tra ket noi Internet...
echo.
set "NET_OK=0"
set "WAN_IP=Khong lay duoc"
ping -n 1 -w 1500 8.8.8.8 >nul 2>&1
if not errorlevel 1 set "NET_OK=1"
for /f "delims=" %%w in ('powershell -NoProfile -Command "try { (Invoke-RestMethod -Uri 'https://api.ipify.org' -TimeoutSec 4).Trim() } catch { 'Khong lay duoc' }"') do set "WAN_IP=%%w"
if not "%WAN_IP%"=="Khong lay duoc" set "NET_OK=1"
if "%NET_OK%"=="0" (
    echo   TRANG THAI MANG : [LOI] Khong phat hien ket noi Internet
) else (
    echo   TRANG THAI MANG : [OK] Da ket noi Internet
)

echo   IP CONG KHAI     : %WAN_IP%
powershell -NoProfile -Command "$cfg = Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway -ne $null } | Select-Object -First 1; if ($cfg) { Write-Host ('  IPv4            : ' + $cfg.IPv4Address.IPAddress); Write-Host ('  Default Gateway : ' + $cfg.IPv4DefaultGateway.NextHop); Write-Host ('  DNS dang dung   : ' + ($cfg.DNSServer.ServerAddresses -join ', ')) } else { Write-Host '  Khong lay duoc thong tin IPv4/Gateway/DNS.' }"
echo.
echo +------------------------------------------------------------------------------------------+

if "%NET_OK%"=="0" (
    color 0C
    echo.
    echo   [!] Hay ket noi Wi-Fi hoac LAN, sau do nhan phim bat ky de thu lai.
    echo   [*] Dong cua so nay neu ban muon thoat.
    pause
    color 0B
    goto network_check
)

echo.
echo   [>] Nhan phim bat ky de mo menu cai dat...
pause

:menu
color 0B
cls
echo.
echo +------------------------------------------------------------------------------------------+
echo ^|                              TOOL CAI DAT PHAN MEM - WINGET                              ^|
echo +------------------------------------------------------------------------------------------+
echo ^|                            20 UNG DUNG - CHON MOT HOAC NHIEU                             ^|
echo +------------------------------------------------------------------------------------------+
echo ^|  PHAN MEM 01-10                            ^|  PHAN MEM 11-20                             ^|
echo ^|  [01] WinRAR                               ^|  [11] Microsoft Office                      ^|
echo ^|  [02] Google Chrome                        ^|  [12] WARP 1.1.1.1                          ^|
echo ^|  [03] UniKey                               ^|  [13] GPU-Z                                 ^|
echo ^|  [04] UltraViewer                          ^|  [14] HWMonitor                             ^|
echo ^|  [05] Zalo                                 ^|  [15] FurMark 2                             ^|
echo ^|  [06] Discord                              ^|  [16] Hard Disk Sentinel Pro                ^|
echo ^|  [07] CPU-Z                                ^|  [17] CrystalDiskMark                       ^|
echo ^|  [08] Steam                                ^|  [18] CrystalDiskInfo                       ^|
echo ^|  [09] OBS Studio                           ^|  [19] Revo Uninstaller                      ^|
echo ^|  [10] Notepad++                            ^|  [20] Display Driver Uninstaller (DDU)      ^|
echo +------------------------------------------------------------------------------------------+
echo ^|  [21] CAI TAT CA (1-20)                    ^|  [0] THOAT                                  ^|
echo +------------------------------------------------------------------------------------------+
echo ^|           Huong dan: Chon nhieu ung dung bang dau phay (vi du: 1,13,14,17,20)            ^|
echo +------------------------------------------------------------------------------------------+
echo.
set "choice="
set /p choice=  ^> Nhap lua chon:

if "%choice%"=="0" goto end_script
if "%choice%"=="" goto menu
if /i "%choice%"=="activated" goto hidden_activated
if "%choice%"=="21" set "choice=1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20"

cls
echo.
echo +------------------------------------------------------------------------------------------+
echo ^|                            DANG CAI DAT CAC UNG DUNG DA CHON                             ^|
echo +------------------------------------------------------------------------------------------+
echo.
echo   LUA CHON: %choice%

set "INSTALL_FAILED=0"
for %%i in (%choice%) do call :install_item "%%~i"

echo.
echo +------------------------------------------------------------------------------------------+
if "%INSTALL_FAILED%"=="1" (
    echo ^|                           CANH BAO - MOT SO UNG DUNG THAT BAI                         ^|
) else (
    echo ^|                              HOAN TAT CAC THAO TAC DA CHON                             ^|
)
echo +------------------------------------------------------------------------------------------+
echo.
echo   [>] Nhan phim bat ky de quay lai menu...
pause
goto menu

:install_item
set "item=%~1"
set "item=%item: =%"
if "%item%"=="" exit /b 0

set "NAME="
set "PKG="

if "%item%"=="1"  (set "NAME=WinRAR" & set "PKG=RARLab.WinRAR")
if "%item%"=="2"  (set "NAME=Google Chrome" & set "PKG=Google.Chrome")
if "%item%"=="3"  (set "NAME=UniKey" & set "PKG=UniKey.UniKey")
if "%item%"=="4"  (set "NAME=UltraViewer" & set "PKG=DucFabulous.UltraViewer")
if "%item%"=="5"  (set "NAME=Zalo" & set "PKG=VNGCorp.Zalo")
if "%item%"=="6"  (set "NAME=Discord" & set "PKG=Discord.Discord")
if "%item%"=="7"  (set "NAME=CPU-Z" & set "PKG=CPUID.CPU-Z")
if "%item%"=="8"  (set "NAME=Steam" & set "PKG=Valve.Steam")
if "%item%"=="9"  (set "NAME=OBS Studio" & set "PKG=OBSProject.OBSStudio")
if "%item%"=="10" (set "NAME=Notepad++" & set "PKG=Notepad++.Notepad++")
if "%item%"=="11" (set "NAME=Microsoft Office" & set "PKG=Microsoft.Office")
if "%item%"=="12" (set "NAME=WARP 1.1.1.1" & set "PKG=Cloudflare.Warp")
if "%item%"=="13" (set "NAME=GPU-Z" & set "PKG=TechPowerUp.GPU-Z")
if "%item%"=="14" (set "NAME=HWMonitor" & set "PKG=CPUID.HWMonitor")
if "%item%"=="15" (set "NAME=FurMark 2" & set "PKG=Geeks3D.FurMark.2")
if "%item%"=="16" (set "NAME=Hard Disk Sentinel Pro" & set "PKG=JanosMathe.HardDiskSentinel.Professional")
if "%item%"=="17" (set "NAME=CrystalDiskMark" & set "PKG=CrystalDewWorld.CrystalDiskMark")
if "%item%"=="18" (set "NAME=CrystalDiskInfo" & set "PKG=CrystalDewWorld.CrystalDiskInfo")
if "%item%"=="19" (set "NAME=Revo Uninstaller" & set "PKG=RevoUninstaller.RevoUninstaller")
if "%item%"=="20" (set "NAME=Display Driver Uninstaller (DDU)" & set "PKG=Wagnardsoft.DisplayDriverUninstaller")

if not defined PKG (
    echo   [!] Bo qua lua chon khong hop le: %item%
    exit /b 0
)

echo.
echo   [>] Dang xu ly: %NAME%
echo       Ma goi    : %PKG%
set "WINGET_FAILED=0"
winget install --id "%PKG%" -e --accept-package-agreements --accept-source-agreements
if errorlevel 1 (
    echo   [LOI] WinGet bao loi khi xu ly %NAME%.
    set "WINGET_FAILED=1"
) else (
    echo   [OK] WinGet da xu ly xong %NAME%.
)
if "%item%"=="3" (
    call :create_unikey_shortcut
) else if "%WINGET_FAILED%"=="1" (
    set "INSTALL_FAILED=1"
)
exit /b 0

:create_unikey_shortcut
powershell -NoProfile -Command "$root = Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Packages'; $package = Get-ChildItem -Path $root -Directory -Filter 'UniKey.UniKey*' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1; $exe = $null; if ($package) { $exe = Get-ChildItem -Path $package.FullName -Filter 'UniKeyNT.exe' -File -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName }; if (-not $exe) { $exe = Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Links\UniKeyNT.exe' }; if (-not (Test-Path -LiteralPath $exe)) { Write-Error 'Khong tim thay UniKeyNT.exe de tao shortcut.'; exit 1 }; $desktop = [Environment]::GetFolderPath('Desktop'); $shortcut = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path $desktop 'UniKey.lnk')); $shortcut.TargetPath = $exe; $shortcut.WorkingDirectory = Split-Path -Parent $exe; $shortcut.IconLocation = $exe; $shortcut.Save()"
if errorlevel 1 (
    echo   [CANH BAO] Da xu ly UniKey nhung khong tao duoc shortcut tren Desktop.
    set "INSTALL_FAILED=1"
) else (
    echo   [OK] Da tao shortcut tren Desktop: UniKey.lnk
)
exit /b 0

:hidden_activated
color 4F
cls
echo.
echo +------------------------------------------------------------------------------------------+
echo ^|                               CANH BAO - CHAY SCRIPT TU XA                               ^|
echo ^|        Lenh nay tai va chay mot script kich hoat tu xa bang quyen Administrator.         ^|
echo ^|               Chi tiep tuc neu ban tin tuong va da xac minh nguon script.                ^|
echo +------------------------------------------------------------------------------------------+
echo.
color 0E
set "confirm="
set /p confirm=  [?] Ban co muon tiep tuc? (y/n):
if /i not "%confirm%"=="y" goto menu
powershell -NoProfile -Command "Start-Process powershell -Verb RunAs -ArgumentList '-NoExit','-Command','irm https://get.activated.win | iex'"
goto menu

:end_script
endlocal
exit /b 0