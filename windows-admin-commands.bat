@echo off
setlocal enabledelayedexpansion

REM ============================================================
REM AUTO-ELEVATE TO ADMINISTRATOR
REM ============================================================
fsutil dirty query %SystemDrive% >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit
)

REM ============================================================
REM MAIN MENU
REM ============================================================
:MAIN_MENU
cls
echo ============================================================
echo            WINDOWS 11 ADMIN COMMANDS
echo ============================================================
echo.
echo   [1] System Repair ^& Health
echo   [2] User ^& Account Management
echo   [3] Network Troubleshooting
echo   [4] Services ^& System Tools
echo   [5] Disk ^& File Management
echo   [6] Windows Update ^& Activation
echo   [7] Boot, Recovery ^& Security
echo   [8] PowerShell Admin Tools
echo   [9] Quick Utilities
echo   [0] Exit
echo.
echo ============================================================
set /p MAIN_CHOICE=  Enter choice:

if "%MAIN_CHOICE%"=="1" goto MENU_1
if "%MAIN_CHOICE%"=="2" goto MENU_2
if "%MAIN_CHOICE%"=="3" goto MENU_3
if "%MAIN_CHOICE%"=="4" goto MENU_4
if "%MAIN_CHOICE%"=="5" goto MENU_5
if "%MAIN_CHOICE%"=="6" goto MENU_6
if "%MAIN_CHOICE%"=="7" goto MENU_7
if "%MAIN_CHOICE%"=="8" goto MENU_8
if "%MAIN_CHOICE%"=="9" goto MENU_9
if "%MAIN_CHOICE%"=="0" goto EXIT_SCRIPT
goto MAIN_MENU

REM ============================================================
REM MENU 1 - SYSTEM REPAIR AND HEALTH
REM ============================================================
:MENU_1
cls
echo ============================================================
echo            SYSTEM REPAIR ^& HEALTH
echo ============================================================
echo.
echo   [1] Scan and repair system files
echo   [2] Repair Windows image
echo   [3] Check disk errors (schedules on next reboot)
echo   [4] Display system information
echo   [5] Force restart
echo   [6] Generate battery report
echo   [7] Open Disk Cleanup
echo   [0] Back to Main Menu
echo.
echo ============================================================
set /p M1=  Enter choice:

if "%M1%"=="1" (
    cls
    echo Running: sfc /scannow
    echo.
    sfc /scannow
    echo.
    pause
    goto MENU_1
)
if "%M1%"=="2" (
    cls
    echo Running: DISM /Online /Cleanup-Image /RestoreHealth
    echo.
    DISM /Online /Cleanup-Image /RestoreHealth
    echo.
    pause
    goto MENU_1
)
if "%M1%"=="3" (
    cls
    echo Running: chkdsk C: /f /r
    echo NOTE: Disk check will be scheduled for the next reboot.
    echo.
    chkdsk C: /f /r
    echo.
    pause
    goto MENU_1
)
if "%M1%"=="4" (
    cls
    echo Running: systeminfo
    echo.
    systeminfo
    echo.
    pause
    goto MENU_1
)
if "%M1%"=="5" (
    cls
    echo Running: shutdown /r /f /t 0
    echo WARNING: System will restart immediately!
    echo Press any key to continue, or close this window to abort.
    pause
    shutdown /r /f /t 0
    goto MENU_1
)
if "%M1%"=="6" (
    cls
    echo Running: powercfg /batteryreport
    echo.
    powercfg /batteryreport
    echo.
    echo Report saved to: C:\Windows\System32\battery-report.html
    echo.
    pause
    goto MENU_1
)
if "%M1%"=="7" (
    cls
    echo Running: cleanmgr
    echo.
    cleanmgr
    echo.
    pause
    goto MENU_1
)
if "%M1%"=="0" goto MAIN_MENU
goto MENU_1

REM ============================================================
REM MENU 2 - USER AND ACCOUNT MANAGEMENT
REM ============================================================
:MENU_2
cls
echo ============================================================
echo            USER ^& ACCOUNT MANAGEMENT
echo ============================================================
echo.
echo   [1] List all local users
echo   [2] Add a new user
echo   [3] Grant user administrator privileges
echo   [4] Delete a user
echo   [5] Enable built-in Administrator account
echo   [6] Disable built-in Administrator account
echo   [7] Open advanced account settings
echo   [8] Show current user groups
echo   [0] Back to Main Menu
echo.
echo ============================================================
set /p M2=  Enter choice:

