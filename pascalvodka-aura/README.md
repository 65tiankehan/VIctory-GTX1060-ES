# PascalVODKA v0.7.5 + AURA v2.1 (Ultrawide & Full-Props) — GTX 1060 6 GB

Integración optimizada para **NVIDIA GeForce GTX 1060 6 GB** (arquitectura Pascal, sin Mesh Shaders ni Ray Tracing por hardware) que combina:

1. **[PascalVODKA v0.7.5](https://github.com/CheatoOfficial/pascalvodka)** (`VODKA v0.6.3` + 40 fixes de `larp` del 8–12 dic + `meshemu` con *corner vertex draws* y *mesh batching* de 64 draws + `MVFG 3×` con `LARP_FG_TURN_RESET=8` + `FSR 2.4.0` + `with_miss_form=5` para autos y ventanas nocturnas + **VI-Ultrawide `larp-ultrawide`** integrado).
2. **Parches portados de [AURA (`nogueiraaaabb/aura` v1.0.3)](https://github.com/nogueiraaaabb/aura)** (100% open-source, auditado limpio):
   - **`pace.rs` (`LARP_PACE_FPS` + `LARP_EVEN_PACING=1`)**: grilla de *frame pacing* exacta donde un cuadro tardío nunca acorta al siguiente (elimina *judder* con MVFG 3×).
   - **`LARP_DYN_LOD` Full-Props (`apply_lod_scale_only`)**: gobernador de distancia de detalle dinámico basado en mediana de 2 s (piso `0.50`–`0.55`) que **solo escala `lod_scale` y `grass_lod` y NUNCA sube `small_cull_threshold`** — así mesas, sillas y muebles interiores **siempre se dibujan al 100%**.
   - **`Fix-NVIDIA-ShaderHeap-ADMIN.cmd`**: sube el *shader heap* del driver NVIDIA de 512 MiB a 1024 MiB (`vodka.exe nvprofile`) para prevenir `0x887A0005`.
3. **Upgrades v2.1 Ultrawide & Jugabilidad 100%:**
   - **Soporte nativo `2560×1080` (21:9 Ultrawide)** sin deformación vía `ultrawide\uw-options.ini` (`borderless_fullscreen = true`, HUD escalado, FSR 2.4.0 a `0.45` = `1152×486` → `2560×1080` o `0.38` MaxFPS).
   - **NVIDIA Reflex Boost (`LARP_REFLEX=boost`)** para menor latencia con MVFG 3×.
   - **Imagen limpia sin post-FX pesados:** `LARP_VIGNETTE=0`, `LARP_AIM_VIGNETTE=0`, `LARP_DARK_EDGES=0`, `LARP_HEAT_HAZE=0`, `LARP_DEPTH_OF_FIELD=0`, `LARP_MOTION_BLUR=0`.
   - **Prompts automáticos en vivo (`LARP_PROMPTS=auto`)**: cambia automáticamente entre íconos de Teclado+Mouse, Xbox y PlayStation.
   - **Densidad balanceada de mundo abierto (`LARP_CROWD_DENSITY=0.75`, `LARP_TRAFFIC_DENSITY=0.75`)** + `ambient-live.txt` calibrado (`specular=0.35`, `calm=0.95`) para pisos interiores naturales.

---

## Rendimiento real verificado en GTX 1060 6 GB + Core i5-8400

| Escena en vivo | FPS Base | FPS en pantalla (MVFG 3×) | Frametime | RAM / VRAM |
| :--- | :---: | :---: | :---: | :---: |
| **Robo al banco (`2,088 draws`)** | **24 – 28 FPS** | **72 FPS** | `36.5 – 41.1 ms` | `7.6 GB` RAM / `4.7 GB` VRAM |
| **Prisión sala común (`5,864 draws`, +18 NPCs)** | **18 FPS** | **~54 FPS** | `56.9 ms` | `7.7 GB` RAM / `4.8 GB` VRAM |
| **Celda de Lucía (`3,896 draws`, 1% low = 16 FPS)** | **16 – 23 FPS** | **49 – 60 FPS** | `43.6 – 61.7 ms` | `7.7 GB` RAM / `4.8 GB` VRAM |

---

## Instalación rápida (sin archivos del juego ni cachés incluidos)

1. Descargá el paquete base de **[PascalVODKA Releases](https://github.com/CheatoOfficial/pascalvodka/releases)** (`vodka-win64.zip`).
2. Descargá los 4 archivos de **AMD FidelityFX SDK 2.4.0 (`fsr\`)** o ejecutá `scripts\get-runtimes.ps1`.
3. Renombrá `meshemu\skip.txt` a `meshemu\skip.txt.off` para que no se omita ningún *mesh shader*.
4. *(Recomendado — `v0.7.5 + AURA v2.1 Full-Props`)*:
   - Cloná `https://github.com/CheatoOfficial/pascalvodka` (commit `b1b0016` o posterior).
   - Copiá `patches\pace.rs` a `crates\larp-gpu\src\pace.rs` y aplicá `git apply patches\01-aura-pacing-and-dyn-lod.patch`.
   - Compilá con `cargo build --locked --release -p larp` (con `DXC` apuntando a `dxc.exe` para compilar los 5 `*.compute.miss.dxil`).
   - Copiá `target\release\vodka.exe` y `target\shader-replace\*` a tu carpeta de PascalVODKA.
5. Copiá los `.cmd`, `ambient-live.txt` y la carpeta `ultrawide\` de esta carpeta (`pascalvodka-aura\`) a tu carpeta de PascalVODKA.
6. Ejecutá **una vez** `Fix-NVIDIA-ShaderHeap-ADMIN.cmd` como Administrador.
7. Elegí tu perfil:
   - **`Jugar-PascalVODKA-2560x1080-Ultrawide.cmd`**: monitor **2560×1080 (21:9)** borderless, FSR 2.4.0 (`0.45`), MVFG 3×, Reflex Boost, Full Props.
   - **`Jugar-PascalVODKA-2560x1080-MaxFPS.cmd`**: monitor **2560×1080 (21:9)** máximo rendimiento (FSR `0.38`, `TEXTURE_DETAIL=2`, sombras mesh off).
   - **`Jugar-PascalVODKA-GTX1060-1Clic.cmd`**: monitor **16:9** (`1280×720`, FSR `0.67`, MVFG 3×, Reflex Boost, Full Props).
   - **`Jugar-PascalVODKA-GTX1060-Paced60.cmd`**: grilla exacta **`20×3 = 60 FPS`** (`LARP_PACE_FPS=20` + `LARP_EVEN_PACING=1`).

> **Nota Windows 10 / Windows 11 < 24H2:** cambiá `LARP_AGILITY=0` a `LARP_AGILITY=1` en el `.cmd` para usar el Agility SDK `1.620.2` incluido.

## Controles en vivo

- **`F9`**: HUD de rendimiento (FPS base / MVFG, GPU ms, VRAM, RAM).
- **`F10`**: Menú en vivo de gráficos y controles.
- **`F6`**: Bloquear / liberar mouse · **`F7`**: 1ra / 3ra persona · **`Alt+Enter`**: Pantalla completa.

## Créditos

- `CheatoOfficial/pascalvodka` · `skuza-oss/vodka` · `larpcity/larp` · `cicicitroen/pascal-gtx10` · `nogueiraaaabb/aura` · `outcome/VI-Ultrawide` · `bymsec/victory-rx580`
