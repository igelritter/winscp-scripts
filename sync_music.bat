@echo off
rem Batch script to prompt for FTP credentials and run WinSCP synchronized download

rem Prompt user for FTP username
set /p USERNAME=Enter FTP username: 

rem Prompt user for FTP password (input echoed, for hidden password you would need PowerShell or external tool)
set /p PASSWORD=Enter FTP password: 

rem Run WinSCP with inline commands using provided credentials
winscp.com /log=winscp.log /ini=nul /command ^
  "open ftp://%USERNAME%:%PASSWORD%@192.168.2.145:1259/" ^
  "synchronize local C:\Users\admin\Music /sdcard/Music" ^
  "close" ^
  "exit"

rem Indicate script finished
echo WinSCP synchronization complete.
pause
