# PascalVODKA v0.7.5 + AURA Edition — GTX 1060 6 GB (Pascal)

Integración optimizada para **NVIDIA GeForce GTX 1060 6 GB** (arquitectura Pascal, sin Mesh Shaders ni Ray Tracing por hardware) que combina:

1. **[PascalVODKA v0.7.5](https://github.com/CheatoOfficial/pascalvodka)** (`VODKA v0.6.3` + `larp` 40 fixes dic 8–12 + `meshemu` con *corner vertex draws* y *mesh batching* de 64 draws + `MVFG 3x` con `LARP_FG_TURN_RESET=8` + `FSR 2.4.0` + `with_miss_form=5` para autos y ventanas nocturnas sin pantalla negra).
2. **Parches portados de [AURA (`nogueiraaaabb/aura` v1.0.3)](https://github.com/nogueiraaaabb/aura)** (auditado 100% open-source y limpio):
   - **`pace.rs` (`LARP_PACE_FPS` + `LARP_EVEN_PACING=1`)**: grilla de *frame pacing* exacta donde un cuadro tardío nunca acorta al siguiente (elimina *judder* con MVFG 3x).
   - **`LARP_DYN_LOD=19,23,0.50,0.85`**: gobernador de distancia de detalle dinámico basado en la mediana de 2 s (piso duro `0.50` para evitar personajes tipo "Playmobil").
   - **`LARP_PIPELINE_WAIT_MS=12`**: limita esperas de PSO nuevos a 12 ms en vez de trabones de 150–200 ms.
   - **`Fix-NVIDIA-ShaderHeap-ADMIN.cmd`**: sube el *shader heap* del driver NVIDIA de 512 MiB a 1024 MiB (`vodka.exe nvprofile`) para prevenir `0x887A0005`.

---

## Instalación rápida (sin archivos del juego ni cachés incluidos)

1. Descargá el paquete base de **[PascalVODKA Releases](https://github.com/CheatoOfficial/pascalvodka/releases)** (`vodka-win64.zip`, incluye `d3d12.dll` proxy de `meshemu`, `meshemu-conv.exe`, `ambient-live.txt` y `scripts\`).
2. Descargá los 4 archivos de **AMD FidelityFX SDK 2.4.0 (`fsr\`)** o ejecutá `scripts\get-runtimes.ps1` de PascalVODKA.
3. *(Opcional — recomendado para tener `v0.7.5 + AURA` con `with_miss_form=5`, entrada al menú sin espera, `pace.rs` y `LARP_DYN_LOD`)*:
   - Cloná `https://github.com/CheatoOfficial/pascalvodka` (commit `b1b0016` o posterior).
   - Copiá `patches\pace.rs` a `crates\larp-gpu\src\pace.rs`.
   - Aplicá `git apply patches\01-aura-pacing-and-dyn-lod.patch`.
   - Compilá con `cargo build --locked --release -p larp` (requiere `dxc.exe` en `DXC` para compilar los 5 `*.compute.miss.dxil`).
   - Copiá `target\release\vodka.exe` y `target\shader-replace\*` a tu carpeta de PascalVODKA.
4. Copiá los `.cmd` de esta carpeta (`pascalvodka-aura\`) a tu carpeta de PascalVODKA.
5. Ejecutá **una vez** `Fix-NVIDIA-ShaderHeap-ADMIN.cmd` (clic derecho → *Ejecutar como administrador*).
6. Arrancá el juego (la primera vez pasale la ruta a la carpeta con `game_scarlett_master.exe`, o corré `.\scripts\import-game.ps1`):
   - **`Jugar-PascalVODKA-GTX1060-1Clic.cmd`**: `1280×720`, `FSR 0.67`, `MVFG 3x`, `LARP_DYN_LOD=19,23,0.50,0.85`, `LARP_SKIP_SHADOW_MESH=far`.
   - **`Jugar-PascalVODKA-GTX1060-Paced60.cmd`**: igual que el anterior pero trabado en grilla exacta **`20 × 3 = 60 FPS`** (`LARP_PACE_FPS=20` + `LARP_EVEN_PACING=1`).
   - **`Jugar-PascalVODKA-GTX1060-MaxFPS.cmd`**: máximo rendimiento (`FSR 0.55`, `TEXTURE_DETAIL=2`, `LARP_SKIP_SHADOW_MESH=all`).

> **Nota Windows 10 / Windows 11 < 24H2**: los `.cmd` traen `LARP_AGILITY=0` porque el runtime nativo de Windows 11 24H2/25H2 (build 26100/26200) es más rápido en Pascal. Si usás Windows 10, cambiá `LARP_AGILITY=0` por `LARP_AGILITY=1` (usará Agility SDK `1.620.2`).

## Controles en vivo

- **`F9`**: HUD de rendimiento (FPS base / MVFG, GPU ms, VRAM, RAM).
- **`F10`**: Menú en vivo de gráficos y controles.
- **`F6`**: Bloquear / liberar mouse.
- **`F7`**: Cambiar primera / tercera persona.
- **`Alt+Enter`**: Pantalla completa / ventana.

## Créditos

- `CheatoOfficial/pascalvodka` · `skuza-oss/vodka` · `larpcity/larp` · `cicicitroen/pascal-gtx10` · `nogueiraaaabb/aura` · `bymsec/victory-rx580`
