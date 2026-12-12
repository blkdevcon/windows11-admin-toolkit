# Windows 11 Admin Toolkit

A batch-file menu for Windows 11 administrators with **94 commands across 9 categories**. Launches with an auto-UAC prompt and organizes common admin commands into categorized sub-menus. No installation required — run as administrator and navigate with number keys.

---

## How to Use

1. Right-click `windows-admin-commands.bat` and select **Run as administrator**, or double-click and approve the UAC prompt.
2. Enter a category number from the main menu.
3. Enter a command number from the sub-menu.
4. After each command runs, press any key to return to the sub-menu.
5. Enter `0` in any sub-menu to return to the main menu.

---

## Categories

### 1. System Repair & Health

| # | Description | Command |
|---|-------------|---------|
| 1 | Scan and repair corrupted system files | `sfc /scannow` |
| 2 | Repair the Windows image using DISM | `DISM /Online /Cleanup-Image /RestoreHealth` |
| 3 | Schedule a disk error check on next reboot | `chkdsk C: /f /r` |
| 4 | Display detailed system hardware and OS info | `systeminfo` |
| 5 | Force an immediate system restart | `shutdown /r /f /t 0` |
| 6 | Generate a battery health report (HTML) | `powercfg /batteryreport` |
| 7 | Open the Disk Cleanup utility | `cleanmgr` |

---

### 2. User & Account Management

| # | Description | Command |
|---|-------------|---------|
| 1 | List all local user accounts | `net user` |
| 2 | Add a new local user (prompts for username and password) | `net user [name] [pass] /add` |
| 3 | Grant a user administrator privileges (prompts for username) | `net localgroup administrators [name] /add` |
| 4 | Delete a local user account (prompts for username) | `net user [name] /delete` |
| 5 | Enable the built-in Administrator account | `net user administrator /active:yes` |
| 6 | Disable the built-in Administrator account | `net user administrator /active:no` |
| 7 | Open the advanced user accounts control panel | `control userpasswords2` |
| 8 | Show all groups the current user belongs to | `whoami /groups` |

---

### 3. Network Troubleshooting

| # | Description | Command |
|---|-------------|---------|
| 1 | Show full IP configuration for all adapters | `ipconfig /all` |
| 2 | Release the current DHCP IP address | `ipconfig /release` |
| 3 | Request a new DHCP IP address | `ipconfig /renew` |
| 4 | Clear the local DNS resolver cache | `ipconfig /flushdns` |
| 5 | Reset Winsock catalog (reboot required) | `netsh winsock reset` |
| 6 | Reset the TCP/IP stack (reboot required) | `netsh int ip reset` |
| 7 | Ping Google DNS to test internet connectivity | `ping 8.8.8.8` |
| 8 | Trace the network route to google.com | `tracert google.com` |
| 9 | Perform a DNS lookup for google.com | `nslookup google.com` |
| 10 | List all active TCP/UDP connections and ports | `netstat -an` |
| 11 | Display the ARP cache (IP-to-MAC mappings) | `arp -a` |
| 12 | List all saved Wi-Fi profiles | `netsh wlan show profile` |

---

### 4. Services & System Tools

| # | Description | Command |
|---|-------------|---------|
| 1 | Open System Configuration (startup, boot options) | `msconfig` |
| 2 | Open the Services management console | `services.msc` |
| 3 | Open Task Manager | `taskmgr` |
| 4 | Open Event Viewer (system and application logs) | `eventvwr` |
| 5 | Open Performance Monitor | `perfmon` |
| 6 | Open Resource Monitor (CPU, memory, disk, network) | `resmon` |
| 7 | Open Group Policy Editor | `gpedit.msc` |
| 8 | Open Computer Management console | `compmgmt.msc` |
| 9 | Open System Properties | `sysdm.cpl` |

---

### 5. Disk & File Management

| # | Description | Command |
|---|-------------|---------|
| 1 | Open Disk Management (partition and volume manager) | `diskmgmt.msc` |
| 2 | Defragment the C: drive | `defrag C:` |
| 3 | Copy files and directory structure (prompts for paths) | `robocopy [src] [dst] /E` |
| 4 | Copy directories including hidden files (prompts for paths) | `xcopy [src] [dst] /E /H /C /I` |
| 5 | Delete all files in Windows Temp folder | `del /f /s /q C:\Windows\Temp\*.*` |
| 6 | Delete a folder and all its contents (prompts for path) | `rmdir /s /q [folder]` |
| 7 | Remove hidden, read-only, and system attributes from files (prompts for path) | `attrib -h -r -s /s /d` |
| 8 | Check the dirty bit on C: (indicates unclean shutdown) | `fsutil dirty query C:` |

---

