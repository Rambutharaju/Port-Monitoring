<#
================================================================================
Script Name  : Port Monitoring Script
Author       : Ramanjaneyulu Butharaju
Description  : 
    This PowerShell script continuously monitors the status of specified TCP 
    ports on a list of servers. It checks whether each port is OPEN or CLOSED 
    using Test-NetConnection and displays the results in a color-coded format.

Features     :
    - Monitors multiple servers and ports
    - Real-time status display (OPEN/CLOSED)
    - Auto-refresh at defined intervals
    - Clean console output for easy readability

Usage        :
    - Update the $Servers and $Ports arrays as needed
    - Modify $Interval to control refresh frequency
    - Run the script in PowerShell

================================================================================
#>

# Servers
$Servers = @("10.10.10.1","10.10.10.2","10.10.10.3")

# Ports
$Ports = @(515,5559,555,5012,5029)

# Interval in seconds
$Interval = 30

while ($true) {

    Clear-Host
    Write-Host "Port Monitoring Started - $(Get-Date)" -ForegroundColor Cyan
    Write-Host "-------------------------------------------"

    foreach ($Server in $Servers) {
        foreach ($Port in $Ports) {

            $Test = Test-NetConnection -ComputerName $Server -Port $Port -WarningAction SilentlyContinue

            if ($Test.TcpTestSucceeded) {
                Write-Host "$Server : Port $Port = OPEN" -ForegroundColor Green
            }
            else {
                Write-Host "$Server : Port $Port = CLOSED" -ForegroundColor Red
            }
        }
    }

    Write-Host "`nNext check in $Interval seconds..." -ForegroundColor Yellow
    Start-Sleep -Seconds $Interval
}