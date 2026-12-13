# PascalVODKA v0.8.1 + AURA — **Vanguard Pascal v2.6** (Carga Rápida `-32%`, Noche Clara, Colores Naturales, Anti-Ghosting TAAU/MVFG 2x & Streaming NVMe) — GTX 1060 6 GB

Integración optimizada para **NVIDIA GeForce GTX 1060 6 GB** (arquitectura Pascal, sin Mesh Shaders ni Ray Tracing por hardware) que combina:

1. **[PascalVODKA v0.8.1](https://github.com/CheatoOfficial/pascalvodka)** (rebase completo sobre **VODKA v0.7.0**, commit `38f857f`):
   - **Escala de render con TAAU nativo de Rockstar (`LARP_UPSCALER=off` + `LARP_RENDER_SCALE=0.50`)**: upscaler temporal nativo a `1280×540 → 2560×1080` sin *smearing* de FSR y sin *ghosting* de Frame Generation (perfil **`Jugar-PascalVODKA-2560x1080-CeroGhosting-Nativo.cmd`**).
   - **Texturas 1–2 niveles de mip más nítidas con FSR (`05a8d6d` + `b4840e9`)**, nubes 3D restauradas (`#4123`), bloques compactos de **`32 MiB`** en GPUs de 6 GB (`−91.5%` descartes de texturas), proxy **`d3d12.dll` (`meshemu` `00422be9` "sans gels")** con compilación asíncrona de mesh shaders sin congelamientos, sombras limpias en 32 lanes (`#6164`) y guardados en segundo plano.
2. **Parches portados de [AURA (`nogueiraaaabb/aura` v1.0.3)](https://github.com/nogueiraaaabb/aura)** (`01-aura-pacing-and-dyn-lod.patch` + `pace.rs`, rebased sobre `v0.8.1`, 100% open-source):
   - **`pace.rs` (`LARP_PACE_FPS` + `LARP_EVEN_PACING=1`)** + **`LARP_DYN_LOD` Full-Props (`apply_lod_scale_only`)** (`0.78–0.98` para eliminar pop-in al conducir rápido sin ocultar nunca mesas ni muebles) + **`Fix-NVIDIA-ShaderHeap-ADMIN.cmd`** (`1024 MiB`).
3. **Fix definitivo de cámara / mouse (`02-mouselook-no-freeze.patch`, rebased sobre `v0.8.1`)**:
   - Extiende `MINIGAME_LOCK_US` (`250 ms → 2.0 s`), hace auto-recuperable el hilo `vodka-raw-mouse` y limpia `LOOK_LOCKED_BY_BLOCK` al recapturar el cursor (`F6` / `Alt+Tab`) para que la cámara nunca se trabe.
4. **🚀 Vanguard Pascal v2.5.1 + v2.6 Fast-Load (`03-vanguard-adaptive-shadows-temporal-gi.patch` + `04-vanguard-hdd-nvme-streaming.patch` + `05-vanguard-fast-load-and-stability.patch`, rebased sobre `v0.8.1`)**:
   - **⚡ Overhaul de Carga Rápida y Ultra-Estabilidad `v2.6` (`05-vanguard-fast-load-and-stability.patch`)**:
     - **Precarga Selectiva de Shaders Compute (`LARP_LAZY_COMPUTE=1` + `dispatched-compute.txt`)**: GTA VI crea `2,677` pipelines compute al iniciar, pero solo despacha **`~870` (`32%`)** en toda la sesión (menú + carga + mundo abierto). A partir de la segunda ejecución, `v2.6` precarga únicamente los compute realmente despachados (+ `cull` y `ambient`), evitando **`~1,800` PSOs compute inutilizados** y reduciendo el arranque al Menú de **`78.3 s → 26.3 s` (`3.0×` más rápido)** y el uso de memoria del driver (**−97% menos movimientos VRAM: `moved: 998 → 32`, `no_room: 412 → 65`**).
     - **6 Núcleos Activos hasta Mundo Cargado (`leaves()` + `bulk_building()` en `make.rs`)**: corrige el cierre prematuro de los workers *burst* al entrar al Menú Principal antes de cargar el guardado; ahora los 6 núcleos duermen a `0%` CPU en el menú y despiertan a prioridad `NORMAL` apenas comienza `frame_render_phases_create`, cerrándose limpiamente al entrar al mundo 3D (`WORLD_LOADED=true`).
     - **Fin del thrashing de `shed_dxil()` durante la carga (`34× → 0×`)**: evita 34 escaneos completos de la tabla de shaders y miles de relecturas síncronas de DXIL en mitad de la carga; realiza 1 solo *shed* limpio al finalizar cada fase masiva (`355 MB` liberados).
     - **`warm-manifest-v1.bin` activo también en modo lazy + `RUNTIME_ONLY` ampliado (`manifest.rs`)**: carga `3,949` entradas en `43 ms` y evita invalidar el manifest al cambiar entre launchers (`Ultrawide MVFG` ↔ `CeroGhosting Nativo`) o ajustar `LARP_SHARPENING` / `LARP_AMBIENT_*` / `LARP_FG_*`.
     - **`LARP_DRIVER_CACHE_TRIM=0` en launchers**: elimina 5 escaneos completos del espacio virtual (`563–872 ms` cada uno) que encontraban `0 views` en drivers NVIDIA `560.94` (`PerDriverVersion\DXCache`).
   - **Overhaul de Iluminación Nocturna, Colores Naturales y Reflejos Limpios (`ambient-live.txt` + `LARP_AMBIENT_SPECULAR_BOUND=1`)**:
     - **`night=0.28`** (**5.6× más piso lunar** con SSAO), **`neutral=1.2`** (colores ricos sin tinte gris ni puntos blancos), **`raymiss=1` + `specular=0.14` + `air=1.5` + `LARP_AMBIENT_SPECULAR_ALPHA=0` + `LARP_AMBIENT_SPECULAR_BOUND=1`** (sin manchas violetas ni ruido blanco en rutas húmedas), **`ambient=4.0` + `knee=1.5` + `most=6.5` + `calm=0.70`**.
   - **Overhaul Anti-Ghosting**:
     - Perfil principal **`MVFG 2x`** (`LARP_FG_TURN_RESET=4`) (~60% menos ghosting que MVFG 3x) + perfil **`Jugar-PascalVODKA-2560x1080-CeroGhosting-Nativo.cmd`** con **TAAU nativo de Rockstar (`v0.8.1`)** (**0% ghosting FG**).
   - **Streaming Anti-Pop-In (`04-vanguard-hdd-nvme-streaming.patch`)**:
     - Caché opcional HDD → NVMe (`LARP_DSTORAGE_CACHE_ALL=1`) + perfil NVMe directo (`LARP_INFLATE_CACHE_MB=512`, `LARP_DSTORAGE_WORKERS=6`, `LARP_DYN_LOD=18,24,0.78,0.98`, recomendado `anisotropicFiltering=8`, `maxTexUpgradesPerFrame=12`, `vSync=0` en `settings.xml`).
   - **GI Rápido Sin Bandas (90 filas completas + dedup Miss/Resolve) + SSAO Adaptativo por Distancia + SFU Pascal (`LARP_AMBIENT_TEMPORAL=1`)** + **Gobernador Adaptativo de Cascadas Solares (`LARP_SKIP_SHADOW_MESH=auto`)** + **`LARP_EXP_AMBIENT_CLEAN=1`**.

---

## Rendimiento y Tiempos de Carga Reales Verificados (GTX 1060 6 GB + Core i5-8400 · `2560×1080` NVMe)

### Comparativa de Tiempos de Carga (`v2.5.1` → `v2.6`)

| Fase (arranque en caliente sobre guardado en Cayos de Leonida) | `v2.5.1` (Audit #73) | **`v2.6` Fast-Load (Run #3)** | Mejora real |
| :--- | :---: | :---: | :---: |
| **Arranque → Cola de startup vacía** | `78.3 s` (`3,826` PSOs) | **`26.3 s`** (`1,001` PSOs) | **`−52.0 s` (`3.0×` más rápido)** |
| **Arranque → Menú Principal (`11 draws`)** | `80.6 s` | **`48.5 s`** | **`−32.1 s` (`−40%`)** |
| **Render Phases → Mundo 3D (NVMe)** | `47.4 s` | **`21.8 s`** | **`−25.6 s` (`2.2×` más rápido)** |
| **TOTAL Arranque → Jugando en el Mundo 3D** | `218.0 s` (`3m 38s`) | **`147.9 s` (`2m 28s`)** | **`−70.1 s` (`−32%` total)** |
| **Presión VRAM en mundo abierto (`moved` / `no_room`)** | `998` / `412` (`6,633` PSOs) | **`32` / `65` (`4,878` PSOs)** | **`−97%` moves · `−84%` no_room** |

### Rendimiento En Vivo en Mundo Abierto (`2560×1080` 21:9)

| Perfil / Prueba en vivo (`2560×1080` 21:9) | Tiempo GPU / FPS Base | En pantalla / Ghosting | Streaming & Estabilidad |
| :--- | :---: | :---: | :--- |
| **🔥 v2.6 Fast-Load `FSR 0.46 + MVFG 2x` (Run #3, Cayos NVMe)** | **`15.3 – 24.9 ms` GPU (`~40–65 FPS` GPU)** | **~55–60 FPS** · **~60% menos ghosting** (`TURN_RESET=4°`) | **`147.9 s` total · `0` drops · `0` crashes · `0` TDR** |
| **🔥 v2.5/v2.6 TAAU Nativo `0.50` — Cero Ghosting (Cayos NVMe)** | **`23.3 – 31.5 ms` GPU (`~32–43 FPS` GPU)** | **0% ghosting FG · 0% smearing FSR** (imagen cristalina) | **`0` drops · `0` crashes · `0` TDR** |
| Prueba descartada: `FSR 3.1.6 Optical Flow FG 2x` (GTX 1060) | `56.9 – 97.6 ms` GPU (`9.2 FPS`) | `106 MB` VRAM extra + cuello FP16 en Pascal | **Descartado en GTX 1060** (usar `MVFG 2x` o `TAAU Nativo`) |

---

## Instalación rápida (sin archivos del juego ni cachés incluidos)

1. Descargá **[PascalVODKA v0.8.1 Releases](https://github.com/CheatoOfficial/pascalvodka/releases)** (`vodka-win64.zip`, con `d3d12.dll` `meshemu` `00422be9`).
2. Descargá los 4 archivos de **AMD FidelityFX SDK (`fsr\`)** o ejecutá `scripts\get-runtimes.ps1`.
3. Renombrá `meshemu\skip.txt` a `meshemu\skip.txt.off` para que no se omita ningún *mesh shader*.
4. *(Recomendado — `v0.8.1 Vanguard Pascal v2.6`)*:
   - Cloná `https://github.com/CheatoOfficial/pascalvodka` (tag `v0.8.1` / commit `38f857f`).
   - Copiá `patches\pace.rs` a `crates\larp-gpu\src\pace.rs` y aplicá los 5 parches en orden (verificado limpio sobre `38f857f`):
     - `git apply patches\01-aura-pacing-and-dyn-lod.patch`
     - `git apply patches\02-mouselook-no-freeze.patch`
     - `git apply patches\03-vanguard-adaptive-shadows-temporal-gi.patch`
     - `git apply patches\04-vanguard-hdd-nvme-streaming.patch`
     - `git apply patches\05-vanguard-fast-load-and-stability.patch`
   - Compilá con `cargo build --locked --release -p larp` (con `DXC` apuntando a `dxc.exe`).
   - Copiá `target\release\vodka.exe`, `third-party\meshemu\d3d12.dll` y `target\shader-replace\*` a tu carpeta de PascalVODKA.
5. Copiá los `.cmd`, `ambient-live.txt` y `ultrawide\` de esta carpeta (`pascalvodka-aura\`) a tu carpeta de PascalVODKA.
6. Ejecutá **una vez** `Fix-NVIDIA-ShaderHeap-ADMIN.cmd` como Administrador.
7. *(Recomendado para menos pop-in y sin ruido blanco en rutas)*: instalá el juego en un **SSD NVMe** (o si queda en HDD, descomentá `LARP_DSTORAGE_CACHE_ALL=1` en el `.cmd`) y en `data\7952987A\storage\settings\settings.xml` ajustá `anisotropicFiltering=8`, `maxTexUpgradesPerFrame=12` y `vSync=0`.
8. Elegí tu perfil:
   - **`Jugar-PascalVODKA-2560x1080-Ultrawide.cmd`** *(Principal recomendado 21:9)*: `FSR 0.46` + **`MVFG 2x`** (`TURN_RESET=4°`), carga rápida `v2.6`, noche clara, colores naturales, anti-pop-in.
   - **`Jugar-PascalVODKA-2560x1080-CeroGhosting-Nativo.cmd`** *(0% Ghosting 21:9)*: **TAAU nativo de Rockstar `0.50`** (`v0.8.1`), sin Frame Generation, imagen ultra limpia.
   - **`Jugar-PascalVODKA-2560x1080-MaxFPS.cmd`**: `FSR 0.42` + `MVFG 3x` (`TURN_RESET=4°`), máximos FPS.
   - **`Jugar-PascalVODKA-GTX1060-1Clic.cmd`** (`1920×1080` `MVFG 2x`), **`Paced60.cmd`** (`1600×900` `MVFG 2x`), **`MaxFPS.cmd`** (`1280×720` `MVFG 3x`).

> **Nota Windows 10 / Windows 11 < 24H2:** cambiá `LARP_AGILITY=0` a `LARP_AGILITY=1` en el `.cmd`.

## Controles en vivo

- **`F9`**: HUD de rendimiento · **`F10`**: Menú en vivo de gráficos (incluye `Exposure` si querés aún más brillo de noche) · **`F6`**: Bloquear / liberar mouse · **`F7`**: 1ra / 3ra persona · **`Alt+Enter`**: Pantalla completa.

## Créditos

- `CheatoOfficial/pascalvodka` · `skuza-oss/vodka` · `larpcity/larp` · `cicicitroen/pascal-gtx10` · `nogueiraaaabb/aura` · `outcome/VI-Ultrawide` · `bymsec/victory-rx580`
