---
name: editor-reels-sebastian
description: >-
  Edita y renderiza videos verticales 9:16 (1080x1920) para Reels y TikTok con
  el estilo técnico minimalista de Sebastian usando únicamente las skills locales
  de HyperFrames y GSAP. Activar cuando el usuario pida crear, probar, rehacer o
  ajustar un reel vertical desde grabaciones de OBS en workspaces/.
---

# Editor de Reels 9:16 — Estándar de Sebastian

Usa **únicamente** las skills locales de este repositorio (`.agents/skills/` de
HyperFrames, GSAP y SFX locales de `media-use`) y toma como base la plantilla
reutilizable de [templates/reels-vertical/](../../../templates/reels-vertical/).
Antes de construir efectos nombrados desde cero, consulta el catálogo local de
HyperFrames (`grain-overlay`, `titlecard-calm`, `shared-axis-y`,
`caption-editorial-emphasis`).

## 1. Gestión de carpetas y flujo obligatorio de producción

1. **Regla de creación de workspace (`scripts/nuevo_video.sh`):**
   - Si el usuario pide un video **NUEVO** sin especificar carpeta, ejecuta
     primero `./scripts/nuevo_video.sh <nombre_corto>` antes de procesar
     archivos; eso crea automáticamente
     `workspaces/XX_<slug>/{input,assets,output,referencias}` con el siguiente
     número correlativo en dos dígitos.
   - Si el usuario indica una carpeta existente (p. ej. `01_primer_video`) o
     sigue iterando sobre el mismo proyecto en el mismo chat, trabaja dentro de
     esa misma carpeta sin crear otra.
2. **Inspeccionar el workspace real antes de planear:** revisa
   `workspaces/<proyecto>/input/` y `workspaces/<proyecto>/assets/`. Comprueba si
   OBS grabó archivos separados (`bruto.mp4` + `pantalla.mp4`) o un solo video
   combinado con cámara PiP (si es combinado, extrae ambos encuadres con `ffmpeg`
   centrando el rostro y la zona legible de pantalla).
3. **Gate obligatorio antes de renderizar:**
   - Propón siempre un **plan breve segundo a segundo** y espera confirmación
     explícita (`"Adelante"`) antes de renderizar.
   - Haz siempre primero una **prueba de 10 segundos**
     (`workspaces/<proyecto>/output/prueba_10s.mp4`) antes de producir el video
     completo.
4. **Validación visual antes y después del render:**
   - Ejecuta `hyperframes check --safe-zone reels --json` hasta lograr **0 errores**.
   - Genera `hyperframes snapshot` en los beats clave (intro, zooms con subrayado,
     entrada de assets y subtítulos) e inspecciona visualmente las imágenes para
     confirmar que ningún subrayado esté desfasado y que la cara nunca quede tapada.
   - Al terminar el render, confirma duración y resolución con `ffprobe` e
     inspecciona fotogramas decodificados del `.mp4` final.

## 2. Layout vertical edge-to-edge y cámara modular (`1080x1920`, `30 fps`)

- **Pantalla partida 50/50 edge-to-edge:**
  - Dos paneles absolutos de `width: 100%` (`1080px`) y `height: 50%` (`960px`).
  - `border-radius: 0`, **cero márgenes exteriores, cero padding y cero fondo vacío**
    alrededor de los videos.
  - Línea fina divisoria (`1–2px`) en `y = 960px` (`rgba(75, 140, 247, 0.55)`).
  - **Sin pastillas ni etiquetas flotantes** arriba de la pantalla.
- **Posición de cámara modular e intercambiable (`top` | `bottom` | `fullscreen`):**
  - Parte de [templates/reels-vertical/index.html](../../../templates/reels-vertical/index.html),
    que expone `cameraPosition` (`"top"` | `"bottom"` | `"fullscreen"`) en
    `data-composition-variables` y en `data-camera-position` de `#root` y
    `compositions/overlays.html`.
  - `#cam-stage` (`bruto.mp4`, `object-fit: cover`, recortado y centrado en el
    rostro) y `#content-stage` (`pantalla.mp4` + subrayados) pueden
    intercambiarse con una sola variable **y también alternarse en segundos
    exactos dentro del mismo video** animando `y` / `clipPath` / `opacity` con
    GSAP (por ejemplo: arrancar `fullscreen` cámara o `top`, pasar a `bottom` o
    `fullscreen` pantalla en un beat puntual).
  - Regla de HyperFrames: los hosts en `index.html` con `data-start` ocupan el
    lienzo completo (`1080x1920`); dentro de `compositions/overlays.html` ancla
    un `#content-overlay-slot` (`1080x960`) en `top: 960px` (cámara `top`) o
    `top: 0` (cámara `bottom`).