if "%M2%"=="1" (
    cls
    echo Running: net user
    echo.
    net user
    echo.
    pause
    goto MENU_2
)
if "%M2%"=="2" call :ADD_USER & goto MENU_2
if "%M2%"=="3" call :MAKE_ADMIN & goto MENU_2
if "%M2%"=="4" call :DEL_USER & goto MENU_2
if "%M2%"=="5" (
    cls
    echo Running: net user administrator /active:yes
    echo.
    net user administrator /active:yes
    echo.
    pause
    goto MENU_2
)
if "%M2%"=="6" (
    cls
    echo Running: net user administrator /active:no
    echo.
    net user administrator /active:no
    echo.
    pause
    goto MENU_2
)
if "%M2%"=="7" (
    cls
    echo Running: control userpasswords2
    echo.
    control userpasswords2
    echo.
    pause
    goto MENU_2
)
if "%M2%"=="8" (
    cls
    echo Running: whoami /groups
    echo.
    whoami /groups
    echo.
    pause
    goto MENU_2
)
if "%M2%"=="0" goto MAIN_MENU
goto MENU_2

REM ============================================================
REM MENU 3 - NETWORK TROUBLESHOOTING
REM ============================================================
:MENU_3
cls
echo ============================================================
echo            NETWORK TROUBLESHOOTING
echo ============================================================
echo.
echo   [1]  Show full IP configuration
echo   [2]  Release IP address
echo   [3]  Renew IP address
echo   [4]  Flush DNS cache
echo   [5]  Reset Winsock (requires reboot)
echo   [6]  Reset TCP/IP stack (requires reboot)
echo   [7]  Ping test to 8.8.8.8 (internet check)
echo   [8]  Trace route to google.com
echo   [9]  DNS lookup for google.com
echo   [10] List active network connections
echo   [11] Show ARP cache
echo   [12] Show saved Wi-Fi profiles
echo   [0]  Back to Main Menu
echo.
echo ============================================================
set /p M3=  Enter choice:

