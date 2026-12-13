# PascalVODKA v0.8.0 + AURA — **Vanguard Pascal v2.4** (Zero No-Depth Stalls, Adaptive SSAO, Sharp FSR Textures, Async Meshemu & Ultrawide) — GTX 1060 6 GB

Integración optimizada para **NVIDIA GeForce GTX 1060 6 GB** (arquitectura Pascal, sin Mesh Shaders ni Ray Tracing por hardware) que combina:

1. **[PascalVODKA v0.8.0](https://github.com/CheatoOfficial/pascalvodka)** (rebase completo sobre **VODKA v0.7.0**, commit `501f43c`):
   - **Texturas 1–2 niveles de mip más nítidas con FSR (`05a8d6d` + `b4840e9`)**: corrige el *secondary LOD bias* de los samplers de consola para que el bias negativo de FSR (`-1.585` / `-2.0`) llegue intacto al sampler D3D12 en vez de descartarse.
   - **Cadenas mip 3D de nubes restauradas (`#4123`) + límites D3D12 (`#6288`) + tiling 1D (`#6248`)**.
   - **Bloques de textura compactos de `32 MiB` en GPUs de 6 GB (`texheap` `BLOCK_COMPACT`)**: reduce fragmentación VRAM en **−411 MB**, los descartes de texturas (`dropped`) en **−91.5%** y los stalls `no_room` en **−81.5%**.
   - **Nuevo proxy `d3d12.dll` (`meshemu` `00422be9` "sans gels")**: compila los pipelines mesh tardíos en un hilo en segundo plano (`off the drawing thread`), eliminando congelamientos de **60–2,094 ms** al girar la cámara.
   - **Sombras limpias en GPUs NVIDIA de 32 lanes** (`#6164` sun-shadow tile counts + `trace_shadow_rays` + 8 shaders de reemplazo actualizados) + **guardados en segundo plano** + **2 de 2 back-buffer budgets ultrawide parcheados** + **`LARP_SEND_AS_PREPARED=1`**.
2. **Parches portados de [AURA (`nogueiraaaabb/aura` v1.0.3)](https://github.com/nogueiraaaabb/aura)** (`01-aura-pacing-and-dyn-lod.patch` + `pace.rs`, rebased sobre `v0.8.0`, 100% open-source):
   - **`pace.rs` (`LARP_PACE_FPS` + `LARP_EVEN_PACING=1`)**: grilla de *frame pacing* exacta donde un cuadro tardío nunca acorta al siguiente (elimina *judder* con MVFG 3×).
   - **`LARP_DYN_LOD` Full-Props (`apply_lod_scale_only`)**: gobernador de distancia de detalle dinámico basado en mediana de 2 s (piso `0.55`) que **solo escala `lod_scale` y `grass_lod` y NUNCA sube `small_cull_threshold`** — así mesas, sillas y muebles interiores **siempre se dibujan al 100%**.
   - **`Fix-NVIDIA-ShaderHeap-ADMIN.cmd`**: sube el *shader heap* del driver NVIDIA de 512 MiB a 1024 MiB (`vodka.exe nvprofile`) para prevenir `0x887A0005`.
3. **Fix definitivo de cámara / mouse (`02-mouselook-no-freeze.patch`, rebased sobre `LookMotion` de VODKA 0.7.0)**:
   - Extiende `MINIGAME_LOCK_US` (`250 ms → 2.0 s`), hace auto-recuperable el hilo `vodka-raw-mouse` (re-registra `WM_INPUT` en lugar de terminar) y limpia `LOOK_LOCKED_BY_BLOCK` al recapturar el cursor (`F6` / `Alt+Tab`) para que la cámara **nunca deje de responder al mouse**.
4. **🚀 Vanguard Pascal v2.4 (`03-vanguard-adaptive-shadows-temporal-gi.patch`, rebased sobre `v0.8.0`) — Optimizaciones de vanguardia GPU/HLSL:**
   - **GI Temporal Entrelazado por Filas + Deduplicación (`LARP_AMBIENT_TEMPORAL=1`)**: en `ambient.rs`, el cómputo pesado de *N-body GI gather* (`160×90` puntos × `2,304` celdas = `33.2M` iteraciones) se ejecuta entrelazado en filas pares/impares (`20×6` en vez de `20×12` grupos por frame → **−50% de carga de cómputo en cada frame**, sin dientes de sierra en el frametime y continuidad bilateral `2×2`), deduplica `place + gather` entre `Role::Miss` y `Role::Resolve` en el mismo frame/depth y pasa `Role::Radiance` a mitad de tasa una vez inicializado (`KEPT=true`).
   - **Micro-optimización SFU + SSAO Adaptativo por Distancia para NVIDIA Pascal (`ambient.rs`)**: reemplaza `d / sqrt(...)` y multiplicaciones redundantes por `wdir = d * (w * rsqrt(...))` dentro del bucle interno de 2,304 iteraciones (~200M menos ops ALU/SFU por `gather`), y aplica **SSAO adaptativo por distancia** en el pase `raise` (`8` taps `< 25 m` para personajes/habitaciones/muebles, `4` taps `25–80 m`, `0` taps `>= 80 m`, normalizado por `1/taps` + `sincos`/`rsqrt`), ahorrando ~45–55% de ancho de banda de lectura de profundidad.
   - **Cero stalls `graphics_no_depth` en juego (`LARP_PRELOAD_NO_DEPTH=drawn`)**: precarga al inicio solo los PSOs `graphics_no_depth` efectivamente usados en tu partida (arranque igual de rápido que `off`, reduciendo los stalls `graphics_no_depth` de `24` a **`0`**, `cardmem level=0` y **0 tirones `>200 ms`** durante el gameplay 3D).
   - **Gobernador Dinámico Adaptativo de Cascadas de Sombra Solar (`LARP_SKIP_SHADOW_MESH=auto`)**: ajusta automáticamente las cascadas solares `keep: 2 ↔ 1 ↔ 0` con histéresis de 2 segundos según FPS en vivo en el mundo 3D (`draws >= 200`), ahorrando hasta **3,699 draws de sombras por frame** bajo carga pesada y restaurando sombras cercanas automáticamente cuando sube el FPS, sin tocar nunca luces interiores ni objetos/mesas.
   - **Filtro de viewports secundarios (`LARP_EXP_AMBIENT_CLEAN=1`)**: evita más de **2,048** cómputos GI inútiles en viewports secundarios diminutos (`72×30`).
   - **Soporte nativo `2560×1080` (21:9 Ultrawide)** vía `ultrawide\uw-options.ini` + **NVIDIA Reflex Boost (`LARP_REFLEX=boost`)** + **Post-FX limpios** + **`LARP_PROMPTS=auto`** + densidad equilibrada (`0.75`).

---

## Rendimiento real verificado en GTX 1060 6 GB + Core i5-8400

| Versión / Escena en vivo (`2560×1080` 21:9 Ultrawide) | FPS Base (mín / prom / pico) | FPS en pantalla (MVFG 3×) | Stalls `no_depth` / Peor pico 3D | VRAM (`card_mb`) / Presión | Estabilidad |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **🔥 v2.4 (`PascalVODKA v0.8.0` + `preload=drawn` + SSAO adaptativo, Test #55)** | **14.1 / 28.9 / 36.8 FPS** | **87 – 110 FPS** | **`0` stalls** (**−100%**) · **0 tirones `>200 ms`** tras spawn (`1.54 s` spawn, −62%) | **`4,809 MB` · `level=0`** · `moved=1,641` (**−46%**) · `0` corner drops | `0` crashes · `0` TDR |
| v2.3 (`PascalVODKA v0.8.0` + `preload=off`, Test #52) | 23.3 / 30.1 / 37.8 FPS | 70 – 113 FPS | `24` stalls · `4.04 s` peor pico | `4,808 MB` · `level=2` · `moved=3,062` | `0` crashes · `0` TDR |
| v2.2 (`PascalVODKA v0.7.5`, Test #46) | 13.1 / 21.3 / 35.8 FPS | 39 – 107 FPS | `140` hitches | `5,219 MB` · `dropped=213` · `no_room=427` | `0` crashes · `0` TDR |
| Robo al banco (`2,088 draws`, 720p) | 24 – 28 FPS | 72 FPS | — | `4,700 MB` VRAM / `7.6 GB` RAM | `0` crashes |

> **Nota sobre la primera ejecución de `v0.8.0`:** Como `v0.8.0` actualiza el traductor de shaders (`#4916`), el primer arranque retraduce los ~4,400 shaders una única vez. Los launchers configuran `LARP_PIPELINE_WORKERS=6` y `LARP_PRELOAD_THREADS=6` (ajustá a tus núcleos físicos) y mantienen `LARP_IN_WORLD_PIPELINE_WORKERS=2` para que el juego no tironee; a partir del segundo arranque el caché se reutiliza de forma inmediata.

---

## Instalación rápida (sin archivos del juego ni cachés incluidos)

1. Descargá el paquete base de **[PascalVODKA v0.8.0 Releases](https://github.com/CheatoOfficial/pascalvodka/releases)** (`vodka-win64.zip`, ya incluye el nuevo `d3d12.dll` `meshemu` `00422be9` sin congelamientos).
2. Descargá los 4 archivos de **AMD FidelityFX SDK 2.4.0 (`fsr\`)** o ejecutá `scripts\get-runtimes.ps1`.
3. Renombrá `meshemu\skip.txt` a `meshemu\skip.txt.off` para que no se omita ningún *mesh shader*.
4. *(Recomendado — `v0.8.0 Vanguard Pascal v2.3`)*:
   - Cloná `https://github.com/CheatoOfficial/pascalvodka` (tag `v0.8.0` / commit `501f43c` o posterior).
   - Copiá `patches\pace.rs` a `crates\larp-gpu\src\pace.rs` y aplicá en orden (verificado limpio sobre `v0.8.0`):
     - `git apply patches\01-aura-pacing-and-dyn-lod.patch`
     - `git apply patches\02-mouselook-no-freeze.patch`
     - `git apply patches\03-vanguard-adaptive-shadows-temporal-gi.patch`
   - Compilá con `cargo build --locked --release -p larp` (con `DXC` apuntando a `dxc.exe` para compilar todos los shaders actualizados y los 5 `*.compute.miss.dxil`).
   - Copiá `target\release\vodka.exe`, `third-party\meshemu\d3d12.dll` y `target\shader-replace\*` (excluyendo los retirados en `retired_shaders.rs`) a tu carpeta de PascalVODKA.
5. Copiá los `.cmd`, `ambient-live.txt` y la carpeta `ultrawide\` de esta carpeta (`pascalvodka-aura\`) a tu carpeta de PascalVODKA.
6. Ejecutá **una vez** `Fix-NVIDIA-ShaderHeap-ADMIN.cmd` como Administrador.
7. Elegí tu perfil:
   - **`Jugar-PascalVODKA-2560x1080-Ultrawide.cmd`**: monitor **2560×1080 (21:9)** borderless, FSR 2.4.0 (`0.45`), MVFG 3×, Vanguard v2.3 (`v0.8.0` + texturas nítidas + GI entrelazado + sombras adaptativas `auto`), Reflex Boost, Full Props.
   - **`Jugar-PascalVODKA-2560x1080-MaxFPS.cmd`**: monitor **2560×1080 (21:9)** máximo rendimiento (FSR `0.38`, `TEXTURE_DETAIL=2`, sombras mesh `all`, GI entrelazado).
   - **`Jugar-PascalVODKA-GTX1060-1Clic.cmd`**: monitor **16:9** (`1280×720`, FSR `0.67`, MVFG 3×, Vanguard v2.3, Reflex Boost, Full Props).
   - **`Jugar-PascalVODKA-GTX1060-Paced60.cmd`**: grilla exacta **`20×3 = 60 FPS`** (`LARP_PACE_FPS=20` + `LARP_EVEN_PACING=1` + Vanguard v2.3).

> **Nota Windows 10 / Windows 11 < 24H2:** cambiá `LARP_AGILITY=0` a `LARP_AGILITY=1` en el `.cmd` para usar el Agility SDK `1.620.2` incluido.

## Controles en vivo

- **`F9`**: HUD de rendimiento (FPS base / MVFG, GPU ms, VRAM, RAM).
- **`F10`**: Menú en vivo de gráficos y controles.
- **`F6`**: Bloquear / liberar mouse · **`F7`**: 1ra / 3ra persona · **`Alt+Enter`**: Pantalla completa.

## Créditos

- `CheatoOfficial/pascalvodka` · `skuza-oss/vodka` · `larpcity/larp` · `cicicitroen/pascal-gtx10` · `nogueiraaaabb/aura` · `outcome/VI-Ultrawide` · `bymsec/victory-rx580`
