# start-vms.ps1
# Starts the two lab VMs without a window, waits until SSH works,
# then opens one Windows Terminal tab for each VM.

$vb = "C:\Program Files\Oracle\VirtualBox\VBoxManage.exe"

# Each VM: VirtualBox name and the SSH alias from ~/.ssh/config
$vms = @(
    @{ Name = "ubuntu";  Alias = "devvm"   },
    @{ Name = "server1"; Alias = "server1" }
)

# 1. Start the VMs that are not running yet
$running = & $vb list runningvms
foreach ($vm in $vms) {
    if ($running -match "`"$($vm.Name)`"") {
        Write-Host "$($vm.Name) is already running."
    } else {
        Write-Host "Starting $($vm.Name)..."
        & $vb startvm $vm.Name --type headless | Out-Null
    }
}

# 2. Wait until an SSH login works (max 3 minutes for each VM)
foreach ($vm in $vms) {
    Write-Host -NoNewline "Waiting for SSH on $($vm.Alias)"
    $deadline = (Get-Date).AddMinutes(3)
    do {
        ssh -o BatchMode=yes -o ConnectTimeout=5 $vm.Alias exit 2>$null
        $ok = ($LASTEXITCODE -eq 0)
        if (-not $ok) { Write-Host -NoNewline "."; Start-Sleep -Seconds 3 }
    } until ($ok -or (Get-Date) -gt $deadline)

    if ($ok) { Write-Host " ready." }
    else     { Write-Host " NOT ready after 3 minutes. Open the VM window to see why." }
}

# 3. Open one terminal tab for each VM
if (Get-Command wt.exe -ErrorAction SilentlyContinue) {
    wt.exe new-tab --title devvm ssh devvm `; new-tab --title server1 ssh server1
} else {
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "ssh devvm"
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "ssh server1"
}
