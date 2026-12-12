# 🔬 Detalle Técnico de Optimizaciones (Olas 1 a 8)

Este documento registra cada cambio de código y ajuste de runtime verificado sobre **NVIDIA GeForce GTX 1060 6 GB (Pascal GP106)** + **Intel Core i5-8400 (6C/6T)** + **20 GB RAM** (y perfil **16 GB RAM + Pagefile**).

## 1. Arquitectura de las 8 Olas

### Ola 1 — Base Pascal 6 GB VRAM (`VIctory-LITE v4` sobre `GabeGTA6`)
- `crates/victory-formats/src/bcpack.rs`: corrección de rotación en descompresión BC7.
- `crates/victory-gpu/src/compose.rs`: nitidez CAS de 5 taps (`VICTORY_SHARPEN`) y elevación suave de sombras en planos oscuros (`VICTORY_SHADOW_LIFT`) únicamente sobre la capa 3D (nunca sobre el HUD).
- `crates/victory-gpu/src/pipeline/make.rs`: skip de `CopyForBVHUpdate` cuando `VICTORY_BVH_BUILDER=0`.
- `crates/victory-gpu/src/resource.rs` & `texture.rs`: límites independientes para texturas albedo (`VICTORY_TEXTURE_MAX_DIM=512`) y auxiliares (`VICTORY_TEXTURE_MAX_DIM_AUX=256`), más limpieza de render targets/UAVs huérfanos (`VICTORY_TARGET_SWEEP=1`).
- `crates/victory-gpu/src/pool.rs`: bloques de pool de `16 MiB` (`VICTORY_POOL_BLOCK_MB=16`) y liberación de spares al pasar del 92% de presupuesto VRAM.

### Ola 2 — Eliminación de tirones de 6 segundos (`Hydra` + `NVIDIA-Lite` + `RTX3060`)
- `crates/victory-gpu/src/pipeline.rs` & `pipeline/host.rs`: caché DXIL acotada (`VICTORY_DXIL_CACHE_MB=16`).
- `crates/victory-gpu/src/host/prelude_pool.rs`: reutilización de command lists de preludio (`VICTORY_PRELUDE_POOL=1`).
- `crates/victory-gpu/src/descriptor.rs` & `descriptor/host.rs`: sincronización fina (`VICTORY_SYNC_FINE=1`) y `VICTORY_KEEP_LIST_VIEWS=1`.
- `crates/victory-gpu/src/land.rs`: `VICTORY_LAND_SKIP=1` por defecto.
- `crates/victory-gpu/src/list/thin.rs`: tope `BACKS_MAX=64` para evitar retención ilimitada de listas cerradas.
- **Resultado medido:** peor espera de `MakeResident` reducida **50×** (`6,028.2 ms → 121.4 ms`).

### Ola 3 — AVX2 nativo + Streaming rápido (`Victory-4080Super` + `RTX3060`)
- Compilación nativa `-C target-cpu=native` (AVX2 + FMA + BMI2 + POPCNT).
- `crates/victory-gpu/src/draw.rs` & `list.rs`: `VICTORY_SKIP_IDLE_SYNCS=2`.
- `crates/victory-gpu/src/descriptor/host.rs`: prioridad a texturas parcialmente mostradas y despertar inmediato (`TextureQueue::wake()`), bajando la mediana de carga tras llegada a memoria de `<16,000 ms` a `<250 ms`.

### Ola 4 — Supervivencia en 16–20 GB RAM (`ScarlettPort @ 745d6f3`)
- `crates/victory-gpu/src/residency.rs`: estado `commit_tight()` con histéresis (activa >85% del límite de commit de Windows, desactiva <80%).
- `crates/victory-gpu/src/list.rs`: reduce el pool de host-lists inactivas de `512 → 32` bajo presión de commit (~350 MB menos de commit).
- `crates/victory-gpu/src/resource.rs`, `watch.rs` & `crates/victory-hle/src/modules/xmem.rs`: olvida entradas muertas de `PLACED_TEXTURES` al liberar/desmapear memoria (incluyendo `XMemFreeDefault` 32-bit).
- `crates/victory-gpu/src/shadow.rs`: `VICTORY_FREED_COPIES=drop` suelta copias sombra no referenciadas apenas el juego libera la memoria.
- **Resultado medido:** peor `MakeResident` bajó a **`61.7 ms`**; RAM del sistema bajó de `19.3 GiB` a **`17.3–18.4 GiB`**.

