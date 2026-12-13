<div align="center">

# 🥔🚀 VIctory-GTX1060-ES — **Modo ULTRA POTATO + v2.5 Vanguard Pascal (PascalVODKA v0.8.1 + AURA)**
### Resucitando una **GTX 1060 6 GB de 2016 (10 años de antigüedad)**, GTX 1660 / RTX 2060 y **16–20 GB de RAM**

[![Licencia: GPL-3.0](https://img.shields.io/badge/Licencia-GPL--3.0--or--later-blue.svg)](LICENSE)
[![v2.5: PascalVODKA 0.8.1 + Vanguard](https://img.shields.io/badge/v2.5-PascalVODKA%200.8.1%20%2B%20Vanguard%20%F0%9F%94%A5-brightgreen.svg)](pascalvodka-aura/README.md)
[![Modo: ULTRA POTATO](https://img.shields.io/badge/Legacy-VIctory%20Ola%2015d%20Smooth%20Gold%20%F0%9F%A5%94-yellow.svg)](#-inicio-rápido-en-3-pasos)
[![Rust](https://img.shields.io/badge/Rust-AVX2%20Nativo-orange.svg)](#-inicio-rápido-en-3-pasos)
[![GTX 1060 6GB](https://img.shields.io/badge/Verificado-GTX%201060%206GB%20%7C%202560x1080%20%7C%20Cero%20Ghosting%20TAAU%20%7C%20NVMe-brightgreen.svg)](#benchmarks-reales-verificados)

> **🔥 NOVEDAD 13 DE DICIEMBRE 2026 — `v2.5 Vanguard Pascal (PascalVODKA v0.8.1 + Noche Clara + Colores Naturales + Anti-Ghosting TAAU/MVFG 2x + Streaming NVMe)` ([ver carpeta `pascalvodka-aura/`](pascalvodka-aura/README.md)):**
> Rebase completo sobre **PascalVODKA v0.8.1** (`38f857f`) + nuevo parche **`04-vanguard-hdd-nvme-streaming.patch`** (`LARP_DSTORAGE_CACHE_ALL=1` para acelerar discos mecánicos con caché SSD NVMe) + calibración visual verificada en capturas `2560×1080` reales de mundo abierto (Cayos de Leonida):
> - **Noche 100% jugable y colores naturales (`ambient-live.txt` + `LARP_AMBIENT_SPECULAR_BOUND=1`)**: sube el piso lunar de `0.05` a **`night=0.28`** (5.6× más visibilidad nocturna con SSAO en pliegues), baja `neutral` de `2.0 → 1.2` para recuperar colores ricos/naturales sin puntos blancos, activa `knee=2.2` para que el día nunca se queme, reduce el rezago de luz (`calm=0.95 → 0.70`) y mantiene reflejos limpios en interiores y rutas (`raymiss=1` + `AF 8×`).
> - **Adiós al ghosting**: perfil principal con **`MVFG 2×` (`LARP_FG_TURN_RESET=4°`)** (**~60% menos ghosting** que 3×) + nuevo perfil dedicado **`Jugar-PascalVODKA-2560x1080-CeroGhosting-Nativo.cmd`** usando el **TAAU nativo de Rockstar (`v0.8.1`, `LARP_UPSCALER=off` + `LARP_RENDER_SCALE=0.50`)** sin Frame Generation (**0% ghosting de FG, 0% smearing FSR, `23.3–31.5 ms` GPU en mundo abierto**).
> - **Streaming rápido sin pop-in**: `LARP_DYN_LOD=18,24,0.78,0.98`, `LARP_INFLATE_CACHE_MB=512`, `LARP_DSTORAGE_WORKERS=6`, `LARP_IN_WORLD_PIPELINE_WORKERS=3`, `LARP_PRELOAD_NO_DEPTH=drawn` + soporte NVMe nativo (`1,182 MB` de mundo abierto cargados en 15 s) y caché opcional HDD→NVMe (`04-vanguard-hdd-nvme-streaming.patch`).
> - Incluye todas las mejoras de **v2.4 / v2.3**: `meshemu` `00422be9` asíncrono sin congelamientos, GI Temporal Entrelazado + SSAO Adaptativo + SFU Pascal (`03-vanguard`), gobernador adaptativo de sombras solares (`auto`), fix definitivo de cámara/mouse (`02-mouselook`), `pace.rs` + `DYN_LOD` Full-Props (`01-aura`).
>
> **Una GPU de hace 10 años —sin Mesh Shaders, sin Ray Tracing, sin DLSS y con apenas 6 GB de VRAM— contra el juego más exigente de la generación.**
> Este repositorio conserva la rama completa de **VIctory-GTX1060-ES (Ola 15d Smooth Gold)** en la raíz y suma la nueva edición **`pascalvodka-aura/`** lista para 1-clic.

> 🇬🇧 **English TL;DR — v2.5 Vanguard Pascal (PascalVODKA v0.8.1 + Night/Color/Anti-Ghosting Overhaul + NVMe Streaming) & Legacy ULTRA POTATO Edition for 2016 Pascal GPUs:** Open-source **GPL-3.0** project for **NVIDIA GTX 1060 6 GB** (no HW Mesh Shaders, no RT, no DLSS) and **16–20 GB RAM** PCs. Rebased on **[PascalVODKA v0.8.1](https://github.com/CheatoOfficial/pascalvodka)** (`38f857f`) with 4 cleanly-applying patches (`01-aura`, `02-mouselook`, `03-vanguard` temporal GI + adaptive SSAO + adaptive sun shadows, and `04-vanguard-hdd-nvme-streaming` optional ZLIB/Plain HDD→NVMe cache). Visually verified on live `2560×1080` open-world captures on a GTX 1060 6 GB + i5-8400: clear playable nights (`night=0.28`), rich natural colors (`neutral=1.2`, `knee=2.2`, `calm=0.70`), clean reflections (`raymiss=1`, `LARP_AMBIENT_SPECULAR_BOUND=1`, `AF 8x`), reduced-ghosting `MVFG 2x` (`TURN_RESET=4°`) plus a brand-new **Zero-Ghosting Native Rockstar TAAU (`LARP_UPSCALER=off` + `LARP_RENDER_SCALE=0.50`, `23.3–31.5 ms` GPU)** profile, `0` crashes, `0` TDRs. Bring your own Xbox Series dump.

</div>

---

## 🎬 Demo Real en Vivo (GTX 1060 6 GB · Modo ULTRA POTATO)

<div align="center">

![Gameplay en vivo GTX 1060 6 GB Modo Ultra Potato](docs/demo-gtx1060-ultrapotato.gif)

*Clip real sin cortes ni edición (`00:47–01:05`), recortado de grabación en vivo en una **GTX 1060 6 GB (2016) + Core i5-8400** caminando e interactuando en la prisión (**6–10 FPS reales**, **~2,550 draw calls/frame**, **0 crashes**).*

</div>

---

## 📸 Capturas Reales en Vivo (GTX 1060 6 GB + Core i5-8400)

Todas las capturas fueron tomadas **en tiempo real** en una **NVIDIA GeForce GTX 1060 6 GB (Pascal GP106)** + **Intel Core i5-8400 (6C/6T)** con el HUD de telemetría nativo activado (sin trucos, sin edición, sin fakes):

| Gameplay en celda — **8.4 FPS · GPU 99.4 ms · VRAM 4.3/5.0 GiB** | Celda interactiva limpia — **5.9 FPS · 0 manchas · KBM nativo** |
| :---: | :---: |
| ![Gameplay GTX 1060 8.4 FPS](docs/screenshots/01-prision-8fps-gtx1060.jpg) | ![Celda limpia GTX 1060](docs/screenshots/02-prision-celda-limpia.jpg) |

| Avance al pasillo de la prisión — **6.0 FPS · GPU 109.1 ms · 0 crashes** |
| :---: |
| ![Pasillo prisión guardia GTX 1060](docs/screenshots/03-pasillo-prision-guardia.jpg) |

---

## 📊 Benchmarks Reales Verificados

Medidos en hardware real (**GTX 1060 6 GB GDDR5, Driver 560.94 + Intel Core i5-8400 + NVMe SSD + Windows 11**, perfil Series S `1280×720`):

| Métrica | `GabeGTA6` Stock | **VIctory Olas 1–5 (Nativo)** | **VIctory Ola 15d Smooth Gold (FG 3×)** | **🔥 v2.0 PascalVODKA v0.7.5 + AURA (MVFG 3×)** |
| :--- | :---: | :---: | :---: | :---: |
| **FPS en pantalla (mundo 3D)** | 1.8 – 2.2 FPS | 6.0 – 8.4 FPS | 23.6 – 24.5 FPS | **~60 FPS** *(MVFG 3×, `dlssfg_ms = 0.6 ms`)* |
| **FPS base reales (sin FG)** | 1.8 – 2.2 FPS | 6.0 – 8.4 FPS | 6.5 – 7.1 FPS | **21.7 – 28.0 FPS** *(22.9 FPS @ 3,651 draws)* |
| **Frametime base (ms/frame)** | 450 – 550 ms | 119 – 166 ms | 141 – 157 ms | **36.3 – 46.0 ms** *(CPU prep: `6.5–8.8 ms`)* |
| **Draw calls / frame (3D)** | 5,500 – 8,057 | 1,406 – 3,010 | ~2,400 – 3,031 | **1,410 – 3,651 draws** *(0 corner drops)* |
| **Uso de RAM (`WorkingSet`)** | 19.3 – 28.0 GiB | 17.3 – 18.4 GiB | ~12 – 18 GiB | **7.4 – 7.8 GB** *(Private `13.8 GB`)* |
| **Iluminación nocturna / interior** | Caras negras | Limpia | Piso anti-negro | **`with_miss_form=5` + `ambient-live` (0 fallos)** |
| **Estabilidad (sesiones 420–453 s)** | TDR / OOM | 0 crashes | 0 crashes / 0 TDR | **0 crashes / 0 TDR (`nvlddmkm = 0`)** |

> **Honestidad técnica total:** Incluso en `v2.0 PascalVODKA + AURA`, la **GTX 1060 6 GB (2016)** corre en **~22–28 FPS base reales** (subidos a **60 FPS fluidos con MVFG 3×** a `1280×720` con FSR 0.67 y `LARP_DYN_LOD`). La primera carga desde HDD SATA sigue tardando unos minutos y el caché de shaders se compila una sola vez; después arranca estable con **0 crashes**, **7.6 GB de RAM** y controles nativos de teclado+mouse PC. En **GTX 1660 / RTX 2060 / 3060** el mismo stack escala todavía más alto.

---

## ⚙️ Requisitos del Sistema

### Mínimo probado (Perfil **Ultra Potato** — incluido)
- **GPU:** NVIDIA **GTX 1060 6 GB** (Pascal GP106) o superior (**GTX 1660 / 1660 Ti / RTX 2060 / 3050 / 3060**).
  - *Nota:* En GTX 1060 (sin Mesh Shaders ni `SV_Barycentrics` por hardware), los mesh shaders se emulan por compute + baricéntricas emuladas automáticamente.
- **CPU:** Procesador x86-64 con **AVX2** (probado en **Intel Core i5-8400** 6C/6T).
- **RAM:** **16 GB DDR4** *(obligatorio configurar archivo de paginación / Pagefile de **24–32 GB** en un SSD NVMe/SATA)* o **20–32 GB** recomendados.
- **Sistema Operativo:** Windows 11 22H2+ (nativo) o Windows 10 22H2 *(requiere copiar `D3D12Core.dll` del DirectX 12 Agility SDK en `target\release\D3D12\`)*.
- **Copia propia del juego:** Tu propio dump legal de Xbox Series (`game_scarlett_master.exe` y sus `.rpf`). **Este repositorio NO incluye ningún archivo del juego.**

---

## ⚡ Inicio Rápido en 3 Pasos

### 1. Clonar y compilar en AVX2 nativo
Necesitás [Rust](https://rustup.rs/) (toolchain MSVC x64) y las Build Tools de Visual Studio C++.

```powershell
git clone https://github.com/Lanza17/VIctory-GTX1060-ES.git
cd VIctory-GTX1060-ES
powershell -ExecutionPolicy Bypass -File .\scripts\Compilar-AVX2.ps1
```
*(El script detecta automáticamente tu CPU con `-C target-cpu=native` para activar AVX2/FMA/BMI2 y usa `sccache` si lo tenés instalado.)*

### 2. *(Solo si tenés 16 GB de RAM)* Configurá el Pagefile en tu SSD
En PCs con **16 GB de RAM**, Windows necesita archivo de paginación en SSD para que el commit del juego (~25–27 GB) nunca tire error `OOM`:
- `Panel de Control → Sistema → Configuración avanzada → Rendimiento → Memoria virtual → Tamaño personalizado en tu SSD: Inicial 24576 MB / Máximo 32768 MB`.
- Cerrá Chrome/Brave/Discord antes de abrir el juego para liberar 1.5–2 GB extra de RAM física.

### 3. Doble clic para jugar (con Teclado + Mouse estilo GTA V)
- **Máximo rendimiento (GTX 1060 6 GB / 16 GB RAM):** doble clic en **`Jugar-GTX1060-UltraPotato.cmd`**
  - Te pedirá una sola vez la ruta de tu `game_scarlett_master.exe` (podés arrastrar la carpeta y apretar Enter) y la guarda en `.game-path.txt` (ignorado por git).
  - Incluye modo **Sin Sombras quirúrgico**, escala `0.4` con nitidez CAS (`0.25`), `VICTORY_AMBIENT=constant:0.15` para interiores claros, teclado y mouse estilo PC (`F2` o `` ` `` traba la cámara, `F3` oculta/muestra el HUD).
- **Más nitidez con sombras (GTX 1660 / RTX 2060 / 6–8 GB):** doble clic en **`Jugar-GTX1060-Equilibrado.cmd`** (escala `0.55`, sombras 1024px, texturas 1024px).

#### Opciones útiles desde PowerShell
```powershell
# Perfil especial 16 GB RAM (reduce aún más presión de commit)
.\Jugar-GTX1060-UltraPotato.ps1 -Ram16GB

# Ultra Potato pero manteniendo sombras activas (1024px)
.\Jugar-GTX1060-UltraPotato.ps1 -ConSombras

# Precompilar todos los shaders de tu copia antes de jugar (recomendado la primera vez)
.\Jugar-GTX1060-UltraPotato.ps1 -PrecompilarShaders
```

---

## 🛠️ Qué trae adentro este build (Ingeniería de Olas 1 a 8)

El detalle técnico completo archivo por archivo está en [docs/OPTIMIZACIONES.md](docs/OPTIMIZACIONES.md). Resumen de las 8 olas integradas:

1. **Ola 1 — Supervivencia en 6 GB VRAM (`VIctory-LITE v4` + Pascal):**
   - Fix de rotación BC7 (`bcpack.rs`), cap inteligente de texturas (`512px` albedo / `256px` auxiliares), bloques de pool de `16 MiB` para evitar fragmentación de VRAM, barrido de render targets muertos (`VICTORY_TARGET_SWEEP=1`), skip de `CopyForBVHUpdate` sin BVH builder y nitidez CAS en compositor (`compose.rs`).
2. **Ola 2 — Fin de los congelamientos de 6 segundos (`VIctory-Hydra` + `NVIDIA-Lite` + `RTX3060`):**
   - Caché DXIL acotada (`16 MiB`), pool de preludes reutilizables (`prelude_pool.rs`), sincronización fina de descriptores (`VICTORY_SYNC_FINE=1`), `VICTORY_LAND_SKIP=1`, `VICTORY_KEEP_LIST_VIEWS=1` y limpieza de buffers indirectos gigantes. Bajó el peor freeze de `MakeResident` de **`6,028 ms → 121 ms`**.
3. **Ola 3 — Compilación AVX2 nativa + streaming 64× más rápido (`Victory-4080Super` + `RTX3060`):**
   - `-C target-cpu=native` (AVX2 + FMA + BMI2), `VICTORY_SKIP_IDLE_SYNCS=2`, prioridad de texturas parcialmente visibles y despertar inmediato de cola (`TextureQueue::wake()`), más punto dulce `VICTORY_CARD_BUFFERS_MIN_KB=256`.
4. **Ola 4 — Control de RAM/Commit para 16 GB (`ScarlettPort @ 745d6f3`):**
   - Detector `commit_tight()` (>85% commit de Windows): recorta el pool de host-lists inactivas de `512 → 32` (~350 MB menos de commit), olvida al instante texturas colocadas cuya memoria se liberó (`PLACED_TEXTURES` + `XMemFreeDefault` 32-bit) y `VICTORY_FREED_COPIES=drop`. Peor `MakeResident` bajado a **`61.7 ms`**.
5. **Ola 5 — Desbloqueo de CPU 6 núcleos + Recorte quirúrgico de GPU (`VIctory-Neo` + `Hydra` + RAGE 9):**
   - `K32QueryWorkingSetEx` de 1 sola página en `watch.rs` (**6× menos tiempo de CPU** en write-faults vs `VirtualQuery`), **32 colas por hilo** para objetos retirados en `host.rs`, espera sin bloqueo global para descriptor slots (`VICTORY_DYNAMIC_WAIT=1`), movimiento de ventanas de geometría desde PCIe hacia la VRAM libre (`VICTORY_CARD_WINDOWS_MB=1024`) y skips quirúrgicos seguros (casters de sombras, volumétricos 3D, SSR, bloom y `CS_ProjDecalReduceClassification` de 149 barreras) sin romper nunca `CS_GenerateShadowMasks`, `ScreenProbes` ni `Alpha`.
6. **Ola 6 — Barreras D3D12 acotadas, Zero-Alloc Draw & `-97%` esperas `MakeResident` (`Hydra @ a7bfab0` + `victory-tapin @ 1dbb8f8` + `VIctory-NVIDIA`):**
   - **`VICTORY_WAIT_RESIDENT=textures`** (`host.rs`): deja las esperas síncronas `MakeResident` solo en bloques de texturas (protección anti-TDR intacta) y las saca de buffers temporales/upload/UAV (**~97% menos esperas de CPU** en los hilos de traducción).
   - **Barreras Enhanced + `PipelineSync` acotado + deduplicación UAV** (`list.rs`, `list/thin.rs`, `host/rec.rs`): parsea `D3D12_BARRIER_GROUP` y `D3D12XBOX_SYNC_FLAGS` para eliminar stalls globales innecesarios, deduplica barreras UAV consecutivas y recicla command lists del pool de forma perezosa (sin pares redundantes `Close`+`Reset`).
   - **Fast-paths zero-alloc por draw** (`draw.rs`): `AddressHash` en `root_srv_slots`/`root_uav_slots` sin `Arc::clone` en aciertos, `Few<u32, 16>` en stack en lugar de `Vec` en `tables()`, `ReadyReader` compacto de 24 B en caché L1 y caché TLS `'static` en `host_signature()` (cero locks ni COM `AddRef/Release` por `ExecuteIndirect`).
   - **DirectStorage con prioridad baja (`VICTORY_DS_PRIORITY=-1`, `VICTORY_DS_WORKERS=4`)**, reducción paralela 64-hilos en `ambient.rs` (`constant:0.28` para pasillos claros) y **`VICTORY_SKIP_RT_TRACE=1`** para saltar ray-binning BVH inútil en Pascal sin tocar `ScreenProbes_TemporalResolve`.
7. **Ola 7 — Protección 6 GB VRAM y Estabilidad Visual (`Marvisak` + `VIctory-LITE`):**
   - `VICTORY_RESIDENCY_PRIORITY=1` (fija RTs/depth/UAVs con prioridad `HIGH`), guarda dura sobre presupuesto VRAM, `VICTORY_EVICT_FLOOR=8`, reintento OOM exponencial (`VICTORY_TEXTURE_OOM_RETRY=1`), 3 fixes de decodificación BC7/rANS (`VICTORY_BCPACK_FIXES=1`) y `VICTORY_XMEM_USED=title`.
8. **Ola 8 — Cero Freezes NVIDIA, Best-Fit VRAM, WDDM Shared Guard y Per-Pipeline Wakeup (`foxhound` + `VIctory-LITE v5.2` + `VIctory-Neo` + `VIctory-SandBar`):**
   - **Per-pipeline `Completion` condvar** (`pipeline/make.rs`, `foxhound`): elimina el *thundering herd* en CPUs de 6 núcleos.
   - **Sin freezes de 1–38 s en NVIDIA** (`host.rs`, `VIctory-Neo`): `VICTORY_D3D12_BACKGROUND=0` por defecto en NVIDIA (`NvMemMapStoragex.dll`), más barreras UAV en ambos gemelos depth-stencil (`twin_resource` + `twin_plane_resource`) corrigiendo parches oscuros en paredes.
   - **Guardia WDDM Shared (80%/88%) + `emergency_reclaim()` + Prelude no pegajoso** (`residency.rs`, `host.rs`, `prelude_pool.rs`, `VIctory-LITE v5.2`) y asignador **best-fit VRAM** (`VICTORY_POOL_TIGHTEST=1`, `VIctory-SandBar`).
   - **1,082 hashes RT/BVH verificados** (+48 de `VIctory-LITE v5`), `VICTORY_ENHANCED_BARRIERS=0` unificado para evitar crashes `CrossQueueBarrier` en Pascal y nuevo **Launcher Pro Interactivo** (`Launcher-VIctory-GTX1060.cmd`).

---

## 🤝 Créditos y Comunidad Open-Source

Este repositorio se apoya en el trabajo extraordinario de toda la comunidad de ingeniería inversa de VIctory (se mantiene el historial de git y las atribuciones originales):

- **[Marvisak/VIctory](https://github.com/Marvisak/VIctory)** — Proyecto base (loader, HLE, D3D12 y traductor de shaders).
- **[GabrieelDuart/GabeGTA6](https://github.com/GabrieelDuart/GabeGTA6)** — Base GTX 1060 Pascal con emulación de baricéntricas, mesh-as-compute y reuso de buffers de vistas.
- **[vix0e0e/VIctory-LITE](https://github.com/vix0e0e/VIctory-LITE)** — Optimizaciones de 4–6 GB VRAM, fix BC7, CAS sharpen y gestión de pools.
- **[ToLIManl/VIctory-Hydra](https://github.com/ToLIManl/VIctory-Hydra)** — Parches de motor RAGE 9 (`engine.rs`), `prelude_pool` y `VICTORY_DYNAMIC_WAIT`.
- **[ZigZagBoi1/ScarlettPort](https://github.com/ZigZagBoi1/ScarlettPort)** — Control de `commit_tight`, olvido de `PLACED_TEXTURES` y `FREED_COPIES=drop`.
- **[KyleS98/VIctory-Neo](https://github.com/KyleS98/VIctory-Neo)** — Write-faults de 1 página (`K32QueryWorkingSetEx`), 32 colas de retiro y análisis de `CS_ProjDecalReduceClassification`.
- **[Dipuuu111/VIctory-NVIDIA-Lite](https://github.com/Dipuuu111/VIctory-NVIDIA-Lite)**, **[HypeLobbiesHD/VIctory-RTX3060](https://github.com/HypeLobbiesHD/VIctory-RTX3060)**, **[jzvgrow-dot/Victory-4080Super](https://github.com/jzvgrow-dot/Victory-4080Super)**, **[trustno1-coder/VIctory-NVIDIA](https://github.com/trustno1-coder/VIctory-NVIDIA)** y **[Belobug/VIctory-Belobug-AMD](https://github.com/Belobug/VIctory-Belobug-AMD)**.

---

## ⚖️ Aviso Legal y Licencia

- Distribuido bajo licencia **[GNU General Public License v3.0 o posterior (GPL-3.0-or-later)](LICENSE)**.
- Este proyecto **no contiene, distribuye ni enlaza** archivos con derechos de autor de Rockstar Games, Take-Two Interactive ni Microsoft.
- Para usarlo debés aportar tu propia copia legítima. Todo el código aquí es una capa experimental de compatibilidad con fines educativos y de preservación/investigación técnica.
