# PascalVODKA v0.8.1 + AURA — **Vanguard Pascal v2.5** (Noche Clara, Colores Naturales, Anti-Ghosting TAAU/MVFG 2x & Streaming NVMe) — GTX 1060 6 GB

Integración optimizada para **NVIDIA GeForce GTX 1060 6 GB** (arquitectura Pascal, sin Mesh Shaders ni Ray Tracing por hardware) que combina:

1. **[PascalVODKA v0.8.1](https://github.com/CheatoOfficial/pascalvodka)** (rebase completo sobre **VODKA v0.7.0**, commit `38f857f`):
   - **Nuevo en `v0.8.1` (`bb03126`) — Escala de render con TAAU nativo de Rockstar (`LARP_UPSCALER=off` + `LARP_RENDER_SCALE=0.50`)**: permite usar el upscaler temporal nativo del juego a `1280×540 → 2560×1080` sin *smearing* de FSR y sin *ghosting* de Frame Generation (perfil dedicado **`Jugar-PascalVODKA-2560x1080-CeroGhosting-Nativo.cmd`**).
   - **Texturas 1–2 niveles de mip más nítidas con FSR (`05a8d6d` + `b4840e9`)**, nubes 3D restauradas (`#4123`), bloques compactos de **`32 MiB`** en GPUs de 6 GB (`−91.5%` descartes de texturas), nuevo proxy **`d3d12.dll` (`meshemu` `00422be9` "sans gels")** con compilación asíncrona de mesh shaders sin congelamientos, sombras limpias en 32 lanes (`#6164`) y guardados en segundo plano.
2. **Parches portados de [AURA (`nogueiraaaabb/aura` v1.0.3)](https://github.com/nogueiraaaabb/aura)** (`01-aura-pacing-and-dyn-lod.patch` + `pace.rs`, rebased sobre `v0.8.1`, 100% open-source):
   - **`pace.rs` (`LARP_PACE_FPS` + `LARP_EVEN_PACING=1`)** + **`LARP_DYN_LOD` Full-Props (`apply_lod_scale_only`)** (subido a `0.78–0.98` en `v2.5` para eliminar pop-in al conducir rápido sin ocultar nunca mesas ni muebles) + **`Fix-NVIDIA-ShaderHeap-ADMIN.cmd`** (`1024 MiB`).
3. **Fix definitivo de cámara / mouse (`02-mouselook-no-freeze.patch`, rebased sobre `v0.8.1`)**:
   - Extiende `MINIGAME_LOCK_US` (`250 ms → 2.0 s`), hace auto-recuperable el hilo `vodka-raw-mouse` y limpia `LOOK_LOCKED_BY_BLOCK` al recapturar el cursor (`F6` / `Alt+Tab`) para que la cámara nunca se trabe.
4. **🚀 Vanguard Pascal v2.5 (`03-vanguard-adaptive-shadows-temporal-gi.patch` + `04-vanguard-hdd-nvme-streaming.patch`, rebased sobre `v0.8.1`)**:
   - **Overhaul de Iluminación Nocturna, Colores Naturales y Reflejos Limpios (`ambient-live.txt` + `LARP_AMBIENT_SPECULAR_BOUND=1`)**:
     - **`night=0.28`** (antes `0.05` — **5.6× más piso de luz lunar** con sombreado SSAO en pliegues): hace que la noche sea **100% clara, atmosférica y jugable** sin alterar el día.
     - **`neutral=1.2`** (antes `2.0`): elimina el tinte gris/apagado devolviendo colores ricos y naturales (océano turquesa, atardeceres cálidos, vegetación, interiores) a la vez que limpia el 100% de los puntos blancos/probes corruptos en paredes.
     - **`raymiss=1` + `specular=0.35` + `LARP_AMBIENT_SPECULAR_BOUND=1`**: mantiene pisos de madera interiores 100% libres de manchas violetas y acota incluso los dispatches `CS_RayMiss` sin depth para erradicar el grano blanco en rutas y autos húmedos.
     - **`ambient=5.2` + `knee=2.2` + `most=10` + `calm=0.70`** (antes `calm=0.95`): brillo completo de noche/interiores que se suaviza automáticamente bajo sol de día, eliminando el rezago de iluminación de ~1 segundo al conducir o volar.
   - **Overhaul Anti-Ghosting**:
     - Perfil principal migrado a **`MVFG 2x`** (`LARP_FG_TURN_RESET=4` en lugar de `MVFG 3x` / `8°`) — solo 1 cuadro interpolado en lugar de 2 (**~60% menos ghosting** en alas de aviones y autos, a diferencia de FSR 3.1.6 Optical Flow FG que consume `106 MB` extra de VRAM y penaliza Pascal sin FP16 nativo).
     - Nuevo perfil **`Jugar-PascalVODKA-2560x1080-CeroGhosting-Nativo.cmd`** usando el **TAAU nativo de Rockstar (`v0.8.1`)** sin Frame Generation (**0% ghosting de FG y 0% smearing FSR**).
   - **Streaming Anti-Pop-In de Alta Velocidad (`04-vanguard-hdd-nvme-streaming.patch`)**:
     - Añade caché completo opcional **HDD → NVMe** (`LARP_DSTORAGE_CACHE_ALL=1`) en `dstorage/store.rs` + `dstorage.rs` para promocionar lecturas ZLIB y planas de un HDD lento al caché SSD NVMe (verificado con CRC-32 por lectura).
     - Si el juego ya corre entero desde un **SSD NVMe**, los launchers activan `LARP_INFLATE_CACHE_MB=512`, `LARP_DSTORAGE_WORKERS=6`, `LARP_IN_WORLD_PIPELINE_WORKERS=3`, `LARP_PRELOAD_NO_DEPTH=drawn` y `LARP_DYN_LOD=18,24,0.78,0.98` (recomendado además `anisotropicFiltering=8`, `maxTexUpgradesPerFrame=12`, `vSync=0` en `settings.xml`).
   - **GI Temporal Entrelazado por Filas + SSAO Adaptativo por Distancia + SFU Pascal (`LARP_AMBIENT_TEMPORAL=1`)** + **Gobernador Adaptativo de Cascadas Solares (`LARP_SKIP_SHADOW_MESH=auto`)** + **`LARP_EXP_AMBIENT_CLEAN=1`**.

---

## Rendimiento real verificado en GTX 1060 6 GB + Core i5-8400 (2560×1080 Ultrawide)

| Perfil / Prueba en vivo (`2560×1080` 21:9) | Tiempo GPU / FPS Base | En pantalla / Ghosting | Streaming & Estabilidad |
| :--- | :---: | :---: | :--- |
| **🔥 v2.5 TAAU Nativo `0.50` — Cero Ghosting (Test #67, Cayos mundo abierto NVMe)** | **`23.3 – 31.5 ms` GPU (`~32–43 FPS` GPU)** | **0% ghosting FG · 0% smearing FSR** (imagen cristalina verificada) | **`1,182 MB` cargados en 15 s (NVMe)** · `0` drops · `0` crashes · `0` TDR |
| **🔥 v2.5 Anti-Ghosting `FSR 0.46 + MVFG 2x` (Test #66, Cayos mundo abierto NVMe)** | **`25.6 – 32.1 ms` GPU (`~31–39 FPS` GPU)** | **~55–60 FPS** · **~60% menos ghosting** que MVFG 3× (`TURN_RESET=4°`) | **`0` drops · `0` pipelines pendientes · `0` crashes · `0` TDR** |
| v2.4 (`PascalVODKA v0.8.0`, Test #55, interior + `preload=drawn`) | **28.9 prom / 36.8 pico FPS** | 87 – 110 FPS (MVFG 3×) | **`0` stalls `no_depth` · `4,809 MB` VRAM (`level=0`) · `0` crashes** |
| Prueba descartada: `FSR 3.1.6 Optical Flow FG 2x` (Test #63, GTX 1060) | `56.9 – 97.6 ms` GPU (`9.2 FPS`) | `106 MB` VRAM extra + cuello FP16 en Pascal | **Descartado en GTX 1060** (usar `MVFG 2x` o `TAAU Nativo`) |

---

## Instalación rápida (sin archivos del juego ni cachés incluidos)

1. Descargá **[PascalVODKA v0.8.1 Releases](https://github.com/CheatoOfficial/pascalvodka/releases)** (`vodka-win64.zip`, con `d3d12.dll` `meshemu` `00422be9`).
2. Descargá los 4 archivos de **AMD FidelityFX SDK (`fsr\`)** o ejecutá `scripts\get-runtimes.ps1`.
3. Renombrá `meshemu\skip.txt` a `meshemu\skip.txt.off` para que no se omita ningún *mesh shader*.
4. *(Recomendado — `v0.8.1 Vanguard Pascal v2.5`)*:
   - Cloná `https://github.com/CheatoOfficial/pascalvodka` (tag `v0.8.1` / commit `38f857f`).
   - Copiá `patches\pace.rs` a `crates\larp-gpu\src\pace.rs` y aplicá en orden (verificado limpio sobre `38f857f`):
     - `git apply patches\01-aura-pacing-and-dyn-lod.patch`
     - `git apply patches\02-mouselook-no-freeze.patch`
     - `git apply patches\03-vanguard-adaptive-shadows-temporal-gi.patch`
     - `git apply patches\04-vanguard-hdd-nvme-streaming.patch`
   - Compilá con `cargo build --locked --release -p larp` (con `DXC` apuntando a `dxc.exe`).
   - Copiá `target\release\vodka.exe`, `third-party\meshemu\d3d12.dll` y `target\shader-replace\*` a tu carpeta de PascalVODKA.
5. Copiá los `.cmd`, `ambient-live.txt` y `ultrawide\` de esta carpeta (`pascalvodka-aura\`) a tu carpeta de PascalVODKA.
6. Ejecutá **una vez** `Fix-NVIDIA-ShaderHeap-ADMIN.cmd` como Administrador.
7. *(Recomendado para menos pop-in y sin ruido blanco en rutas)*: instalá el juego en un **SSD NVMe** (o si queda en HDD, descomentá `LARP_DSTORAGE_CACHE_ALL=1` en el `.cmd`) y en `data\7952987A\storage\settings\settings.xml` ajustá `anisotropicFiltering=8`, `maxTexUpgradesPerFrame=12` y `vSync=0`.
8. Elegí tu perfil:
   - **`Jugar-PascalVODKA-2560x1080-Ultrawide.cmd`** *(Principal recomendado 21:9)*: `FSR 0.46` + **`MVFG 2x`** (`TURN_RESET=4°`), noche clara, colores naturales, anti-pop-in.
   - **`Jugar-PascalVODKA-2560x1080-CeroGhosting-Nativo.cmd`** *(0% Ghosting 21:9)*: **TAAU nativo de Rockstar `0.50`** (`v0.8.1`), sin Frame Generation, imagen ultra limpia.
   - **`Jugar-PascalVODKA-2560x1080-MaxFPS.cmd`**: `FSR 0.42` + `MVFG 3x` (`TURN_RESET=4°`), máximos FPS.
   - **`Jugar-PascalVODKA-GTX1060-1Clic.cmd`** (`1920×1080` `MVFG 2x`), **`Paced60.cmd`** (`1600×900` `MVFG 2x`), **`MaxFPS.cmd`** (`1280×720` `MVFG 3x`).

> **Nota Windows 10 / Windows 11 < 24H2:** cambiá `LARP_AGILITY=0` a `LARP_AGILITY=1` en el `.cmd`.

## Controles en vivo

- **`F9`**: HUD de rendimiento · **`F10`**: Menú en vivo de gráficos (incluye exposición `Exposure` si querés aún más brillo de noche) · **`F6`**: Bloquear / liberar mouse · **`F7`**: 1ra / 3ra persona · **`Alt+Enter`**: Pantalla completa.

## Créditos

- `CheatoOfficial/pascalvodka` · `skuza-oss/vodka` · `larpcity/larp` · `cicicitroen/pascal-gtx10` · `nogueiraaaabb/aura` · `outcome/VI-Ultrawide` · `bymsec/victory-rx580`