### Ola 5 — CPU 6 núcleos + GPU Pascal (`VIctory-Neo` + `Hydra` + Auditoría RAGE 9)
- `crates/victory-gpu/src/watch.rs`: `K32QueryWorkingSetEx` de 1 página (`VICTORY_PAGE_ASK=1`) en lugar de `VirtualQuery` sobre regiones de cientos de MB (**~6× menos CPU en write-faults**).
- `crates/victory-gpu/src/host.rs`: 32 colas por hilo en `RETIRED` y espera sin bloqueo global `wait_for_slots` (`VICTORY_DYNAMIC_WAIT=1`).
- `crates/victory-loader/src/engine.rs`: control de resolución de sombras (`VICTORY_LOW_SHADOWS=2` → `1024px`) y volumétricos (`VICTORY_LOW_VOLUMETRIC=1` → `128px`).
- **Aprovechamiento de GDDR5 libre:** al liberar VRAM en Olas 1–4 (`3.9 / 5.0 GiB`), subir `VICTORY_CARD_WINDOWS_MB` a `1024` movió geometría y constantes calientes del bus PCIe (~10 GB/s) a la GDDR5 de la GTX 1060 (192 GB/s), bajando `GPU ms` de `140–186 ms` a **`84.9–99.4 ms`**.
- **Skips quirúrgicos seguros (`VICTORY_SKIP_NAMES`):** recorte de casters de sombras (`CascadeShadows`, `ParaboloidShadows`, `PS_shadow_`), volumétricos 3D, SSR raymarched, espejos planares, charcos, bloom, DOF y `CS_ProjDecalReduceClassification` (149 barreras Wave64), manteniendo **intactos** `CS_ClearShadowMask`, `CS_GenerateShadowMasks`, `CS_DenoiseShadowMask`, `CS_ScreenProbes_TemporalResolve`, `CS_CacheScreenSpaceRadiance`, `CS_GatherRaymarchedLocalLights`, `CS_SSSResolve` y `Alpha`.

### Ola 6 — Barreras D3D12 acotadas, Zero-Alloc Draw y DirectStorage (`Hydra @ a7bfab0` + `victory-tapin @ 1dbb8f8` + `VIctory-NVIDIA`)
- `crates/victory-gpu/src/host.rs`: `VICTORY_WAIT_RESIDENT=textures` (de `trustno1 PR #654` / `victory-tapin r24`) mantiene las esperas síncronas `MakeResident` en bloques de texturas para evitar TDR pero las quita de buffers temporales/upload/shared/UAV (**~97% menos esperas de CPU** en los hilos de traducción), y añade `enhanced_barriers_supported()` (`D3D12_OPTIONS12`).
- `crates/victory-gpu/src/host/rec.rs`: deduplicación de barreras UAV consecutivas dentro del mismo lote (`VICTORY_JOIN_BARRIERS=1`) y emisión de `D3D12_GLOBAL_BARRIER` acotadas (`global_barrier`) con fallback automático a barrera UAV legacy.
- `crates/victory-gpu/src/list.rs` & `crates/victory-gpu/src/list/thin.rs`:
  - Decodificación exacta de `D3D12XBOX_SYNC_FLAGS` (`VICTORY_SCOPED_PIPELINE_SYNC=1`) en barreras globales por etapa/acceso (compute-only `0x100000`, shading-only `0x700000`, ICACHE no-op).
  - Parsing síncrono de `D3D12_BARRIER_GROUP` (`VICTORY_ENHANCED_BARRIERS=1`) omitiendo transiciones no-UAV/read-to-read y acotando barreras UAV de textura al recurso específico en lugar de frenar toda la GPU.
  - Adquisición perezosa de host command lists en `reset()` (`boxed_empty` + `recycle_unused`, `BACKS_MAX=256`), eliminando pares redundantes `Close`+`Reset` en cada envío.
