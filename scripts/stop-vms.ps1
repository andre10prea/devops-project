# stop-vms.ps1
# Shuts down the two lab VMs cleanly (like pressing the power button once),
# then waits until VirtualBox shows that they are off.

$vb = "C:\Program Files\Oracle\VirtualBox\VBoxManage.exe"
$names = @("ubuntu", "server1")

$running = & $vb list runningvms
foreach ($name in $names) {
    if ($running -match "`"$name`"") {
        Write-Host "Shutting down $name..."
        & $vb controlvm $name acpipowerbutton
    } else {
        Write-Host "$name is already off."
    }
}

# Wait until no lab VM is running (max 2 minutes)
$deadline = (Get-Date).AddMinutes(2)
do {
    Start-Sleep -Seconds 3
    $running = & $vb list runningvms
    $still = $names | Where-Object { $running -match "`"$_`"" }
} until (-not $still -or (Get-Date) -gt $deadline)

if ($still) { Write-Host "Still running after 2 minutes: $($still -join ', ')" }
else        { Write-Host "Both VMs are off." }
