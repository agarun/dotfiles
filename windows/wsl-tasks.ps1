$u = "$env:USERDOMAIN\$env:USERNAME"
$claim = 'if (Get-Process wslhost -EA 0 | ? SessionId -eq 0) { wsl --shutdown; while (Get-Process wslhost -EA 0 | ? SessionId -eq 0) { sleep 1 } }; wsl -d Ubuntu --exec /bin/true'
Register-ScheduledTask "Start WSL Tailscale" -Force -Action (New-ScheduledTaskAction wsl.exe "-d Ubuntu --exec /bin/true") -Trigger (New-ScheduledTaskTrigger -AtStartup) -Principal (New-ScheduledTaskPrincipal -UserId $u -LogonType S4U)
Register-ScheduledTask "Claim WSL at logon" -Force -Action (New-ScheduledTaskAction conhost.exe "--headless powershell -c `"$claim`"") -Trigger (New-ScheduledTaskTrigger -AtLogOn -User $u) -Principal (New-ScheduledTaskPrincipal -UserId $u -LogonType Interactive)