- `crates/victory-gpu/src/draw.rs`: fast-paths zero-alloc por draw (`trustno1 PR #801`): `AddressHash` en `root_srv_slots`/`root_uav_slots` sin `Arc::clone`, `Few<u32, 16>` en stack con `dedup()` en `tables()`, `ReadyReader` empaquetado de 24 bytes en `FreshTable` y caché thread-local `'static` en `host_signature()` (sin mutex ni COM `AddRef/Release` por `ExecuteIndirect`).
- `crates/victory-gpu/src/pipeline/make.rs`: `VICTORY_SKIP_RT_TRACE=1` omite 8 shaders de ray-binning BVH (`ScreenProbes` / `IrradianceCache`) cuando no hay BVH builder, preservando `ScreenProbes_TemporalResolve`, `ResolveGBuffer` y formas `Voxels`/`Fallback`.
- `crates/victory-gpu/src/ambient.rs`: reducción paralela en `groupshared` de 64 hilos para `mean()` y `VICTORY_AMBIENT=constant:0.28` en el lanzador para pasillos oscuros claros.
- `crates/victory-hle/src/modules/dstorage.rs`: `VICTORY_DS_WORKERS` y `VICTORY_DS_PRIORITY=-1` para evitar que la descompresión de assets compita con los hilos de render en CPUs de 6 núcleos.

### Ola 7 — Protección estricta 6 GB VRAM y Estabilidad Visual (`Marvisak` + `VIctory-LITE` + auditoría VRAM)
- `crates/victory-gpu/src/pool.rs`: seguimiento exacto de `free_bytes` (`texture_room()`) y `texture_widest_free()`.
- `crates/victory-gpu/src/host.rs` & `resource.rs`: `VICTORY_RESIDENCY_PRIORITY=1` (`keep_high()` fijando RTs/depth/UAVs/card buffers a `D3D12_RESIDENCY_PRIORITY_HIGH`), guarda dura sobre presupuesto (`used >= budget && texture_widest_free() < 256 KiB`), `VICTORY_EVICT_FLOOR=8` (nunca desaloja texturas usadas en los últimos 8 frames) y `VICTORY_TEXTURE_OOM_RETRY=1` (reintento exponencial `500 ms → 8 s` en lugar de rechazo permanente).
- `crates/victory-gpu/src/draw.rs` & `descriptor/host.rs`: retiene slots de texturas en reintento OOM (`waits_for_memory`) y limpia huellas obsoletas `w.checked` en `later()` y `partly()`.
- `crates/victory-formats/src/bcpack.rs` & `crates/victory-hle/src/modules/dstorage.rs`: `VICTORY_BCPACK_FIXES=1` (3 fixes de decodificación BC7/rANS: `cd4402f405`, PR `#2648` y `#2649`).
- `crates/victory-hle/src/modules/xmem.rs`: `VICTORY_XMEM_USED=title` reporta el uso real del título en lugar de la inflación del proceso host.

### Ola 8 — Sin Freezes NVIDIA, Best-Fit VRAM, WDDM Shared Guard y Per-Pipeline Wakeup (`foxhound` + `VIctory-LITE v5.2` + `VIctory-Neo` + `VIctory-SandBar`)
- `crates/victory-gpu/src/pipeline/make.rs` (`readmet3xt-lab/foxhound @ effe3e38` + `VIctory-LITE ac6bdc76`): reemplaza el `DONE` global por `Completion` (condvar por pipeline) eliminando el *thundering herd* entre hilos de grabación en CPUs de 6 núcleos, y evalúa `VICTORY_SKIP_PIPELINES` al inicio de `left_out()`.
- `crates/victory-gpu/src/residency.rs`, `host.rs` & `host/prelude_pool.rs` (`VIctory-LITE v5.2 bd392f0f` + `90dc8e0f`):
  - Guardia de memoria WDDM compartida (`SHARED_PRESSURED` al 80% / `SHARED_CRITICAL` al 88% con histéresis 72%/82%).
  - `emergency_reclaim()` + `bury_lag=0` en presión crítica + reintento automático tras `E_OUTOFMEMORY` en `make_prelude()`, grabación de `prelude()`, `upload_buffer()` y `shared_buffer()`.
  - `Slot::Owned(OnceLock<Prelude>)` no pegajoso ante fallos transitorios de OOM.
