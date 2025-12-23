# Start transcript
$scriptName = $PSCommandPath.Split('\')[-1].Split('.')[0]
Start-Transcript -LiteralPath "C:\Windows\Temp\$scriptName.txt" -Append
Write-Output ''

# Run the repair commands
$commands = @(
    'dism /online /cleanup-image /startcomponentcleanup',
    'dism /online /cleanup-image /scanhealth',
    'dism /online /cleanup-image /restorehealth',
    'sfc /scannow'
)
$commands | ForEach-Object {
    Write-Output "Running $_"
    Invoke-Expression $_
    Start-Sleep -Seconds 3
    Write-Output ''
}

# End transcript
Stop-Transcript