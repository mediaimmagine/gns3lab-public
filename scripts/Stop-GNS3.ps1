# Stop-GNS3.ps1
# Script to safely stop GNS3 and release all locks
# Usage: .\Stop-GNS3.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  GNS3 Safe Stop Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if GNS3 is running
Write-Host "[1/4] Checking for running GNS3 processes..." -ForegroundColor Yellow
$gns3Processes = Get-Process -Name "gns3","gns3server" -ErrorAction SilentlyContinue
if (-not $gns3Processes) {
    Write-Host "   ℹ️  GNS3 is not running" -ForegroundColor Cyan
} else {
    Write-Host "   ✅ Found GNS3 processes:" -ForegroundColor Green
    foreach ($proc in $gns3Processes) {
        Write-Host "      - $($proc.ProcessName) (PID: $($proc.Id))" -ForegroundColor White
    }
}

# Check for GNS3 VM processes
Write-Host "[2/4] Checking for GNS3 VM processes..." -ForegroundColor Yellow
$vmxProcesses = Get-Process -Name "vmware-vmx" -ErrorAction SilentlyContinue
$gns3vmProcesses = @()
if ($vmxProcesses) {
    foreach ($proc in $vmxProcesses) {
        try {
            $cmdLine = (Get-CimInstance Win32_Process -Filter "ProcessId = $($proc.Id)").CommandLine
            if ($cmdLine -like "*GNS3*" -or $cmdLine -like "*GNS3*") {
                $gns3vmProcesses += $proc
                Write-Host "   ✅ Found GNS3 VM process (PID: $($proc.Id))" -ForegroundColor Green
            }
        } catch {
            # If we can't check command line, check path
            if ($proc.Path -like "*GNS3*") {
                $gns3vmProcesses += $proc
                Write-Host "   ✅ Found GNS3 VM process (PID: $($proc.Id))" -ForegroundColor Green
            }
        }
    }
}
if ($gns3vmProcesses.Count -eq 0) {
    Write-Host "   ℹ️  No GNS3 VM processes found" -ForegroundColor Cyan
}

# Stop GNS3 processes gracefully
if ($gns3Processes) {
    Write-Host "[3/4] Stopping GNS3 processes..." -ForegroundColor Yellow
    foreach ($proc in $gns3Processes) {
        try {
            Write-Host "   Stopping $($proc.ProcessName) (PID: $($proc.Id))..." -ForegroundColor White
            # Try graceful shutdown first
            $proc.CloseMainWindow() | Out-Null
            Start-Sleep -Seconds 2
            
            # Check if still running
            $stillRunning = Get-Process -Id $proc.Id -ErrorAction SilentlyContinue
            if ($stillRunning) {
                Write-Host "   Force stopping $($proc.ProcessName)..." -ForegroundColor Yellow
                Stop-Process -Id $proc.Id -Force -ErrorAction Stop
            }
            Write-Host "   ✅ $($proc.ProcessName) stopped" -ForegroundColor Green
        } catch {
            Write-Host "   ❌ Error stopping $($proc.ProcessName): $_" -ForegroundColor Red
        }
    }
} else {
    Write-Host "[3/4] No GNS3 processes to stop" -ForegroundColor Cyan
}

# Stop GNS3 VM processes
if ($gns3vmProcesses.Count -gt 0) {
    Write-Host "   Stopping GNS3 VM processes..." -ForegroundColor Yellow
    foreach ($proc in $gns3vmProcesses) {
        try {
            Write-Host "   Stopping GNS3 VM (PID: $($proc.Id))..." -ForegroundColor White
            Stop-Process -Id $proc.Id -Force -ErrorAction Stop
            Write-Host "   ✅ GNS3 VM stopped" -ForegroundColor Green
        } catch {
            Write-Host "   ❌ Error stopping GNS3 VM: $_" -ForegroundColor Red
        }
    }
}

# Wait for processes to fully terminate
Write-Host "   Waiting for processes to terminate..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

# Remove lock files
Write-Host "[4/4] Removing lock files..." -ForegroundColor Yellow
$vmPaths = @(
    "$env:USERPROFILE\Documents\Virtual Machines\GNS3 VM ESAME",
    "$env:USERPROFILE\Documents\Virtual Machines\GNS3 GENERICA"
)

$locksRemoved = $false
foreach ($vmPath in $vmPaths) {
    if (Test-Path $vmPath) {
        $locks = Get-ChildItem -Path $vmPath -Filter "*.lck" -Recurse -ErrorAction SilentlyContinue
        if ($locks) {
            try {
                Remove-Item -Path "$vmPath\*.lck" -Recurse -Force -ErrorAction Stop
                Write-Host "   ✅ Removed locks from: $(Split-Path $vmPath -Leaf)" -ForegroundColor Green
                $locksRemoved = $true
            } catch {
                Write-Host "   ⚠️  Could not remove some locks from: $(Split-Path $vmPath -Leaf)" -ForegroundColor Yellow
                Write-Host "      Error: $_" -ForegroundColor Yellow
            }
        }
    }
}

if (-not $locksRemoved) {
    Write-Host "   ℹ️  No lock files found" -ForegroundColor Cyan
}

# Final verification
Write-Host ""
Write-Host "Verifying shutdown..." -ForegroundColor Yellow
Start-Sleep -Seconds 2

$stillRunning = Get-Process -Name "gns3","gns3server" -ErrorAction SilentlyContinue
if ($stillRunning) {
    Write-Host "   ⚠️  Warning: Some GNS3 processes may still be running:" -ForegroundColor Yellow
    foreach ($proc in $stillRunning) {
        Write-Host "      - $($proc.ProcessName) (PID: $($proc.Id))" -ForegroundColor Yellow
    }
    Write-Host "   You may need to close GNS3 manually" -ForegroundColor Yellow
} else {
    Write-Host "   ✅ All GNS3 processes stopped" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  GNS3 Stop Complete!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "GNS3 has been safely stopped and locks released." -ForegroundColor Green
Write-Host "You can now:" -ForegroundColor Green
Write-Host "  • Open VMware Player if needed" -ForegroundColor White
Write-Host "  • Restart GNS3 when ready" -ForegroundColor White
Write-Host ""






