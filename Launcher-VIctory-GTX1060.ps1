<#
.SYNOPSIS
  Launcher Pro Portable para VIctory-GTX1060-ES (Olas 1-9 / AVX2 + Same-GPU Optical-Flow Frame Gen 2x/3x).
  Detecta hardware (CPU/RAM/Pagefile/GPU/Driver) y lanza los presets con 1 tecla.
#>
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot

function Show-Header {
    Clear-Host
    Write-Host "============================================================================" -ForegroundColor Cyan
    Write-Host "   VIctory-GTX1060-ES  |  LAUNCHER PRO PORTABLE (OLAS 1-14 GOLD / 0 CRASHES)" -ForegroundColor Cyan
    Write-Host "============================================================================" -ForegroundColor Cyan
    try {
        $cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
        $os  = Get-CimInstance Win32_OperatingSystem
        $gpu = Get-CimInstance Win32_VideoController | Where-Object { $_.Name -notmatch 'Basic|Virtual' } | Select-Object -First 1
        $pf  = Get-CimInstance Win32_PageFileUsage -ErrorAction SilentlyContinue
        $ramTotalGB = [math]::Round($os.TotalVisibleMemorySize / 1MB, 1)
        $ramFreeGB  = [math]::Round($os.FreePhysicalMemory / 1MB, 1)
        $pfTotalGB  = if ($pf) { [math]::Round((($pf | Measure-Object AllocatedBaseSize -Sum).Sum) / 1024, 1) } else { 0 }
        Write-Host ("  CPU      : {0} ({1}C/{2}T)" -f $cpu.Name.Trim(), $cpu.NumberOfCores, $cpu.NumberOfLogicalProcessors) -ForegroundColor White
        Write-Host ("  GPU      : {0} (Driver {1})" -f $gpu.Name.Trim(), $gpu.DriverVersion) -ForegroundColor White
        Write-Host ("  RAM      : {0} GB libres de {1} GB | Pagefile: {2} GB" -f $ramFreeGB, $ramTotalGB, $pfTotalGB) -ForegroundColor Green
    } catch {}
    $bin = Join-Path $root 'target\release\victory.exe'
    if (Test-Path $bin) {
        $fi = Get-Item $bin
        Write-Host ("  Binario  : victory.exe ({0:N2} MB | {1:yyyy-MM-dd HH:mm})" -f ($fi.Length / 1MB), $fi.LastWriteTime) -ForegroundColor Green
    } else {
        Write-Host "  Binario  : [No compilado aun - usa opcion 7]" -ForegroundColor Yellow
    }
    Write-Host "----------------------------------------------------------------------------" -ForegroundColor DarkGray
    Write-Host "  Controles PC: ENTER = A (Player) | F2 = Capturar/Soltar Mouse | F3 = HUD" -ForegroundColor DarkYellow
    Write-Host "============================================================================" -ForegroundColor Cyan
}

while ($true) {
    Show-Header
    Write-Host ""
    Write-Host "  [1] Jugar ULTRA POTATO + FG 3x  (Verificado 32.6 FPS prom / 26.7 FPS 3D pesado)" -ForegroundColor Green
    Write-Host "  [2] Jugar ULTRA POTATO + FG 2x  (Menor latencia, Escala 0.40, CAS 0.25)" -ForegroundColor Green
    Write-Host "  [3] Jugar ULTRA POTATO 0.50+FG2 (Mas nitido - Escala 0.50 + FG 2x)" -ForegroundColor Cyan
    Write-Host "  [4] Jugar EQUILIBRADO + FG 2x   (Sombras 1024px, Escala 0.55 + Luz Dia/Noche)" -ForegroundColor Cyan
    Write-Host "  [5] Jugar NATIVO SIN FG         (FPS puros sin interpolacion, Escala 0.40)" -ForegroundColor Gray
    Write-Host "  [6] Jugar MODO 16 GB RAM + FG2x (Escala 0.40 + Guardia WDDM Shared y Commit)" -ForegroundColor Yellow
    Write-Host "  [7] Compilar victory.exe        (AVX2 Nativo + sccache)" -ForegroundColor Gray
    Write-Host "  [8] Precompilar Shaders         (Acelera carga inicial)" -ForegroundColor Gray
    Write-Host "  [0] Salir" -ForegroundColor DarkGray
    Write-Host ""
    $opt = (Read-Host "Elegi una opcion [1-8, 0]").Trim()
    switch ($opt) {
        '1' { & (Join-Path $root 'Jugar-GTX1060-UltraPotato.ps1') -Scale 0.4 -FrameGen 3; Read-Host "`nEnter para volver" }
        '2' { & (Join-Path $root 'Jugar-GTX1060-UltraPotato.ps1') -Scale 0.4 -FrameGen 2; Read-Host "`nEnter para volver" }
        '3' { & (Join-Path $root 'Jugar-GTX1060-UltraPotato.ps1') -Scale 0.5 -FrameGen 2; Read-Host "`nEnter para volver" }
        '4' { & (Join-Path $root 'Jugar-GTX1060-UltraPotato.ps1') -ConSombras -Scale 0.55 -FrameGen 2; Read-Host "`nEnter para volver" }
        '5' { & (Join-Path $root 'Jugar-GTX1060-UltraPotato.ps1') -Scale 0.4 -FrameGen 0; Read-Host "`nEnter para volver" }
        '6' { & (Join-Path $root 'Jugar-GTX1060-UltraPotato.ps1') -Ram16GB -Scale 0.4 -FrameGen 2; Read-Host "`nEnter para volver" }
        '7' { & (Join-Path $root 'scripts\Compilar-AVX2.ps1'); Read-Host "`nEnter para volver" }
        '8' { & (Join-Path $root 'Jugar-GTX1060-UltraPotato.ps1') -PrecompilarShaders; Read-Host "`nEnter para volver" }
        '0' { break }
    }
}