if "%M3%"=="1" (
    cls
    echo Running: ipconfig /all
    echo.
    ipconfig /all
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="2" (
    cls
    echo Running: ipconfig /release
    echo.
    ipconfig /release
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="3" (
    cls
    echo Running: ipconfig /renew
    echo.
    ipconfig /renew
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="4" (
    cls
    echo Running: ipconfig /flushdns
    echo.
    ipconfig /flushdns
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="5" (
    cls
    echo Running: netsh winsock reset
    echo NOTE: A reboot is required for this change to take effect.
    echo.
    netsh winsock reset
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="6" (
    cls
    echo Running: netsh int ip reset
    echo NOTE: A reboot is required for this change to take effect.
    echo.
    netsh int ip reset
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="7" (
    cls
    echo Running: ping 8.8.8.8
    echo.
    ping 8.8.8.8
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="8" (
    cls
    echo Running: tracert google.com
    echo.
    tracert google.com
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="9" (
    cls
    echo Running: nslookup google.com
    echo.
    nslookup google.com
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="10" (
    cls
    echo Running: netstat -an
    echo.
    netstat -an
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="11" (
    cls
    echo Running: arp -a
    echo.
    arp -a
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="12" (
    cls
    echo Running: netsh wlan show profile
    echo.
    netsh wlan show profile
    echo.
    pause
    goto MENU_3
)
if "%M3%"=="0" goto MAIN_MENU
goto MENU_3

REM ============================================================
REM MENU 4 - SERVICES AND SYSTEM TOOLS
REM ============================================================
:MENU_4
cls
echo ============================================================
echo            SERVICES ^& SYSTEM TOOLS
echo ============================================================
echo.
echo   [1] Open System Configuration (msconfig)
echo   [2] Open Services Manager
echo   [3] Open Task Manager
echo   [4] Open Event Viewer
echo   [5] Open Performance Monitor
echo   [6] Open Resource Monitor
echo   [7] Open Group Policy Editor
echo   [8] Open Computer Management
echo   [9] Open System Properties
echo   [0] Back to Main Menu
echo.
echo ============================================================
set /p M4=  Enter choice:

if "%M4%"=="1" (
    cls
    echo Running: msconfig
    echo.
    msconfig
    echo.
    pause
    goto MENU_4
)
if "%M4%"=="2" (
    cls
    echo Running: services.msc
    echo.
    services.msc
    echo.
    pause
    goto MENU_4
)
if "%M4%"=="3" (
    cls
    echo Running: taskmgr
    echo.
    taskmgr
    echo.
    pause
    goto MENU_4
)
if "%M4%"=="4" (
    cls
    echo Running: eventvwr
    echo.
    eventvwr
    echo.
    pause
    goto MENU_4
)
if "%M4%"=="5" (
    cls
    echo Running: perfmon
    echo.
    perfmon
    echo.
    pause
    goto MENU_4
)
if "%M4%"=="6" (
    cls
    echo Running: resmon
    echo.
    resmon
    echo.
    pause
    goto MENU_4
)
if "%M4%"=="7" (
    cls
    echo Running: gpedit.msc
    echo.
    gpedit.msc
    echo.
    pause
    goto MENU_4
)
if "%M4%"=="8" (
    cls
    echo Running: compmgmt.msc
    echo.
    compmgmt.msc
    echo.
    pause
    goto MENU_4
)
if "%M4%"=="9" (
    cls
    echo Running: sysdm.cpl
    echo.
    sysdm.cpl
    echo.
    pause
    goto MENU_4
)
if "%M4%"=="0" goto MAIN_MENU
goto MENU_4

REM ============================================================
REM MENU 5 - DISK AND FILE MANAGEMENT
REM ============================================================
:MENU_5
cls
echo ============================================================
echo            DISK ^& FILE MANAGEMENT
echo ============================================================
echo.
echo   [1] Open Disk Management
echo   [2] Defragment C: drive
echo   [3] Copy files with directory structure (robocopy)
echo   [4] Copy directories (xcopy)
echo   [5] Delete Windows Temp files
echo   [6] Delete a folder and all contents
echo   [7] Remove hidden/system/read-only attributes from files
echo   [8] Check dirty bit on C: drive
echo   [0] Back to Main Menu
echo.
echo ============================================================
set /p M5=  Enter choice:

if "%M5%"=="1" (
    cls
    echo Running: diskmgmt.msc
    echo.
    diskmgmt.msc
    echo.
    pause
    goto MENU_5
)
if "%M5%"=="2" (
    cls
    echo Running: defrag C:
    echo.
    defrag C:
    echo.
    pause
    goto MENU_5
)
if "%M5%"=="3" call :ROBOCOPY_RUN & goto MENU_5
if "%M5%"=="4" call :XCOPY_RUN & goto MENU_5
if "%M5%"=="5" (
    cls
    echo Running: del /f /s /q C:\Windows\Temp\*.*
    echo WARNING: This permanently deletes all files in C:\Windows\Temp
    echo Press any key to continue, or close this window to abort.
    pause
    del /f /s /q C:\Windows\Temp\*.*
    echo.
    pause
    goto MENU_5
)
if "%M5%"=="6" call :RMDIR_RUN & goto MENU_5
if "%M5%"=="7" call :ATTRIB_RUN & goto MENU_5
if "%M5%"=="8" (
    cls
    echo Running: fsutil dirty query C:
    echo.
    fsutil dirty query C:
    echo.
    pause
    goto MENU_5
)
if "%M5%"=="0" goto MAIN_MENU
goto MENU_5

REM ============================================================
REM MENU 6 - WINDOWS UPDATE AND ACTIVATION
REM ============================================================
:MENU_6
cls
echo ============================================================
echo            WINDOWS UPDATE ^& ACTIVATION
echo ============================================================
echo.
echo   [1]  Scan for Windows updates
echo   [2]  Install available updates
echo   [3]  Reload Windows Update settings
echo   [4]  Resume update activity after reboot
echo   [5]  Combined scan, download, and install updates
echo   [6]  Restart device to complete updates
echo   [7]  Open Windows Update panel
echo   [8]  Activate Windows
echo   [9]  Check Windows activation status
echo   [10] Check Windows Update service status
echo   [0]  Back to Main Menu
echo.
echo ============================================================
set /p M6=  Enter choice:

if "%M6%"=="1" (
    cls
    echo Running: usoclient startscan
    echo.
    usoclient startscan
    echo.
    pause
    goto MENU_6
)
if "%M6%"=="2" (
    cls
    echo Running: usoclient startinstall
    echo.
    usoclient startinstall
    echo.
    pause
    goto MENU_6
)
if "%M6%"=="3" (
    cls
    echo Running: usoclient RefreshSettings
    echo.
    usoclient RefreshSettings
    echo.
    pause
    goto MENU_6
)
if "%M6%"=="4" (
    cls
    echo Running: usoclient ResumeUpdate
    echo.
    usoclient ResumeUpdate
    echo.
    pause
    goto MENU_6
)
if "%M6%"=="5" (
    cls
    echo Running: usoclient ScanInstallWait
    echo NOTE: Behavior may vary depending on Windows build.
    echo.
    usoclient ScanInstallWait
    echo.
    pause
    goto MENU_6
)
if "%M6%"=="6" (
    cls
    echo Running: usoclient RestartDevice
    echo WARNING: System will restart to complete updates.
    echo Press any key to continue, or close this window to abort.
    pause
    usoclient RestartDevice
    echo.
    pause
    goto MENU_6
)
if "%M6%"=="7" (
    cls
    echo Running: control update
    echo.
    control update
    echo.
    pause
    goto MENU_6
)
if "%M6%"=="8" (
    cls
    echo Running: slmgr /ato
    echo.
    slmgr /ato
    echo.
    pause
    goto MENU_6
)
if "%M6%"=="9" (
    cls
    echo Running: slmgr /xpr
    echo.
    slmgr /xpr
    echo.
    pause
    goto MENU_6
)
if "%M6%"=="10" (
    cls
    echo Running: sc query wuauserv
    echo.
    sc query wuauserv
    echo.
    pause
    goto MENU_6
)
if "%M6%"=="0" goto MAIN_MENU
goto MENU_6

REM ============================================================
REM MENU 7 - BOOT RECOVERY AND SECURITY
REM ============================================================
:MENU_7
cls
echo ============================================================
echo            BOOT, RECOVERY ^& SECURITY
echo ============================================================
echo.
echo   [1]  Show all boot entries
echo   [2]  Repair Master Boot Record (MBR)
echo   [3]  Repair boot sector
echo   [4]  Scan for Windows installations
echo   [5]  Rebuild Boot Configuration Data (BCD)
echo   [6]  Recreate boot files for C:\Windows
echo   [7]  Enable Windows Recovery Environment
echo   [8]  Enable Safe Mode on next boot
echo   [9]  Disable Safe Mode (restore normal boot)
echo   [10] Open Windows Firewall settings
echo   [11] Show firewall profile status
echo   [12] Enable firewall on all profiles
echo   [13] Disable firewall on all profiles
echo   [14] Open System Restore
echo   [15] Open Windows Defender settings
echo   [0]  Back to Main Menu
echo.
echo ============================================================
set /p M7=  Enter choice:

if "%M7%"=="1" (
    cls
    echo Running: bcdedit /enum all
    echo.
    bcdedit /enum all
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="2" (
    cls
    echo Running: bootrec /fixmbr
    echo WARNING: This writes a new Master Boot Record.
    echo Press any key to continue, or close this window to abort.
    pause
    bootrec /fixmbr
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="3" (
    cls
    echo Running: bootrec /fixboot
    echo WARNING: This writes a new boot sector to the system partition.
    echo Press any key to continue, or close this window to abort.
    pause
    bootrec /fixboot
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="4" (
    cls
    echo Running: bootrec /scanos
    echo.
    bootrec /scanos
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="5" (
    cls
    echo Running: bootrec /rebuildbcd
    echo WARNING: This rebuilds the Boot Configuration Database.
    echo Press any key to continue, or close this window to abort.
    pause
    bootrec /rebuildbcd
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="6" (
    cls
    echo Running: bcdboot C:\Windows
    echo.
    bcdboot C:\Windows
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="7" (
    cls
    echo Running: reagentc /enable
    echo.
    reagentc /enable
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="8" (
    cls
    echo Running: bcdedit /set {default} safeboot minimal
    echo WARNING: System will boot into Safe Mode on next restart.
    echo Press any key to continue, or close this window to abort.
    pause
    bcdedit /set {default} safeboot minimal
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="9" (
    cls
    echo Running: bcdedit /deletevalue {default} safeboot
    echo.
    bcdedit /deletevalue {default} safeboot
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="10" (
    cls
    echo Running: wf.msc
    echo.
    wf.msc
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="11" (
    cls
    echo Running: netsh advfirewall show allprofiles
    echo.
    netsh advfirewall show allprofiles
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="12" (
    cls
    echo Running: netsh advfirewall set allprofiles state on
    echo.
    netsh advfirewall set allprofiles state on
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="13" (
    cls
    echo Running: netsh advfirewall set allprofiles state off
    echo WARNING: This disables Windows Firewall on all network profiles.
    echo Press any key to continue, or close this window to abort.
    pause
    netsh advfirewall set allprofiles state off
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="14" (
    cls
    echo Running: rstrui
    echo.
    rstrui
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="15" (
    cls
    echo Running: explorer ms-settings:windowsdefender
    echo.
    explorer ms-settings:windowsdefender
    echo.
    pause
    goto MENU_7
)
if "%M7%"=="0" goto MAIN_MENU
goto MENU_7

REM ============================================================
REM MENU 8 - POWERSHELL ADMIN TOOLS
REM ============================================================
:MENU_8
cls
echo ============================================================
echo            POWERSHELL ADMIN TOOLS
echo ============================================================
echo.
echo   [1]  Show latest 20 System event log entries
echo   [2]  List all currently running services
echo   [3]  Restart Print Spooler service
echo   [4]  Stop a running process by name
echo   [5]  Show top 10 CPU-consuming processes
echo   [6]  Show all physical disks
echo   [7]  Show all network adapters
echo   [8]  Test network connectivity to google.com
echo   [9]  List all Windows optional features
echo   [10] Force restart computer
echo   [11] List installed Windows hotfixes/updates
echo   [12] List all local user accounts
echo   [13] Enable the Administrator account
echo   [14] Disable the Guest account
echo   [15] Get detailed computer information
echo   [0]  Back to Main Menu
echo.
echo ============================================================
set /p M8=  Enter choice:

if "%M8%"=="1" (
    cls
    echo Running: Get-WinEvent -LogName System -MaxEvents 20
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-WinEvent -LogName System -MaxEvents 20 | Format-Table -AutoSize"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="2" (
    cls
    echo Running: Get-Service Where-Object Status Running
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Service | Where-Object {$_.Status -eq 'Running'} | Format-Table -AutoSize"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="3" (
    cls
    echo Running: Restart-Service Spooler
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Restart-Service Spooler"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="4" call :STOP_PROCESS & goto MENU_8
if "%M8%"=="5" (
    cls
    echo Running: Get-Process - Top 10 by CPU
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Process | Sort-Object CPU -Descending | Select-Object -First 10 | Format-Table -AutoSize"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="6" (
    cls
    echo Running: Get-Disk
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Disk | Format-Table -AutoSize"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="7" (
    cls
    echo Running: Get-NetAdapter
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Format-Table -AutoSize"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="8" (
    cls
    echo Running: Test-Connection google.com
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Test-Connection google.com"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="9" (
    cls
    echo Running: Get-WindowsOptionalFeature -Online
    echo NOTE: This may take a moment to load.
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-WindowsOptionalFeature -Online | Format-Table -AutoSize"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="10" (
    cls
    echo Running: Restart-Computer -Force
    echo WARNING: System will restart immediately!
    echo Press any key to continue, or close this window to abort.
    pause
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Restart-Computer -Force"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="11" (
    cls
    echo Running: Get-HotFix
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-HotFix | Format-Table -AutoSize"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="12" (
    cls
    echo Running: Get-LocalUser
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-LocalUser | Format-Table -AutoSize"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="13" (
    cls
    echo Running: Enable-LocalUser -Name Administrator
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Enable-LocalUser -Name Administrator"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="14" (
    cls
    echo Running: Disable-LocalUser -Name Guest
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Disable-LocalUser -Name Guest"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="15" (
    cls
    echo Running: Get-ComputerInfo
    echo NOTE: This may take a moment to load.
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ComputerInfo | Format-List"
    echo.
    pause
    goto MENU_8
)
if "%M8%"=="0" goto MAIN_MENU
goto MENU_8

REM ============================================================
REM MENU 9 - QUICK UTILITIES
REM ============================================================
:MENU_9
cls
echo ============================================================
echo            QUICK UTILITIES
echo ============================================================
echo.
echo   [1]  Open Calculator
echo   [2]  Open Notepad
echo   [3]  Open Paint
echo   [4]  Open On-Screen Keyboard
echo   [5]  Open Magnifier
echo   [6]  Open Snipping Tool
echo   [7]  Open Network Connections
echo   [8]  Open Programs and Features
echo   [9]  Open Internet Options
echo   [10] Open Date ^& Time Settings
echo   [0]  Back to Main Menu
echo.
echo ============================================================
set /p M9=  Enter choice:

if "%M9%"=="1" (
    cls
    echo Running: calc
    echo.
    calc
    echo.
    pause
    goto MENU_9
)
if "%M9%"=="2" (
    cls
    echo Running: notepad
    echo.
    notepad
    echo.
    pause
    goto MENU_9
)
if "%M9%"=="3" (
    cls
    echo Running: mspaint
    echo.
    mspaint
    echo.
    pause
    goto MENU_9
)
if "%M9%"=="4" (
    cls
    echo Running: osk
    echo.
    osk
    echo.
    pause
    goto MENU_9
)
if "%M9%"=="5" (
    cls
    echo Running: magnify
    echo.
    magnify
    echo.
    pause
    goto MENU_9
)
if "%M9%"=="6" (
    cls
    echo Running: snippingtool
    echo.
    snippingtool
    echo.
    pause
    goto MENU_9
)
if "%M9%"=="7" (
    cls
    echo Running: ncpa.cpl
    echo.
    ncpa.cpl
    echo.
    pause
    goto MENU_9
)
if "%M9%"=="8" (
    cls
    echo Running: appwiz.cpl
    echo.
    appwiz.cpl
    echo.
    pause
    goto MENU_9
)
if "%M9%"=="9" (
    cls
    echo Running: inetcpl.cpl
    echo.
    inetcpl.cpl
    echo.
    pause
    goto MENU_9
)
if "%M9%"=="10" (
    cls
    echo Running: timedate.cpl
    echo.
    timedate.cpl
    echo.
    pause
    goto MENU_9
)
if "%M9%"=="0" goto MAIN_MENU
goto MENU_9

REM ============================================================
REM EXIT
REM ============================================================
:EXIT_SCRIPT
cls
echo Exiting Windows 11 Admin Commands.
echo.
endlocal
exit /b 0

REM ============================================================
REM SUBROUTINES FOR COMMANDS REQUIRING USER INPUT
REM ============================================================

:ADD_USER
cls
echo Running: net user [username] [password] /add
echo.
set /p NEW_USER=  Enter username:
set /p NEW_PASS=  Enter password:
net user "%NEW_USER%" "%NEW_PASS%" /add
echo.
pause
goto :EOF

:MAKE_ADMIN
cls
echo Running: net localgroup administrators [username] /add
echo.
set /p ADMIN_USER=  Enter username to make admin:
net localgroup administrators "%ADMIN_USER%" /add
echo.
pause
goto :EOF

:DEL_USER
cls
echo Running: net user [username] /delete
echo WARNING: This permanently deletes the user account.
echo.
set /p DEL_USER=  Enter username to delete:
net user "%DEL_USER%" /delete
echo.
pause
goto :EOF

:ROBOCOPY_RUN
cls
echo Running: robocopy [source] [destination] /E
echo.
set /p ROBO_SRC=  Enter source path:
set /p ROBO_DST=  Enter destination path:
robocopy "%ROBO_SRC%" "%ROBO_DST%" /E
echo.
pause
goto :EOF

:XCOPY_RUN
cls
echo Running: xcopy [source] [destination] /E /H /C /I
echo.
set /p XCOPY_SRC=  Enter source path:
set /p XCOPY_DST=  Enter destination path:
xcopy "%XCOPY_SRC%" "%XCOPY_DST%" /E /H /C /I
echo.
pause
goto :EOF

:RMDIR_RUN
cls
echo Running: rmdir /s /q [folder]
echo WARNING: This permanently deletes the folder and all its contents.
echo.
set /p DEL_FOLDER=  Enter full folder path:
rmdir /s /q "%DEL_FOLDER%"
echo.
pause
goto :EOF

:ATTRIB_RUN
cls
echo Running: attrib -h -r -s /s /d [path]\*.*
echo.
set /p ATTRIB_PATH=  Enter folder path to remove attributes from:
attrib -h -r -s /s /d "%ATTRIB_PATH%\*.*"
echo.
pause
goto :EOF

:STOP_PROCESS
cls
echo Running: Stop-Process -Name [process] -Force
echo.
set /p PROC_NAME=  Enter process name to stop:
powershell -NoProfile -ExecutionPolicy Bypass -Command "Stop-Process -Name '%PROC_NAME%' -Force"
echo.
pause
goto :EOF
