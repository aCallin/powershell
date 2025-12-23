# Script parameters
param (
    [Parameter(Mandatory=$true)]
    [string[]]$Url,
    [Parameter(Mandatory=$true)]
    [string]$OutputDirectory
)

# Script properties
$ProgressPreference = 'SilentlyContinue'
$scriptName = $PSCommandPath.Split('\')[-1].Split('.')[0]

Start-Transcript -LiteralPath "C:\Windows\Temp\$scriptName.txt" -Append

$Url | ForEach-Object {
    # Download the update
    $updateNameFull = $_.Split('/')[-1]
    $updateNameShort = $updateNameFull.Split('_')[0] + '.msu'
    $downloadTo = "$OutputDirectory\$updateNameShort"
    Write-Output "URL: $_"
    Write-Output "Update: $updateNameFull"
    Write-Output "Output: $downloadTo"
    Write-Output 'Downloading file...'
    Invoke-WebRequest -Uri $_ -OutFile $downloadTo

    # Verify checksum
    Write-Output 'Verifying checksum...'
    $gotHash = (Get-FileHash $downloadTo -Algorithm SHA1).Hash
    $expectedHash = $updateNameFull.Split('_')[-1].Split('.')[0]
    if ($gotHash -eq $expectedHash) {
        Write-Output 'Good'
    }
    else {
        throw 'Hash mismatch'
    }
}

Stop-Transcript