- `crates/victory-gpu/src/host.rs` (`KyleS98/VIctory-Neo @ 9230ed46`): desactiva por defecto el trabajo de shaders en segundo plano de D3D12 en GPUs NVIDIA (`VICTORY_D3D12_BACKGROUND=0`), eliminando congelamientos de 1–38 s en `NvMemMapStoragex.dll`.
- `crates/victory-gpu/src/list.rs` (`KyleS98/VIctory-Neo @ d533ce6d`): `uav_barrier_twins()` sincroniza **ambos** recursos gemelos (`twin_resource` + `twin_plane_resource`) en barreras UAV de depth-stencil (corrige parches oscuros en las paredes de la prisión).
- `crates/victory-gpu/src/pool.rs` (`SandBar-developer/VIctory-SandBar @ 33132469`): asignador best-fit `VICTORY_POOL_TIGHTEST=1` (`Ranges::take_by`) para minimizar fragmentación en 6 GB VRAM.
- `scripts/rt_off_hashes.txt` (`VIctory-LITE v5 @ be4eeeb8`): +48 hashes verificados (`bvh_skinning`, decal defrag, heat-haze y 4 RT light-probes → **1,082 hashes totales**).
- **Lanzadores GTX 1060**: `VICTORY_ENHANCED_BARRIERS=0` unificado en todos los presets (evita crash `CrossQueueBarrier` `rcx=0` en GTX 1060), más luz dinámica Día/Noche/Celular en modo Equilibrado (`VICTORY_AMBIENT=1.0`, `VICTORY_SHADOW_LIFT=0.6`).

## 2. Regresiones medidas y descartadas (lecciones aprendidas)
- **`VICTORY_CARD_BUFFERS_MIN_KB=64` + `VICTORY_WINDOW_KB=1024` + `VICTORY_KEEP_FREED=0` + `VICTORY_RIPE_BLOCKS=0`:** en benchmark real de 485 s dispararon `MakeResident` de `14,000` llamadas (`61.7 ms` máx.) a `91,400` llamadas (`6,201 ms` máx.). Descartados; el punto dulce en GTX 1060 es `MIN_KB=256`, ventanas de `4096 KB` y `commit_tight()` dinámico.
- **Saltear `CS_GenerateShadowMasks` / `CS_ScreenProbes_TemporalResolve` / `PS_AlphaPrepass`:** provoca manchas verdes/negras en personajes y paredes. **Nunca** se saltean en este fork.
- **`VICTORY_RENDER_SCALE=0.3` + `MipDrop=3` (`256/128`) y `VICTORY_XMEM_USED=title` + `VICTORY_BCPACK_FIXES=1`:** en pruebas en vivo (A/B/C/D/E sobre GTX 1060 6 GB) disparaban el crash `0xc0000005` en `title+0x28e3ef1` (`read 0x8`, `rcx=0`, `Unsignaled CrossQueueBarrier`) al cargar el mundo (`3m 10s – 3m 27s`, 2 de 2 corridas). Quitando `VICTORY_XMEM_USED=title` / `VICTORY_BCPACK_FIXES=1` y fijando **`Scale >= 0.40` + `MipDrop 2` (`512/256`)**, el Port superó **420 segundos continuos (7 minutos completos) en vivo con 0 crashes y 0 errores**.