## 3. Gancho visual en la intro (`0.0 s – 2.0 s`)

- **Nunca** usar un fondo negro plano genérico en los primeros 2 segundos.
- En la mitad de contenido (`0–2 s`), reproduce `pantalla.mp4` ya en movimiento
  suave (o una mini animación minimalista de terminal/código con GSAP) bajo un
  velo oscuro semitransparente `#0B0F1A` + grano fino estático (sin parpadeo).
- Encima, muestra un título grande y grueso de alto contraste (`Inter 900`) con
  la palabra clave en **serifa cursiva** (`Playfair Display italic`), entrada
  dinámica GSAP (**escala + `blur-to-sharp`**) y **subrayado animado en `#4b8cf7`**
  (`scaleX: 0 → 1`) sobre la palabra clave.
- Al llegar al segundo 2, retira el rótulo y despeja suavemente el velo oscuro
  para continuar sobre `pantalla.mp4` sin corte brusco.

## 4. Ritmo, cortes de audio y dinámica visual

- **Audio limpio a velocidad natural (`1.0x`):** detecta y recorta silencios
  iniciales, pausas muertas entre frases y cualquier muletilla o palabra repetida
  (p. ej. *"de... de edición"*). Escucha el corte con `read_file` antes de
  construir los subtítulos para validar cortes limpios y timestamps exactos.
- **Cambio visual cada 1–2 segundos:**
  - Nunca dejes la captura de pantalla completa estática: aplica **zooms
    agresivos y legibles** (`scale: 1.3–1.85`) directo al bloque de código,
    terminal o ruta relevante.
  - Dibuja subrayados finos en `#4b8cf7` (`scaleX: 0 → 1`) justo debajo del
    texto/código relevante en la palabra exacta en que se menciona.
  - Añade sutiles punch-ins de cámara (`scale: 1.0 → 1.05`) en cambios de beat.
- **Integración de assets (`workspaces/<proyecto>/assets/`):**
  - Al mencionar un concepto con asset (p. ej. `skills.jpg`), entra y sale rápido
    con GSAP (`power4.out` / `power3.in`) en la mitad de contenido.
  - Enmárcalo en una tarjeta oscura limpia (fondo degradado `#0B0F1A`, borde fino
    `#4b8cf7`, sombra profunda y máscara circular/suavizada si la imagen trae
    fondo blanco) para que nunca parezca un bloque blanco brusco ni tape el rostro.
- **SFX y música:**
  - Usa SFX locales suaves de `.agents/skills/media-use/audio/assets/sfx/`
    (`whoosh-short.mp3`, `whoosh.mp3`, `click-soft.mp3`, `pop.mp3`) a volumen
    bajo (`0.20–0.32`), con `id` único y `data-duration` igual a la duración real
    del archivo.
  - **Sin música de fondo**, salvo petición explícita del usuario.

## 5. Identidad visual y subtítulos

- **Paleta y tipografía:** fondo oscuro `#0B0F1A` con grano estático sutil
  (`opacity ~0.045`, sin animación parpadeante), un solo color de acento
  `#4b8cf7`, líneas finas editoriales, `Inter` (titulares/subtítulos),
  `Playfair Display italic` (palabras clave) y `JetBrains Mono` (kickers).
  **Prohibido:** stickers, emojis, pastillas/badges decorativos y efectos que
  parpadeen.
- **Subtítulos:**
  - Frase normal (sin mayúsculas forzadas) dentro de caja oscura semitransparente
    (`rgba(11, 15, 26, 0.90)` con borde fino sutil) y palabra activa resaltada en
    `#4b8cf7`.
  - Flotando exactamente sobre la línea divisoria central en modo split
    (`.caption-anchor` fijo con `top: 50%; transform: translateY(-50%)`, sin
    animar ese contenedor con GSAP para cumplir el contrato de HyperFrames) sin
    separar las mitades ni tapar jamás el rostro.
  - Montados en `compositions/captions.html` con `data-track-kind="captions"` y
    hard-kill (`opacity: 0, visibility: "hidden"`) al cierre de cada grupo.

## 6. Reglas técnicas (HyperFrames + GSAP offline)

- Copia `gsap.min.js` local a `assets/gsap.min.js` dentro del proyecto (no usar
  CDN) para que `check`, `snapshot` y `render` funcionen 100% offline.
- Re-codifica los clips recortados con
  `-r 30 -g 30 -keyint_min 30 -movflags +faststart` para evitar avisos de
  keyframes dispersos en el compilador de HyperFrames.
- Usa `gsap.fromTo()` dentro de sub-composiciones, nunca animes `display`,
  `visibility` ni `autoAlpha` sobre elementos `.clip`, y mantén todo proyecto y
  render dentro de `workspaces/` (ignorado por Git).
