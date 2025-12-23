# Start transcript
$scriptName = $PSCommandPath.Split('\')[-1].Split('.')[0]
Start-Transcript -LiteralPath "C:\Windows\Temp\$scriptName.txt" -Append
Write-Output ''

# Common variables
$dateFormatShort = 'yyyy-MM-dd'
$dateFormatLong  = 'yyyy-MM-dd HH:mm:ss'

# General info
$computerInfo      = Get-ComputerInfo
$osVersionRegistry = Get-Item 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'
$computerName      = $computerInfo.CsName
$serialNumber      = $computerInfo.BiosSeralNumber
$make              = $computerInfo.CsManufacturer
$model             = $computerInfo.CsModel
$biosVersion       = $computerInfo.BiosSMBIOSBIOSVersion
$osName            = $computerInfo.OsName
$osArchitecture    = $computerInfo.OsArchitecture
$osBuild           = $computerInfo.OSDisplayVersion
$osLCU             = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion').LCUVer
$osLocale          = $computerInfo.OsLanguage
$osInstallDate     = $computerInfo.OsInstallDate.ToString($dateFormatShort)
$bootTime          = $computerInfo.OsLastBootUpTime.ToString($dateFormatLong)
$localTime         = $computerInfo.OsLocalDateTime.ToString($dateFormatLong)
$upTime            = $computerInfo.OsUptime
$timeZone          = $computerInfo.TimeZone
$freeCSpace        = ((Get-PSDrive C).Free / 1GB).ToString('F2')
Write-Output "General info:"
Write-Output "Computer name   : $computerName"
Write-Output "Serial #        : $serialNumber"
Write-Output "Make            : $make"
Write-Output "Model           : $model"
Write-Output "BIOS version    : $biosVersion"
Write-Output "OS name         : $osName"
Write-Output "OS architecture : $osArchitecture"
Write-Output "OS build        : $osBuild"
Write-Output "OS LCU          : $osLCU"
Write-Output "OS locale       : $osLocale"
Write-Output "OS install date : $osInstallDate"
Write-Output "Boot time       : $bootTime"
Write-Output "Local time      : $localTime"
Write-Output "Up time         : $upTime"
Write-Output "Time zone       : $timeZone"
Write-Output "Free C: space   : $freeCSpace GB"

# Hotfixes
Write-Output ''
Write-Output 'Hotfixes:'
$hotfixes = Get-HotFix | Sort-Object -Property InstalledOn -Descending -ErrorAction SilentlyContinue
$hotfixes | ForEach-Object {
    if ($_.InstalledOn) {
        $dateInstalled = $_.InstalledOn.ToString($dateFormatShort)
    }
    else {
        $dateInstalled = 'NULL'
    }
    $kb = $_.HotFixID
    $type = $_.Description
    if ($_.InstalledBy) {
        $installedBy = $_.InstalledBy
    }
    else {
        $installedBy = 'NULL'
    }
    Write-Output "$dateInstalled - $kb - $type - $installedBy"
}

# Services
Write-Output ''
Write-Output 'Services:'
$services = 'wuauserv', 'BITS', 'cryptsvc'
$services | ForEach-Object {
    $serviceInfo = Get-Service $_
    $serviceName = $serviceInfo.Name
    $serviceStatus = $serviceInfo.Status
    $serviceStartType = $serviceInfo.StartType
    Write-Output "$serviceName - $serviceStatus - $serviceStartType"
}

# End transcript
Write-Output ''
Stop-Transcript