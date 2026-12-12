<#
.SYNOPSIS
  Lanzador Ultra Potato (GTX 1060 6 GB / GTX 1660 / 16 GB RAM) para VIctory-GTX1060-ES (Olas 1-9 + Optical-Flow FG 2x/3x).
.EXAMPLE
  .\Jugar-GTX1060-UltraPotato.ps1
  .\Jugar-GTX1060-UltraPotato.ps1 -FrameGen 2
  .\Jugar-GTX1060-UltraPotato.ps1 -FrameGen 0
  .\Jugar-GTX1060-UltraPotato.ps1 -Ram16GB
  .\Jugar-GTX1060-UltraPotato.ps1 -ConSombras -Scale 0.55 -FrameGen 2
  .\Jugar-GTX1060-UltraPotato.ps1 -PrecompilarShaders
#>
param(
    [string]$Exe,
    [double]$Scale = 0.4,
    [int]$FrameGen = 3,
    [ValidateSet('low', 'medium', 'keep')]
    [string]$GameSettings = 'low',
    [switch]$Ram16GB,
    [switch]$ConSombras,
    [switch]$SinHud,
    [switch]$PrecompilarShaders
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$cfgFile = Join-Path $root '.game-path.txt'

function Resolve-GameExe([string]$InputPath) {
    if ($InputPath) {
        $clean = $InputPath.Trim().Trim('"')
        if (Test-Path (Join-Path $clean 'game_scarlett_master.exe')) {
            return (Join-Path $clean 'game_scarlett_master.exe')
        }
        if (Test-Path $clean) { return $clean }
    }
    if (Test-Path $cfgFile) {
        $saved = (Get-Content $cfgFile -Raw).Trim().Trim('"')
        if ($saved -and (Test-Path $saved)) { return $saved }
    }
    if ($env:VICTORY_GAME_DIR -and (Test-Path (Join-Path $env:VICTORY_GAME_DIR 'game_scarlett_master.exe'))) {
        return (Join-Path $env:VICTORY_GAME_DIR 'game_scarlett_master.exe')
    }
    Write-Host ""
    Write-Host "=================================================================" -ForegroundColor Cyan
    Write-Host "  VIctory-GTX1060-ES  |  Modo Ultra Potato (Olas 1-8 / 6 GB VRAM)" -ForegroundColor Cyan
    Write-Host "=================================================================" -ForegroundColor Cyan
    Write-Host "Arrastra la carpeta de tu copia (o el archivo game_scarlett_master.exe) y presiona Enter:"
    $ans = (Read-Host "Ruta del juego").Trim().Trim('"')
    if (Test-Path (Join-Path $ans 'game_scarlett_master.exe')) {
        $ans = Join-Path $ans 'game_scarlett_master.exe'
    }
    if (-not (Test-Path $ans)) {
        throw "No se encontro game_scarlett_master.exe en '$ans'."
    }
    Set-Content -Path $cfgFile -Value $ans -Encoding UTF8
    return $ans
}

$gameExe = Resolve-GameExe $Exe
$victoryBin = Join-Path $root 'target\release\victory.exe'
if (-not (Test-Path $victoryBin)) {
    Write-Host "[!] No se encontro target\release\victory.exe. Compilando primero con scripts\Compilar-AVX2.ps1..." -ForegroundColor Yellow
    & (Join-Path $root 'scripts\Compilar-AVX2.ps1')
}

# Limpiar cualquier proceso previo para liberar VRAM/RAM
Get-Process -Name 'victory*' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue

# Carpetas locales portables (fuera del repo si el usuario no definio VICTORY_CACHE_DIR)
$store = Join-Path (Split-Path $root) 'victory-gtx1060-data'
if (-not $env:VICTORY_CACHE_DIR) { $env:VICTORY_CACHE_DIR = Join-Path $store 'cache' }
if (-not $env:VICTORY_DATA_DIR)  { $env:VICTORY_DATA_DIR  = Join-Path $store 'data' }
New-Item -ItemType Directory -Force -Path $env:VICTORY_CACHE_DIR, $env:VICTORY_DATA_DIR | Out-Null

# Ola 9-11 Gold: aplicar settings.xml Low/Medium desde .original (sin mutar texLodScale_* para 0 TEX LAYOUT)
$gsLevel = if ($ConSombras -and $GameSettings -eq 'low') { 'medium' } else { $GameSettings }
if ($gsLevel -ne 'keep' -and (Test-Path $env:VICTORY_DATA_DIR)) {
    $gsVals = if ($gsLevel -eq 'low') {
        @{ lodScale='0.350000'; grassLod='0.150000'; smallCullThreshold='3.000000'; vehicleLodBias='1.000000'; decorationResolutionShift='1'; maxTexUpgradesPerFrame='3'; ssroSampleCount='1'; rtDynamicShadows='false'; shadowParticleShadows='false'; waterReflectionResX='256'; waterReflectionResY='256'; waterReflectionSSR='false'; manualMipBias='0.000000'; motionBlur='false'; vSync='0'; frameRateLimit='60' }
    } else {
        @{ lodScale='0.650000'; grassLod='0.400000'; smallCullThreshold='2.000000'; vehicleLodBias='0.500000'; decorationResolutionShift='1'; maxTexUpgradesPerFrame='3'; ssroSampleCount='1'; rtDynamicShadows='false'; shadowParticleShadows='false'; waterReflectionResX='256'; waterReflectionResY='256'; waterReflectionSSR='false'; manualMipBias='-0.500000'; motionBlur='false'; vSync='0'; frameRateLimit='60' }
    }
    Get-ChildItem $env:VICTORY_DATA_DIR -Directory -ErrorAction SilentlyContinue |
        ForEach-Object { Join-Path $_.FullName 'storage\settings\settings.xml' } |
        Where-Object { Test-Path $_ } | ForEach-Object {
            $orig = "$_.original"
            if (-not (Test-Path $orig)) { Copy-Item -Path $_ -Destination $orig -Force }
            $txt = Get-Content $orig -Raw
            foreach ($k in $gsVals.Keys) {
                $txt = [regex]::Replace($txt, "<$k\s+value=`"[^`"]*`"\s*/>", "<$k value=`"$($gsVals[$k])`" />")
            }
            $txt = [regex]::Replace($txt, '(?s)<uiResolution>\s*<width\s+value="[^"]*"\s*/>\s*<height\s+value="[^"]*"\s*/>\s*</uiResolution>', "<uiResolution>`r`n      <width value=`"1280`" />`r`n      <height value=`"720`" />`r`n    </uiResolution>")
            [System.IO.File]::WriteAllText($_, $txt, [System.Text.UTF8Encoding]::new($false))
        }
}

$rtPotatoPath = Join-Path $root 'scripts\rt_off_potato_hashes.txt'
$rtPath = if ((-not $ConSombras) -and (Test-Path $rtPotatoPath)) { $rtPotatoPath } else { Join-Path $root 'scripts\rt_off_hashes.txt' }
$rt = if (Test-Path $rtPath) { (Get-Content $rtPath -Raw).Trim() } else { 'none' }

# Skips quirurgicos verificados (NUNCA tocan ShadowMasks, ScreenProbes, LocalLights, SSS, Alpha, Bloom ni ProjDecal)
$skips = @(
    'MirrorReflection','PuddleDetect','TrailmapDeform','RTDistantShadow',
    'CS_CloudMap','CS_CloudDensityField','CS_MotionBlurDownSample','PS_LensDistortion','CS_ApplyAeroWakesToWindField',
    'CS_TransmissionVolumetrics','CS_ResolveVolumetrics','CS_RayMiss_Volumetrics','CS_WorldSpaceFogVolumeClusters','CS_FogVolumeMixer','PS_FogBlur',
    'CS_RayPrePass_Opaque_SSR','CS_RayPrePass_Alpha_SSR','CS_RayPrePass_Water_SSR','CS_ResolveScreenSpace_GBufferSSR',
    'CS_DOF2TileClassification','CS_ClassifyWeatheringTiles','CS_GenerateWeatheringIndirectArgs'
)
if (-not $ConSombras) {
    $skips += @(
        'CascadeShadows','ParaboloidShadows','PS_shadow_',
        'VS_Cable_LocalShadow','PS_SmhLocalShadow','CS_RTShadowTrace32','CS_RaytraceShadows',
        'CS_TraceShadowRays','CS_LaserLightShadowRaytracing','CS_DensityShadowMap'
    )
}

# Deteccion automatica de hilos segun nucleos del CPU
$cores = [Environment]::ProcessorCount
$thinThreads = if ($cores -le 6) { '4' } elseif ($cores -le 8) { '5' } else { '6' }
$dsWorkers   = if ($cores -le 6) { '4' } elseif ($cores -le 8) { '6' } else { '8' }

$more = @{
    VICTORY_NO_WATCHDOG          = '1'
    VICTORY_THIN_THREADS         = $thinThreads
    VICTORY_JOIN_PARTS           = '4'
    VICTORY_LAND_THREADS         = '2'
    VICTORY_HELPER_PRIORITY      = '1'
    VICTORY_DS_WORKERS           = $dsWorkers
    VICTORY_DS_PRIORITY          = '-1'

    # Olas 1-11 Gold: barreras y syncs 100% estrictos en Pascal GTX 1060 (0 crashes / 0 nvlddmkm en 15+ min)
    VICTORY_WAIT_RESIDENT        = 'textures'
    VICTORY_JOIN_BARRIERS        = '0'
    # GTX 1060: Enhanced barriers apagadas para evitar crash CrossQueueBarrier (rcx=0)
    VICTORY_ENHANCED_BARRIERS    = '0'
    VICTORY_SCOPED_PIPELINE_SYNC = '0'
    VICTORY_D3D12_BACKGROUND     = '0'
    VICTORY_POOL_TIGHTEST        = '0'
    VICTORY_RESIDENCY            = '1'
    VICTORY_FILL_TITLE           = '1'
    VICTORY_PLACED_ORDER         = '0'
    VICTORY_MESH_OUT_MB          = '128'
    VICTORY_TITLE_HIGHEST        = '-1'
    VICTORY_PLACED_NORMAL        = '1'
    VICTORY_SKIP_RT_TRACE        = '1'
    VICTORY_BVH_INPUT_SKIP       = '1'
    VICTORY_BVH_COPY             = '0'
    VICTORY_CARD_AWAKE           = '0'
    VICTORY_CARD_COMPARE_EVERY   = '30'
    VICTORY_CARD_TOUCHED         = '1'
    VICTORY_TEARING              = '1'
    VICTORY_SAMPLER_ORDER        = '1'
    VICTORY_SYNC_FINE            = '1'
    VICTORY_LAND_SKIP            = '1'
    VICTORY_PRELUDE_POOL         = '0'
    VICTORY_KEEP_LIST_VIEWS      = '0'
    VICTORY_SKIP_IDLE_SYNCS      = '0'
    VICTORY_DYNAMIC_WAIT         = '1'
    VICTORY_PAGE_ASK             = '1'
    VICTORY_TEXTURE_SAMPLE       = '0'
    VICTORY_COPY_DEST_FIX        = '1'
    VICTORY_PLACED_SEEN          = '1'
    VICTORY_VIEWS_SHARDED        = '1'
    VICTORY_SHADOW_SHARDED       = '1'
    VICTORY_KEEP_REF_LOCAL       = '1'
    VICTORY_FLIGHT_PACE          = '0'
    VICTORY_LOW_WINDOW_MB        = '256'
    VICTORY_OCCLUSION_FAR        = '0'
    VICTORY_PLACED_BY_VIEW       = '0'
    VICTORY_SNAPSHOT_UAV_TABLES  = '0'
    VICTORY_PORT_CONSTANTS       = '0'
    VICTORY_PORT_GUARD           = '0'
    VICTORY_COPY_BESIDE          = '0'
    VICTORY_STORE_BESIDE         = '0'
    VICTORY_WIDE_MERGE           = '1'
    VICTORY_DXIL_CACHE_MB        = '16'
    VICTORY_LOW_SHADOWS          = '2'
    VICTORY_LOW_VOLUMETRIC       = '1'
    VICTORY_MAX_ANISO            = '2'
    VICTORY_SHARPEN              = '0.25'
    VICTORY_SHADOW_LIFT          = if ($ConSombras) { '0.5' } else { '0.45' }
    VICTORY_AMBIENT              = '0.9'
    VICTORY_AMBIENT_AIR          = '0'
    VICTORY_PANEL_POS            = 'top-right'
    VICTORY_SKIP_NAMES           = ($skips -join ',')

    # Memoria 6 GB VRAM + 16-20 GB RAM (Ola 15 Smooth Gold: LATE_WAIT=0 + RELAY=0 + DEFER_LIVE_SLOTS=0 + MIN_KB=64)
    VICTORY_TEXTURE_NO_WAIT      = '0'
    VICTORY_LATE_WAIT            = '0'
    VICTORY_RELAY                = '0'
    VICTORY_DEFER_LIVE_SLOTS     = '0'
    VICTORY_BURY_LAG             = '64'
    VICTORY_D3D12_DRED           = '0'
    VICTORY_RELAY_COPY           = '0'
    VICTORY_CARD_STEPS           = '0'
    VICTORY_TEXTURE_ROOM_PERCENT = '78'
    VICTORY_CARD_ROOM_FOR_TARGETS_MB = '384'
    VICTORY_RESIDENCY_PRIORITY   = '1'
    VICTORY_RESIDENCY_LIMITED    = '1'
    VICTORY_TEXTURE_OOM_RETRY    = '1'
    VICTORY_EVICT_FLOOR          = '600'
    VICTORY_BCPACK_FIXES         = '0'
    VICTORY_FREED_COPIES         = 'drop'
    VICTORY_CARD_CPU_HEAP        = '0'
    VICTORY_CARD_BUFFERS_MIN_KB  = '64'
    VICTORY_CARD_BUFFERS_MB      = if ($Ram16GB) { '768' } else { '1024' }
    VICTORY_CARD_WINDOWS_MB      = if ($Ram16GB) { '448' } else { '640' }
    VICTORY_TEXTURE_MAX          = if ($ConSombras) { '1024' } else { '512' }
    VICTORY_TEXTURE_MAX_DIM      = '0'
    VICTORY_TEXTURE_MAX_DIM_AUX  = '0'
    VICTORY_TEXTURE_PRESSURE_CAP = '0'
    VICTORY_TEXTURE_CATCHUP      = '0'
    VICTORY_TEXTURE_STAGE_MB     = '8'
    VICTORY_TEXTURE_STAGE_MS     = '1'
    VICTORY_EARLY_TEXTURES_MS    = '2'
    VICTORY_PIPELINE_WAIT_MS     = '1'
    VICTORY_TARGET_SWEEP         = '0'
    VICTORY_POOL_BLOCK_MB        = '16'
    VICTORY_WC_NO_BACK           = '1'
    VICTORY_WC_NO_BACK_MIN_KB    = '1024'
    VICTORY_SEND_SPARE_MB        = if ($Ram16GB) { '16' } else { '32' }
    VICTORY_SNAPSHOT_POOL_MB     = if ($Ram16GB) { '64' } else { '128' }
    VICTORY_WINDOW_IDLE_MS       = if ($Ram16GB) { '20000' } else { '45000' }
    VICTORY_SWEEP_ASYNC          = '0'
    VICTORY_BURY_ASYNC           = '0'
    VICTORY_TABLE_MEMO           = '1'
    VICTORY_XMEM_SECTION_KB      = '20000-21000'
    VICTORY_AUTO_A               = '300'
    VICTORY_LOG                  = 'error'
    VICTORY_SKIP_PIPELINES       = $rt
}

if ($FrameGen -ge 2) {
    $more['VICTORY_IGPU_FG']          = "$FrameGen"
    $more['VICTORY_IGPU_FG_SAME_GPU'] = '1'
    $more['VICTORY_IGPU_FG_FLOW']     = '1'
    $more['VICTORY_IGPU_FG_FAST_PX']  = '220'
}

if ($Ram16GB) {
    $more['VICTORY_RESIDENCY_LIMITED'] = '1'
    Write-Host "[16 GB RAM] Perfil agresivo de commit/RAM activado (recomendado Pagefile 24-32 GB en SSD)." -ForegroundColor Yellow
}

$mipDrop = if ($ConSombras) { 1 } else { 2 }

if ($PrecompilarShaders) {
    $gameDir = Split-Path $gameExe
    Write-Host "Precompilando shaders de $gameDir en $env:VICTORY_CACHE_DIR ..." -ForegroundColor Cyan
    & (Join-Path $root 'scripts\play-1060.ps1') -Shaders @($gameDir) -Build release -Scale $Scale -MipDrop $mipDrop -More $more
    return
}

$hudSwitch = -not $SinHud
& (Join-Path $root 'scripts\play-1060.ps1') `
    -Exe $gameExe -Build release -Scale $Scale -MipDrop $mipDrop -Hud:$hudSwitch -Kbm `
    -More $more
