# PascalVODKA v0.8.1 + AURA â€” **Vanguard Pascal v2.5.1** (Noche Clara, Colores Naturales, Anti-Ghosting TAAU/MVFG 2x & Streaming NVMe) â€” GTX 1060 6 GB

IntegraciÃ³n optimizada para **NVIDIA GeForce GTX 1060 6 GB** (arquitectura Pascal, sin Mesh Shaders ni Ray Tracing por hardware) que combina:

1. **[PascalVODKA v0.8.1](https://github.com/CheatoOfficial/pascalvodka)** (rebase completo sobre **VODKA v0.7.0**, commit `38f857f`):
   - **Nuevo en `v0.8.1` (`bb03126`) â€” Escala de render con TAAU nativo de Rockstar (`LARP_UPSCALER=off` + `LARP_RENDER_SCALE=0.50`)**: permite usar el upscaler temporal nativo del juego a `1280Ã—540 â†’ 2560Ã—1080` sin *smearing* de FSR y sin *ghosting* de Frame Generation (perfil dedicado **`Jugar-PascalVODKA-2560x1080-CeroGhosting-Nativo.cmd`**).
   - **Texturas 1â€“2 niveles de mip mÃ¡s nÃ­tidas con FSR (`05a8d6d` + `b4840e9`)**, nubes 3D restauradas (`#4123`), bloques compactos de **`32 MiB`** en GPUs de 6 GB (`âˆ’91.5%` descartes de texturas), nuevo proxy **`d3d12.dll` (`meshemu` `00422be9` "sans gels")** con compilaciÃ³n asÃ­ncrona de mesh shaders sin congelamientos, sombras limpias en 32 lanes (`#6164`) y guardados en segundo plano.
2. **Parches portados de [AURA (`nogueiraaaabb/aura` v1.0.3)](https://github.com/nogueiraaaabb/aura)** (`01-aura-pacing-and-dyn-lod.patch` + `pace.rs`, rebased sobre `v0.8.1`, 100% open-source):
   - **`pace.rs` (`LARP_PACE_FPS` + `LARP_EVEN_PACING=1`)** + **`LARP_DYN_LOD` Full-Props (`apply_lod_scale_only`)** (subido a `0.78â€“0.98` en `v2.5` para eliminar pop-in al conducir rÃ¡pido sin ocultar nunca mesas ni muebles) + **`Fix-NVIDIA-ShaderHeap-ADMIN.cmd`** (`1024 MiB`).
3. **Fix definitivo de cÃ¡mara / mouse (`02-mouselook-no-freeze.patch`, rebased sobre `v0.8.1`)**:
   - Extiende `MINIGAME_LOCK_US` (`250 ms â†’ 2.0 s`), hace auto-recuperable el hilo `vodka-raw-mouse` y limpia `LOOK_LOCKED_BY_BLOCK` al recapturar el cursor (`F6` / `Alt+Tab`) para que la cÃ¡mara nunca se trabe.
4. **ðŸš€ Vanguard Pascal v2.5.1 (`03-vanguard-adaptive-shadows-temporal-gi.patch` + `04-vanguard-hdd-nvme-streaming.patch`, rebased sobre `v0.8.1`)**:
   - **Overhaul de IluminaciÃ³n Nocturna, Colores Naturales y Reflejos Limpios (`ambient-live.txt` + `LARP_AMBIENT_SPECULAR_BOUND=1`)**:
     - **`night=0.28`** (antes `0.05` â€” **5.6Ã— mÃ¡s piso de luz lunar** con sombreado SSAO en pliegues): hace que la noche sea **100% clara, atmosfÃ©rica y jugable** sin alterar el dÃ­a.
     - **`neutral=1.2`** (antes `2.0`): elimina el tinte gris/apagado devolviendo colores ricos y naturales (ocÃ©ano turquesa, atardeceres cÃ¡lidos, vegetaciÃ³n, interiores) a la vez que limpia el 100% de los puntos blancos/probes corruptos en paredes.
     - **`raymiss=1` + `specular=0.14 + air=1.5 + LARP_AMBIENT_SPECULAR_ALPHA=0` + `LARP_AMBIENT_SPECULAR_BOUND=1`**: mantiene pisos de madera interiores 100% libres de manchas violetas y acota incluso los dispatches `CS_RayMiss` sin depth para erradicar el grano blanco en rutas y autos hÃºmedos.
     - **`ambient=4.0` + `knee=1.5` + `most=6.5` + `calm=0.70`** (antes `calm=0.95`): brillo completo de noche/interiores que se suaviza automÃ¡ticamente bajo sol de dÃ­a, eliminando el rezago de iluminaciÃ³n de ~1 segundo al conducir o volar.
   - **Overhaul Anti-Ghosting**:
     - Perfil principal migrado a **`MVFG 2x`** (`LARP_FG_TURN_RESET=4` en lugar de `MVFG 3x` / `8Â°`) â€” solo 1 cuadro interpolado en lugar de 2 (**~60% menos ghosting** en alas de aviones y autos, a diferencia de FSR 3.1.6 Optical Flow FG que consume `106 MB` extra de VRAM y penaliza Pascal sin FP16 nativo).
     - Nuevo perfil **`Jugar-PascalVODKA-2560x1080-CeroGhosting-Nativo.cmd`** usando el **TAAU nativo de Rockstar (`v0.8.1`)** sin Frame Generation (**0% ghosting de FG y 0% smearing FSR**).
   - **Streaming Anti-Pop-In de Alta Velocidad (`04-vanguard-hdd-nvme-streaming.patch`)**:
     - AÃ±ade cachÃ© completo opcional **HDD â†’ NVMe** (`LARP_DSTORAGE_CACHE_ALL=1`) en `dstorage/store.rs` + `dstorage.rs` para promocionar lecturas ZLIB y planas de un HDD lento al cachÃ© SSD NVMe (verificado con CRC-32 por lectura).
     - Si el juego ya corre entero desde un **SSD NVMe**, los launchers activan `LARP_INFLATE_CACHE_MB=512`, `LARP_DSTORAGE_WORKERS=6`, `LARP_IN_WORLD_PIPELINE_WORKERS=3`, `LARP_PRELOAD_NO_DEPTH=drawn` y `LARP_DYN_LOD=18,24,0.78,0.98` (recomendado ademÃ¡s `anisotropicFiltering=8`, `maxTexUpgradesPerFrame=12`, `vSync=0` en `settings.xml`).
   - **GI Rápido Sin Bandas (90 filas completas + dedup Miss/Resolve) + SSAO Adaptativo por Distancia + SFU Pascal (`LARP_AMBIENT_TEMPORAL=1`)** + **Gobernador Adaptativo de Cascadas Solares (`LARP_SKIP_SHADOW_MESH=auto`)** + **`LARP_EXP_AMBIENT_CLEAN=1`**.

---

## Rendimiento real verificado en GTX 1060 6 GB + Core i5-8400 (2560Ã—1080 Ultrawide)

| Perfil / Prueba en vivo (`2560Ã—1080` 21:9) | Tiempo GPU / FPS Base | En pantalla / Ghosting | Streaming & Estabilidad |
| :--- | :---: | :---: | :--- |
| **ðŸ”¥ v2.5 TAAU Nativo `0.50` â€” Cero Ghosting (Test #67, Cayos mundo abierto NVMe)** | **`23.3 â€“ 31.5 ms` GPU (`~32â€“43 FPS` GPU)** | **0% ghosting FG Â· 0% smearing FSR** (imagen cristalina verificada) | **`1,182 MB` cargados en 15 s (NVMe)** Â· `0` drops Â· `0` crashes Â· `0` TDR |
| **ðŸ”¥ v2.5 Anti-Ghosting `FSR 0.46 + MVFG 2x` (Test #66, Cayos mundo abierto NVMe)** | **`25.6 â€“ 32.1 ms` GPU (`~31â€“39 FPS` GPU)** | **~55â€“60 FPS** Â· **~60% menos ghosting** que MVFG 3Ã— (`TURN_RESET=4Â°`) | **`0` drops Â· `0` pipelines pendientes Â· `0` crashes Â· `0` TDR** |
| v2.4 (`PascalVODKA v0.8.0`, Test #55, interior + `preload=drawn`) | **28.9 prom / 36.8 pico FPS** | 87 â€“ 110 FPS (MVFG 3Ã—) | **`0` stalls `no_depth` Â· `4,809 MB` VRAM (`level=0`) Â· `0` crashes** |
| Prueba descartada: `FSR 3.1.6 Optical Flow FG 2x` (Test #63, GTX 1060) | `56.9 â€“ 97.6 ms` GPU (`9.2 FPS`) | `106 MB` VRAM extra + cuello FP16 en Pascal | **Descartado en GTX 1060** (usar `MVFG 2x` o `TAAU Nativo`) |

---

## InstalaciÃ³n rÃ¡pida (sin archivos del juego ni cachÃ©s incluidos)

1. DescargÃ¡ **[PascalVODKA v0.8.1 Releases](https://github.com/CheatoOfficial/pascalvodka/releases)** (`vodka-win64.zip`, con `d3d12.dll` `meshemu` `00422be9`).
2. DescargÃ¡ los 4 archivos de **AMD FidelityFX SDK (`fsr\`)** o ejecutÃ¡ `scripts\get-runtimes.ps1`.
3. RenombrÃ¡ `meshemu\skip.txt` a `meshemu\skip.txt.off` para que no se omita ningÃºn *mesh shader*.
4. *(Recomendado â€” `v0.8.1 Vanguard Pascal v2.5.1`)*:
   - ClonÃ¡ `https://github.com/CheatoOfficial/pascalvodka` (tag `v0.8.1` / commit `38f857f`).
   - CopiÃ¡ `patches\pace.rs` a `crates\larp-gpu\src\pace.rs` y aplicÃ¡ en orden (verificado limpio sobre `38f857f`):
     - `git apply patches\01-aura-pacing-and-dyn-lod.patch`
     - `git apply patches\02-mouselook-no-freeze.patch`
     - `git apply patches\03-vanguard-adaptive-shadows-temporal-gi.patch`
     - `git apply patches\04-vanguard-hdd-nvme-streaming.patch`
   - CompilÃ¡ con `cargo build --locked --release -p larp` (con `DXC` apuntando a `dxc.exe`).
   - CopiÃ¡ `target\release\vodka.exe`, `third-party\meshemu\d3d12.dll` y `target\shader-replace\*` a tu carpeta de PascalVODKA.
5. CopiÃ¡ los `.cmd`, `ambient-live.txt` y `ultrawide\` de esta carpeta (`pascalvodka-aura\`) a tu carpeta de PascalVODKA.
6. EjecutÃ¡ **una vez** `Fix-NVIDIA-ShaderHeap-ADMIN.cmd` como Administrador.
7. *(Recomendado para menos pop-in y sin ruido blanco en rutas)*: instalÃ¡ el juego en un **SSD NVMe** (o si queda en HDD, descomentÃ¡ `LARP_DSTORAGE_CACHE_ALL=1` en el `.cmd`) y en `data\7952987A\storage\settings\settings.xml` ajustÃ¡ `anisotropicFiltering=8`, `maxTexUpgradesPerFrame=12` y `vSync=0`.
8. ElegÃ­ tu perfil:
   - **`Jugar-PascalVODKA-2560x1080-Ultrawide.cmd`** *(Principal recomendado 21:9)*: `FSR 0.46` + **`MVFG 2x`** (`TURN_RESET=4Â°`), noche clara, colores naturales, anti-pop-in.
   - **`Jugar-PascalVODKA-2560x1080-CeroGhosting-Nativo.cmd`** *(0% Ghosting 21:9)*: **TAAU nativo de Rockstar `0.50`** (`v0.8.1`), sin Frame Generation, imagen ultra limpia.
   - **`Jugar-PascalVODKA-2560x1080-MaxFPS.cmd`**: `FSR 0.42` + `MVFG 3x` (`TURN_RESET=4Â°`), mÃ¡ximos FPS.
   - **`Jugar-PascalVODKA-GTX1060-1Clic.cmd`** (`1920Ã—1080` `MVFG 2x`), **`Paced60.cmd`** (`1600Ã—900` `MVFG 2x`), **`MaxFPS.cmd`** (`1280Ã—720` `MVFG 3x`).

> **Nota Windows 10 / Windows 11 < 24H2:** cambiÃ¡ `LARP_AGILITY=0` a `LARP_AGILITY=1` en el `.cmd`.

## Controles en vivo

- **`F9`**: HUD de rendimiento Â· **`F10`**: MenÃº en vivo de grÃ¡ficos (incluye exposiciÃ³n `Exposure` si querÃ©s aÃºn mÃ¡s brillo de noche) Â· **`F6`**: Bloquear / liberar mouse Â· **`F7`**: 1ra / 3ra persona Â· **`Alt+Enter`**: Pantalla completa.

## CrÃ©ditos

- `CheatoOfficial/pascalvodka` Â· `skuza-oss/vodka` Â· `larpcity/larp` Â· `cicicitroen/pascal-gtx10` Â· `nogueiraaaabb/aura` Â· `outcome/VI-Ultrawide` Â· `bymsec/victory-rx580`
