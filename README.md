# entorno-edicion-videos

Ecosistema de **edición de videos como código (Video-as-Code)** orientado a un portafolio técnico de desarrollo de software. Diseñado para transformar grabaciones de OBS (cámara/voz + captura de pantalla) en reels verticales y demos técnicas reproducibles mediante un enfoque híbrido: **código, plantillas y skills versionados en Git; grabaciones y recursos pesados únicamente en local**.

## Arquitectura del ecosistema

- **Orquestación con agente y skills (`.agents/skills/`):** El flujo de edición se coordina mediante un agente de IA equipado con skills locales del proyecto (`hyperframes` y `gsap-skills`), asegurando consistencia visual, buenas prácticas de animación y generación reproducible de escenas.
- **Renderizado con HyperFrames:** Composición declarativa de video basada en tecnologías web (HTML/CSS/JS), combinando grabaciones de OBS, overlays de código, títulos y transiciones para exportar video final con FFmpeg/Chromium.
- **Animaciones con GSAP:** Control preciso de líneas de tiempo, tipografía cinética, callouts técnicos y microinteracciones sincronizadas con la narración.
- **Separación estricta entre Git y workspaces locales:**
  - **En Git (versionado):** `.agents/skills/`, `templates/`, `scripts/`, `.gitignore` y documentación.
  - **Solo en local (ignorado por Git):** `workspaces/` (entradas crudas de OBS, assets locales, referencias y renders finales) así como archivos multimedia pesados (`*.mp4`, `*.mov`, `*.mkv`, `*.wav`, `*.mp3`).

## Estructura del repositorio

```text
.
├── .agents/
│   └── skills/                 # Skills locales del proyecto (HyperFrames, GSAP)
├── templates/
│   ├── reels-vertical/         # Plantillas 9:16 para clips cortos técnicos
│   └── demos-portafolio/       # Plantillas 16:9 para demos de arquitectura y proyectos
├── scripts/                    # Utilidades de automatización (preprocesado OBS, render, etc.)
└── workspaces/                 # Ignorado en Git: proyectos y medios pesados en local
    └── 01_primer_video/
        ├── input/              # Grabaciones originales de OBS (cámara/voz + pantalla)
        ├── assets/             # Recursos gráficos, capturas y audio propios del video
        ├── output/             # Exportaciones y renders finales
        └── referencias/        # Guiones, notas o videos de referencia locales
```

## Flujo de trabajo rápido

1. Coloca tus grabaciones de OBS en `workspaces/<proyecto>/input/`.
2. Usa una plantilla de `templates/` como base o pide al agente que componga las escenas usando las skills de `.agents/skills/`.
3. Exporta el render final en `workspaces/<proyecto>/output/`.
4. Versiona únicamente cambios en plantillas, scripts o configuración; el contenido de `workspaces/` permanecerá fuera del historial de Git.
