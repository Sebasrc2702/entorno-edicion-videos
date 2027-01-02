# Plantilla base — Reels Vertical 9:16 (`1080×1920`, `30 fps`)

Plantilla reutilizable bajo el estándar definido en `.agents/skills/editor-reels-sebastian/SKILL.md`.

## Características incluidas
- **Pantalla partida 50/50 edge-to-edge:** `width: 100%`, `height: 50%`, `border-radius: 0`, sin márgenes exteriores ni pastillas superiores.
- **Posición de cámara modular (`cameraPosition`):** soporta `"top"`, `"bottom"` y `"fullscreen"` vía variable de composición, además del helper `window.__switchReelLayout(tl, segundo, modo)` para alternar layouts dentro de un mismo video.
- **Gancho visual 0–2 s:** `pantalla.mp4` ya en movimiento bajo velo oscuro `#0B0F1A` + grano estático sutil, titular grueso con escala + `blur-to-sharp` y subrayado animado `#4b8cf7` en palabra clave en serifa cursiva.
- **Subtítulos centrados:** flotando en `top: 50%` sobre la línea divisoria, palabra activa en `#4b8cf7`.
- **SFX locales preparados:** slots para `whoosh-short.mp3`, `whoosh.mp3`, `click-soft.mp3` y `pop.mp3` (sin música de fondo por defecto).

## Uso rápido
1. Crea un workspace nuevo:
   ```bash
   ./scripts/nuevo_video.sh mi_nuevo_reel
   ```
2. Copia esta plantilla dentro de `workspaces/XX_mi_nuevo_reel/proyecto/` y coloca ahí `assets/cam.mp4`, `assets/screen.mp4`, `assets/gsap.min.js`, tus assets visuales y los SFX de `.agents/skills/media-use/audio/assets/sfx/`.
3. Ajusta `cameraPosition`, duraciones, zooms y subtítulos en `index.html`, `compositions/overlays.html` y `compositions/captions.html`.
