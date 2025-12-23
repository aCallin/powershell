# Start transcript
$scriptName = $PSCommandPath.Split('\')[-1].Split('.')[0]
Start-Transcript -LiteralPath "C:\Windows\Temp\$scriptName.txt" -Append

# Stop services
Write-Output 'Stopping services'
$services = 'BITS', 'wuauserv', 'CryptSvc'
Stop-Service $services -Force

# Delete qmgr*.dat files
Write-Output 'Deleting qmgr*.dat files'
Get-ChildItem -Path 'C:\ProgramData\Application Data\Microsoft\Network\Downloader\qmgr*.dat' -Force | Remove-Item -Force

# Rename SoftwareDistribution and catroot2
Write-Output 'Renaming SoftwareDistribution and catroot2'
if (Test-Path -LiteralPath 'C:\Windows\SoftwareDistribution.bak') {
    Remove-Item 'C:\Windows\SoftwareDistribution.bak' -Recurse -Force
}
if (Test-Path -LiteralPath 'C:\Windows\System32\catroot2.bak') {
    Remove-Item 'C:\Windows\System32\catroot2.bak' -Recurse -Force
}
Rename-Item -LiteralPath 'C:\Windows\SoftwareDistribution' -NewName 'C:\Windows\SoftwareDistribution.bak' -Force
Rename-Item -LiteralPath 'C:\Windows\System32\catroot2' -NewName 'C:\Windows\System32\catroot2.bak' -Force

# Reregister BITS and Windows Update files
Write-Output 'Reregistering BITS and Windows Update files'
regsvr32.exe /s atl.dll
regsvr32.exe /s urlmon.dll
regsvr32.exe /s mshtml.dll
regsvr32.exe /s shdocvw.dll
regsvr32.exe /s browseui.dll
regsvr32.exe /s jscript.dll
regsvr32.exe /s vbscript.dll
regsvr32.exe /s scrrun.dll
regsvr32.exe /s msxml.dll
regsvr32.exe /s msxml3.dll
regsvr32.exe /s msxml6.dll
regsvr32.exe /s actxprxy.dll
regsvr32.exe /s softpub.dll
regsvr32.exe /s wintrust.dll
regsvr32.exe /s dssenh.dll
regsvr32.exe /s rsaenh.dll
regsvr32.exe /s gpkcsp.dll
regsvr32.exe /s sccbase.dll
regsvr32.exe /s slbcsp.dll
regsvr32.exe /s cryptdlg.dll
regsvr32.exe /s oleaut32.dll
regsvr32.exe /s ole32.dll
regsvr32.exe /s shell32.dll
regsvr32.exe /s initpki.dll
regsvr32.exe /s wuapi.dll
regsvr32.exe /s wuaueng.dll
regsvr32.exe /s wuaueng1.dll
regsvr32.exe /s wucltui.dll
regsvr32.exe /s wups.dll
regsvr32.exe /s wups2.dll
regsvr32.exe /s wuweb.dll
regsvr32.exe /s qmgr.dll
regsvr32.exe /s qmgrprxy.dll
regsvr32.exe /s wucltux.dll
regsvr32.exe /s muweb.dll
regsvr32.exe /s wuwebv.dll

# Reset Winsock
Write-Output 'Resetting Winsock'
netsh winsock reset

# Start services
Write-Output 'Starting services'
Start-Service $services

# Stop transcript
Stop-Transcript