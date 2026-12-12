# 🥔🔥 Posts listos para Reddit — VIctory-GTX1060-ES (Modo ULTRA POTATO)

> **Tip de oro para Reddit:** Subí el post como tipo **Video** adjuntando **`GTA6_GTX1060_UltraPotato_X.mp4`** (está en tu carpeta `Downloads`, dura 18s limpios sin bordes negros ni 46s de pantalla negra!) o **Images & Video** con las 3 capturas con HUD (`01-prision-8fps-gtx1060.jpg`, `02-prision-celda-limpia.jpg`, `03-pasillo-prision-guardia.jpg`), y pegá el texto completo en el cuerpo o en el primer comentario fijado. En Reddit los posts con **datos reales + métricas exactas + honestidad técnica** (sin vender humo) son los que explotan en upvotes.

---

## 1. Versión en INGLÉS — Para `r/pcgaming`, `r/lowendgaming`, `r/nvidia` o `r/emulation`

### Título sugerido (elegí el que más te guste):
- **Opción A (la más viral para `r/lowendgaming` / `r/nvidia`):**
  `A 10-year-old GTX 1060 6 GB (2016) refused to die: we pushed VIctory (Xbox Series → PC compatibility layer) from 1.8 FPS & 6-second freezes to 6–10 FPS in "Ultra Potato" mode on 6 GB VRAM / 16 GB RAM`
- **Opción B (técnica y directa para `r/pcgaming` / `r/emulation`):**
  `[Benchmarks + Open-Source Fork] Squeezing 4× more FPS on a 2016 GTX 1060 6 GB (no Mesh Shaders, no RT, no DLSS) running the Xbox Series compatibility layer VIctory`

### Cuerpo del post (EN):
Everyone wrote off the **2016 NVIDIA GTX 1060 6 GB (Pascal)** — no hardware Mesh Shaders, no `SV_Barycentrics`, no Ray Tracing, no DLSS, and only 6 GB of GDDR5 — especially when paired with a **6-core i5-8400** and **16–20 GB of RAM**.

Out of the box on stock `GabeGTA6` / `VIctory`, the prison scene crawled at **1.8–2.2 FPS (`313–500 ms` GPU time)**, spiked up to **28 GB RAM**, and froze for **6.0 seconds** on `MakeResident` calls before crashing with TDR/OOM.