### 6. Windows Update & Activation

| # | Description | Command |
|---|-------------|---------|
| 1 | Trigger a scan for available Windows updates | `usoclient startscan` |
| 2 | Trigger installation of available updates | `usoclient startinstall` |
| 3 | Reload Windows Update policy settings | `usoclient RefreshSettings` |
| 4 | Resume update activity that paused after a reboot | `usoclient ResumeUpdate` |
| 5 | Combined scan, download, and install in one pass | `usoclient ScanInstallWait` |
| 6 | Restart the device to finalize pending updates | `usoclient RestartDevice` |
| 7 | Open the Windows Update settings panel | `control update` |
| 8 | Activate Windows using the current product key | `slmgr /ato` |
| 9 | Check whether Windows activation has expired | `slmgr /xpr` |
| 10 | Check the status of the Windows Update service | `sc query wuauserv` |

---

### 7. Boot, Recovery & Security

| # | Description | Command |
|---|-------------|---------|
| 1 | Display all boot configuration entries | `bcdedit /enum all` |
| 2 | Repair the Master Boot Record | `bootrec /fixmbr` |
| 3 | Write a new boot sector to the system partition | `bootrec /fixboot` |
| 4 | Scan all disks for Windows installations | `bootrec /scanos` |
| 5 | Rebuild the Boot Configuration Database | `bootrec /rebuildbcd` |
| 6 | Recreate boot files for the Windows installation on C: | `bcdboot C:\Windows` |
| 7 | Enable the Windows Recovery Environment | `reagentc /enable` |
| 8 | Configure the system to boot into Safe Mode on next restart | `bcdedit /set {default} safeboot minimal` |
| 9 | Remove the Safe Mode boot flag and restore normal startup | `bcdedit /deletevalue {default} safeboot` |
| 10 | Open Windows Firewall with Advanced Security | `wf.msc` |
| 11 | Display firewall status for all network profiles | `netsh advfirewall show allprofiles` |
| 12 | Enable Windows Firewall on all profiles | `netsh advfirewall set allprofiles state on` |
| 13 | Disable Windows Firewall on all profiles | `netsh advfirewall set allprofiles state off` |
| 14 | Open System Restore | `rstrui` |
| 15 | Open Windows Defender settings | `explorer ms-settings:windowsdefender` |

---

### 8. PowerShell Admin Tools

| # | Description | Command |
|---|-------------|---------|
| 1 | Show the latest 20 System event log entries | `Get-WinEvent -LogName System -MaxEvents 20` |
| 2 | List all services that are currently running | `Get-Service \| Where-Object {$_.Status -eq 'Running'}` |
| 3 | Restart the Print Spooler service | `Restart-Service Spooler` |
| 4 | Stop a running process by name (prompts for process name) | `Stop-Process -Name [name] -Force` |
| 5 | Show the top 10 processes by CPU usage | `Get-Process \| Sort-Object CPU -Descending \| Select-Object -First 10` |
| 6 | List all physical disks | `Get-Disk` |
| 7 | List all network adapters and their status | `Get-NetAdapter` |
| 8 | Test network connectivity to google.com | `Test-Connection google.com` |
| 9 | List all available Windows optional features | `Get-WindowsOptionalFeature -Online` |
| 10 | Force an immediate computer restart | `Restart-Computer -Force` |
| 11 | List all installed Windows hotfixes and updates | `Get-HotFix` |
| 12 | List all local user accounts | `Get-LocalUser` |
| 13 | Enable the built-in Administrator account | `Enable-LocalUser -Name Administrator` |
| 14 | Disable the built-in Guest account | `Disable-LocalUser -Name Guest` |
| 15 | Retrieve detailed hardware and OS information | `Get-ComputerInfo` |

---

### 9. Quick Utilities

| # | Description | Command |
|---|-------------|---------|
| 1 | Open Calculator | `calc` |
| 2 | Open Notepad | `notepad` |
| 3 | Open Paint | `mspaint` |
| 4 | Open On-Screen Keyboard | `osk` |
| 5 | Open Magnifier | `magnify` |
| 6 | Open Snipping Tool | `snippingtool` |
| 7 | Open Network Connections | `ncpa.cpl` |
| 8 | Open Programs and Features | `appwiz.cpl` |
| 9 | Open Internet Options | `inetcpl.cpl` |
| 10 | Open Date and Time Settings | `timedate.cpl` |

---

## Notes

- All commands that modify system state (MBR repair, firewall disable, Safe Mode, restarts) show a warning and require a keypress before executing.
- Commands that need a path or username (robocopy, add user, delete folder, etc.) prompt for input before running.
- The bat file auto-requests administrator privileges on launch via UAC.
- Tested on Windows 11.
