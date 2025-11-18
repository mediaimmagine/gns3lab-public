# Start-GNS3.ps1
# Script to safely start GNS3 after checking and removing any lock files
# Usage: .\Start-GNS3.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  GNS3 Safe Start Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if GNS3 is already running
$gns3Running = Get-Process -Name "gns3","gns3server" -ErrorAction SilentlyContinue
if ($gns3Running) {
    Write-Host "⚠️  GNS3 is already running!" -ForegroundColor Yellow
    Write-Host "   Process IDs: $($gns3Running.Id -join ', ')" -ForegroundColor Yellow
    $response = Read-Host "   Do you want to continue anyway? (y/n)"
    if ($response -ne 'y' -and $response -ne 'Y') {
        Write-Host "   Exiting..." -ForegroundColor Yellow
        exit
    }
}

# Check if VMware Player is running
Write-Host "[1/5] Checking for VMware Player..." -ForegroundColor Yellow
$vmwareRunning = Get-Process -Name "vmplayer","vmware" -ErrorAction SilentlyContinue
if ($vmwareRunning) {
    Write-Host "   ⚠️  VMware Player is running!" -ForegroundColor Red
    Write-Host "   This may cause conflicts with GNS3." -ForegroundColor Red
    $response = Read-Host "   Do you want to close VMware Player? (y/n)"
    if ($response -eq 'y' -or $response -eq 'Y') {
        Write-Host "   Closing VMware Player..." -ForegroundColor Yellow
        Stop-Process -Name "vmplayer","vmware" -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 3
        Write-Host "   ✅ VMware Player closed" -ForegroundColor Green
    } else {
        Write-Host "   ⚠️  Continuing with VMware running (may cause issues)" -ForegroundColor Yellow
    }
} else {
    Write-Host "   ✅ VMware Player is not running" -ForegroundColor Green
}

# Check for GNS3 VM lock files
Write-Host "[2/5] Checking for GNS3 VM lock files..." -ForegroundColor Yellow
$vmPaths = @(
    "$env:USERPROFILE\Documents\Virtual Machines\GNS3 VM ESAME",
    "$env:USERPROFILE\Documents\Virtual Machines\GNS3 GENERICA"
)

$locksFound = $false
foreach ($vmPath in $vmPaths) {
    if (Test-Path $vmPath) {
        $locks = Get-ChildItem -Path $vmPath -Filter "*.lck" -Recurse -ErrorAction SilentlyContinue
        if ($locks) {
            $locksFound = $true
            Write-Host "   ⚠️  Found lock files in: $vmPath" -ForegroundColor Red
            foreach ($lock in $locks) {
                Write-Host "      - $($lock.FullName)" -ForegroundColor Yellow
            }
        }
    }
}

# Remove lock files if found
if ($locksFound) {
    Write-Host "[3/5] Removing lock files..." -ForegroundColor Yellow
    foreach ($vmPath in $vmPaths) {
        if (Test-Path $vmPath) {
            $locks = Get-ChildItem -Path $vmPath -Filter "*.lck" -Recurse -ErrorAction SilentlyContinue
            if ($locks) {
                try {
                    Remove-Item -Path "$vmPath\*.lck" -Recurse -Force -ErrorAction Stop
                    Write-Host "   ✅ Removed locks from: $(Split-Path $vmPath -Leaf)" -ForegroundColor Green
                } catch {
                    Write-Host "   ❌ Error removing locks: $_" -ForegroundColor Red
                }
            }
        }
    }
    Start-Sleep -Seconds 2
} else {
    Write-Host "   ✅ No lock files found" -ForegroundColor Green
}

# Check for any running GNS3 VM processes
Write-Host "[4/5] Checking for GNS3 VM processes..." -ForegroundColor Yellow
$vmxProcesses = Get-Process -Name "vmware-vmx" -ErrorAction SilentlyContinue | Where-Object {
    $_.Path -like "*GNS3*" -or $_.CommandLine -like "*GNS3*"
}
if ($vmxProcesses) {
    Write-Host "   ⚠️  Found GNS3 VM processes still running" -ForegroundColor Yellow
    $response = Read-Host "   Do you want to stop them? (y/n)"
    if ($response -eq 'y' -or $response -eq 'Y') {
        Stop-Process -Id $vmxProcesses.Id -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 2
        Write-Host "   ✅ GNS3 VM processes stopped" -ForegroundColor Green
    }
} else {
    Write-Host "   ✅ No GNS3 VM processes running" -ForegroundColor Green
}

# Start GNS3
Write-Host "[5/5] Starting GNS3..." -ForegroundColor Yellow
$gns3Path = "C:\Program Files\GNS3\gns3.exe"
if (Test-Path $gns3Path) {
    try {
        Start-Process -FilePath $gns3Path
        Write-Host "   ✅ GNS3 started successfully!" -ForegroundColor Green
        Write-Host ""
        Write-Host "   Waiting 5 seconds for GNS3 to initialize..." -ForegroundColor Yellow
        Start-Sleep -Seconds 5
        
        # Verify GNS3 started
        $gns3Check = Get-Process -Name "gns3" -ErrorAction SilentlyContinue
        if ($gns3Check) {
            Write-Host "   ✅ GNS3 is running (PID: $($gns3Check.Id))" -ForegroundColor Green
        } else {
            Write-Host "   ⚠️  GNS3 process not detected (may still be starting)" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "   ❌ Error starting GNS3: $_" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "   ❌ GNS3 not found at: $gns3Path" -ForegroundColor Red
    Write-Host "   Please check your GNS3 installation path" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  GNS3 Start Complete!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "You can now:" -ForegroundColor Green
Write-Host "  • Open your GNS3 project" -ForegroundColor White
Write-Host "  • Start your lab devices" -ForegroundColor White
Write-Host "  • Continue with your work" -ForegroundColor White
Write-Host ""






