# Whole inference build, from data to a tested board. Run from inference_build:
#   powershell -ExecutionPolicy Bypass -File scripts\run_all.ps1                 # everything (~1.5 h)
#   powershell -ExecutionPolicy Bypass -File scripts\run_all.ps1 -From hls       # skip training
# Steps: train -> export -> hls -> vivado -> firmware -> program -> replay
param([ValidateSet("train", "export", "hls", "vivado", "firmware", "program", "replay")][string]$From = "train",
      [string]$Tools = "C:\AMDDesignTools\2026.1")
$ErrorActionPreference = "Stop"
$ib = Split-Path -Parent $PSScriptRoot
$steps = "train", "export", "hls", "vivado", "firmware", "program", "replay"
$go = $false
function Run($name, [scriptblock]$body) {
    if ($name -eq $From) { $script:go = $true }
    if (-not $script:go) { return }
    Write-Host "==== $name ====" -ForegroundColor Cyan
    $t = Get-Date
    & $body
    if ($LASTEXITCODE -ne 0) { throw "$name failed (exit $LASTEXITCODE)" }
    Write-Host ("==== {0} done in {1:n0} s" -f $name, ((Get-Date) - $t).TotalSeconds) -ForegroundColor Cyan
}
New-Item -ItemType Directory -Force "$ib\results\logs" | Out-Null
Push-Location "$ib\python"
try {
    Run "train"  { python train.py *> "$ib\results\logs\train.log" }
    Run "export" { python export_hls.py }
    Run "hls" {
        New-Item -ItemType Directory -Force "$ib\hls\build" | Out-Null
        Push-Location "$ib\hls\build"
        $env:HLS_STEPS = "csim syn export"
        & "$Tools\Vitis\bin\vitis-run.bat" --mode hls --tcl "$ib\scripts\hls_cnn.tcl" *> "$ib\results\logs\hls_cnn.log"
        & "$Tools\Vitis\bin\vitis-run.bat" --mode hls --tcl "$ib\scripts\hls_snn.tcl" *> "$ib\results\logs\hls_snn.log"
        Pop-Location
        foreach ($m in "cnn", "snn") {
            if (-not (Select-String "$ib\results\logs\hls_$m.log" -Pattern "TEST PASSED" -Quiet)) { throw "HLS C-simulation of $m did not pass" }
        }
    }
    Run "vivado" {
        Push-Location $ib
        & "$Tools\Vivado\bin\vivado.bat" -mode batch -nojournal -log "$ib\results\logs\vivado.log" -source "$ib\scripts\build_vivado.tcl"
        Pop-Location
    }
    Run "firmware" {
        Push-Location $ib
        & "$Tools\Vitis\bin\vitis.bat" -s "$ib\scripts\build_firmware.py" *> "$ib\results\logs\firmware.log"
        Pop-Location
        if (-not (Test-Path "$ib\vitis_ws\inference_app\build\inference_app.elf")) { throw "firmware build failed, see results\logs\firmware.log" }
    }
    Run "program" {
        & "$Tools\Vitis\bin\xsdb.bat" "$ib\scripts\program_board.tcl" *> "$ib\results\logs\program.log"
        Get-Content "$ib\results\logs\program.log"
        if (-not (Select-String "$ib\results\logs\program.log" -Pattern "PROGRAMMED" -Quiet)) { throw "programming failed, see results\logs\program.log" }
    }
    Run "replay"  { Start-Sleep 2; python replay_test.py }
} finally { Pop-Location }