Instead of giving up, we built **[VIctory-GTX1060-ES — ULTRA POTATO Edition](https://github.com/Lanza17/VIctory-GTX1060-ES)** (100% open-source GPL-3.0, zero game files included — bring your own legal dump), combining the best low-VRAM/low-RAM Rust optimizations from 8+ community forks (`GabeGTA6`, `VIctory-LITE`, `ScarlettPort`, `VIctory-Hydra`, `VIctory-Neo`, `Victory-4080Super`, `VIctory-NVIDIA`, `victory-tapin`) plus surgical pass trimming tuned specifically for 6 GB Pascal cards.

### Real, verified numbers on a 2016 GTX 1060 6 GB + Core i5-8400 (Series S 720p profile, live HUD)

| Metric | Stock `GabeGTA6` (GTX 1060) | **VIctory-GTX1060-ES (Ultra Potato)** | Real Gain |
| :--- | :---: | :---: | :---: |
| **Interactive prison gameplay FPS** | 1.8 – 2.2 FPS | **6.0 – 8.4 FPS (peaks 10 FPS)** | **~4× faster** |
| **3D scene GPU frame time** | 313 – 500 ms | **84.9 – 109.1 ms** | **-73% GPU time** |
| **Draw calls / frame** | 5,500 – 8,057 draws | **1,406 – 3,010 draws** | **-60% to -78%** |
| **Worst `MakeResident` hitch** | 6,028.2 ms (6 sec freeze) | **61.7 ms** | **97× less stutter** |
| **Local VRAM usage (6 GB physical)** | 4.6 – 4.9 / 5.0 GiB | **3.9 – 4.5 / 5.0 GiB** | **Safe headroom** |
| **System RAM usage** | 19.3 – 28.0 GiB (OOM) | **17.3 – 18.4 GiB** *(runs on 16 GB + SSD pagefile)* | **0 OOM crashes** |
| **Visual artifacts / green blotches** | Black faces / broken passes | **Clean 3D scene & KBM controls** | **Fixed** |
| **Crashes (480s+ test runs)** | Frequent TDR / OOM | **0 crashes** | **Stable** |

### What actually moved the needle (no placebo tweaks)
1. **Freeing VRAM first, then using it to escape PCIe:** After capping albedo textures to `512px` / aux maps to `256px`, switching pool blocks to `16 MiB`, and sweeping dead render targets, we had ~1 GB of unused GDDR5. Moving hot geometry/constant windows from the PCIe bus (~10 GB/s) into local GDDR5 (`VICTORY_CARD_WINDOWS_MB=1024`, 192 GB/s) dropped GPU time from `140 ms` straight down to `85–99 ms`.
2. **Killing 6-second hitches & 16 GB RAM OOMs:** Bounded DXIL cache (`16 MiB`), `prelude_pool` command-list reuse, `ScarlettPort`'s `commit_tight()` hysteresis (>85% Windows commit trims idle host lists `512 → 32`, freeing ~350 MB commit), instant forgetting of freed `PLACED_TEXTURES`, and `VICTORY_FREED_COPIES=drop`.
3. **Unblocking a 6-core CPU:** Native AVX2/FMA/BMI2 build, single-page `K32QueryWorkingSetEx` write-fault queries (~6× less CPU than `VirtualQuery`), 32 per-thread retired-object queues (`VIctory-Neo`), and lock-free descriptor slot waiting (`VIctory-Hydra`).
4. **Surgical "Ultra Potato" pass trimming (without breaking GI/characters):** Skipping shadow-caster geometry, 3D volumetrics, raymarched SSR, bloom, and the infamous 149-barrier `CS_ProjDecalReduceClassification` — while **never** touching `CS_GenerateShadowMasks`, `CS_ScreenProbes_TemporalResolve`, `CS_SSSResolve`, or `Alpha` (which cause green/black character artifacts when skipped).

### Total honesty upfront
Yes, **6–10 FPS** is still a slide-show compared to a modern RTX card — nobody is pretending a 10-year-old GTX 1060 runs a next-gen Xbox Series translation layer at 60 FPS. The point is proving what real low-level engineering can squeeze out of hardware everyone declared dead, and giving **GTX 1060 / 1660 / RTX 2060 / 3050** and **16 GB RAM** users a clean, crash-free, 1-click open-source build (and on GTX 1660 Super / RTX 2060 / 3060, these exact optimizations scale much higher!).

**Repo (GPL-3.0, source + 1-click launcher, NO game files):** https://github.com/Lanza17/VIctory-GTX1060-ES

Happy to answer any technical questions about the D3D12 / Pascal bottlenecks or share what regressed during testing (spoiler: dropping `VICTORY_WINDOW_KB` to `1024` actually caused 91,000 `MakeResident` calls and a 6.2s stall on Pascal!).

---

## 2. Versión en ESPAÑOL — Para `r/Argaming` o `r/JugARG`

### Título sugerido:
`Resucitamos una GTX 1060 6 GB de 2016 (10 años) con un fork open-source "Modo ULTRA POTATO" de VIctory: pasamos de 1.8 FPS y freezes de 6 segundos a 6–10 FPS reales con 0 crashes y 16 GB RAM`

### Cuerpo del post (ES):
Todos daban por jubilada a la inmortal **NVIDIA GTX 1060 6 GB (Pascal, 2016)** —sin Mesh Shaders por hardware, sin Ray Tracing, sin DLSS y con solo 6 GB de VRAM— acompañada de un **i5-8400 de 6 núcleos** y **16–20 GB de RAM**.

Con el build base (`GabeGTA6` / `VIctory`), caminar por la prisión iba a **1.8–2.2 FPS (`313–500 ms` de GPU)**, se comía hasta **28 GB de RAM** y metía congelamientos de **6 segundos** hasta crashear por TDR u OOM.

Así que nos pusimos a laburar en serio y armamos **[VIctory-GTX1060-ES — Edición ULTRA POTATO](https://github.com/Lanza17/VIctory-GTX1060-ES)** (100% open-source GPL-3.0, sin ningún archivo del juego — cada uno usa su copia), integrando las mejores optimizaciones de 8+ forks de la comunidad (`GabeGTA6`, `VIctory-LITE`, `ScarlettPort`, `VIctory-Hydra`, `VIctory-Neo`, `Victory-4080Super`, `VIctory-NVIDIA`, `victory-tapin`) + recorte quirúrgico de shaders pesados pensado para **placas viejas de 6 GB VRAM y PCs de 16 GB RAM**.

### Benchmarks reales en GTX 1060 6 GB + Core i5-8400 (HUD en vivo, sin humo)
- **FPS en gameplay interactivo (prisión):** `1.8–2.2 FPS` → **`6.0–8.4 FPS` (picos de `10 FPS`)** — **~4× más rápido**
- **Tiempo de GPU:** `313–500 ms` → **`84.9–109.1 ms`** (**-73%**)
- **Draw calls por frame:** `8,057` → **`1,406–3,010 draws`**
- **Peor tirón (`MakeResident`):** `6,028 ms` (6 seg) → **`61.7 ms`** (**97× menos stutter**)
- **VRAM local (6 GB):** estable en **`3.9–4.5 / 5.0 GiB`** con margen libre
- **RAM:** de `28 GB` (OOM) a **`17.3–18.4 GB`** (anda en **16 GB RAM + Pagefile en SSD** con **0 crashes** en pruebas de 8+ minutos)

### Honestidad brutal
Obvio que **6–10 FPS** en una placa de hace 10 años emulando Mesh Shaders por compute no es para pasarse el juego a 60 FPS — nadie vende humo acá. Lo loco es pasar en 24 horas de un slideshow roto de 1.8 FPS con caras negras y freezes de 6 segundos a **gameplay 3D limpio, teclado+mouse estilo GTA V, 4× más rápido y 0 crashes** en la GPU más mítica de la historia de Steam. Y si tenés una **GTX 1660 Super / RTX 2060 / RTX 3050 / 3060**, todas estas optimizaciones escalan todavía más alto.

El repo tiene lanzador 1-clic en español (Ultra Potato y Equilibrado) y toda la documentación técnica de qué sirvió y qué empeoró el rendimiento:
🔗 **https://github.com/Lanza17/VIctory-GTX1060-ES**

¡Si alguien lo prueba en otra placa humilde (1060, 1650/1660, 2060, 3050) tiren sus números abajo que seguimos metiendo optimizaciones de VRAM y estabilidad visual! 🥔🫡
