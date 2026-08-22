# ZBrush Academy

> Plataforma web educativa para dominar ZBrush — desde Hard Surface hasta malla base orgánica para personajes. Dos guías interactivas, 100% estáticas, listas para desplegar en cualquier hosting.

[![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=flat&logo=html5&logoColor=white)]()
[![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=flat&logo=css3&logoColor=white)]()
[![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=flat&logo=javascript&logoColor=black)]()
[![ZBrush](https://img.shields.io/badge/ZBrush-0a0a0f?style=flat)]()
[![License: MIT](https://img.shields.io/badge/License-MIT-6366f1.svg)]()

---

## Vista previa

### 1 · Hard Surface Techniques (`index.html`)
Guía completa de modelado hard surface: ZModeler, Panel Loops, Dynamesh, Live Boolean, Gizmo 3D, Surface Noise, IMM Brushes, ZRemesher y workflow profesional.

![Hard Surface - Hero y navegación](docs/screenshot-index.png?raw=true)

### 2 · Malla Base para Personajes (`malla-base-personajes.html`)
Flujo de 12 pasos de un cubo a rostro animable: bloqueo anatómico, Dynamesh, Close Holes, ZRemesher Guides y Project All.

![Malla Base - Hero y progreso](docs/screenshot-malla.png?raw=true)

---

## Propósito del proyecto

**ZBrush Academy** nace para resolver un problema concreto: la documentación oficial de ZBrush es densa y fragmentada. Este proyecto condensa dos flujos profesionales en guías web interactivas:

| Guía | Problema que resuelve | Resultado esperado |
|------|-----------------------|--------------------|
| **Hard Surface** | Bordes sin definición, booleanas destructivas, topología caótica | Piezas mecánicas / armaduras con topología limpia y detalles no destructivos |
| **Malla Base Personajes** | Rostros sin proporción anatómica ni topología animable | Base genérica quad-dominante lista para sculpt de parecido y rig facial |

Ambas guías comparten filosofía: **primero forma, después detalle, al final topología**.

---

## Tecnologías

### Core — Zero dependencias de build

| Tecnología | Uso | Por qué |
|------------|-----|---------|
| **HTML5 semántico** | Estructura | SEO + accesibilidad (`<section>`, `<article>`, `scroll-margin`) |
| **CSS3 moderno** | Estilo | Variables CSS, `backdrop-filter`, `grid`, `clamp()`, animaciones `keyframes`, sin framework |
| **JavaScript vanilla** | Interactividad | Tabs, progreso persistente, `IntersectionObserver`, `localStorage` — 0 KB de JS de terceros |
| **Inter + JetBrains Mono** | Tipografía | `fontsource` vía CDN, fallback `system-ui` |

### Detalles técnicos por página

**`index.html` — Hard Surface (12 secciones)**
- `sticky` nav con `backdrop-filter: blur(20px)` y scroll-spy
- Grid responsive `repeat(auto-fit, minmax(300px,1fr))`
- Workflow diagram con `flex` + arrows, comparison tables, `kbd` styling
- Tabs vanilla (`data-tab` + `.active`), reveal on scroll

**`malla-base-personajes.html` — Malla Base (12 pasos / 5 fases)**
- Sidebar `position: sticky` con fases colapsables y `step-link.done/active`
- Hero con `radial-gradient` + grid pattern `mask-image`, imagen SVG generada por JS
- `proportion-diagram` con SVG inline (tercias/quintas)
- `localStorage` key `zbrush-progress` → `toggleStep()` / `updateProgress()` / `resetProgress()`
- `IntersectionObserver` (`threshold:0.3`, `rootMargin:'-100px 0px -50% 0px'`) para highlight de paso activo

### Favicons

Generados con **Python + Pillow** (`12.2.0`), exportados en 4 formatos por sitio:

```
favicon.svg / favicon.ico / favicon-32.png / favicon-180.png           # Hard Surface (indigo #6366f1)
favicon-malla.svg / favicon-malla.ico / favicon-malla-32.png / -180.png # Malla Base (naranja #ff6b35)
```

Incluyen `apple-touch-icon` y `image/svg+xml` para navegadores modernos.

### Infraestructura

- **Servidor local:** `python -m http.server 8001` (ver `start.bat`)
- **Screenshots:** `patchright` (Playwright fork) vía skill `browser-automation`
- **Fonts CDN:** `cdn.jsdelivr.net/npm/@fontsource/*`
- **Hosting compatible:** GitHub Pages, Netlify, Vercel, cualquier estático — no requiere build

---

## Estructura del proyecto

```
HardSurfaces/
├── index.html                      # Guía Hard Surface (1835 líneas)
├── malla-base-personajes.html      # Guía Malla Base (1555 líneas, 12 pasos)
├── codigopagina2.txt               # Fuente original malla base (backup)
├── favicon*.{svg,ico,png}          # 8 favicons (2 sets)
├── docs/
│   ├── screenshot-index.png        # Captura Hard Surface (hero + nav)
│   └── screenshot-malla.png        # Captura Malla Base (hero + progreso)
├── start.bat                       # Launcher Windows (python http.server)
└── README.md
```

---

## Instalación y uso

### Opción 1 — Doble clic (Windows)

```bat
start.bat
# abre http://localhost:8000/index.html
```

### Opción 2 — Manual

```bash
# Python 3.14+ requerido
python -m http.server 8001
# http://localhost:8001/                          -> Hard Surface
# http://localhost:8001/malla-base-personajes.html -> Malla Base
```

### Opción 3 — VS Code Live Server

Click derecho en `index.html` → *Open with Live Server*.

No hay `npm install`, no hay bundler. Clonar y abrir.

---

## Navegación

| Página | Ruta | Secciones |
|--------|------|-----------|
| Hard Surface | `/` | Intro → ZModeler → Panel Loops → Dynamesh → Live Boolean → Gizmo → Surface Noise → IMM → ZRemesher → Polish → Workflow → Tips |
| Malla Base | `/malla-base-personajes.html` | Fase 1 Preparación (1-3) → Fase 2 Bloqueo (4-6) → Fase 3 Escultura (7-8) → Fase 4 Topología (9-11) → Fase 5 Final (12) |

Progreso de la guía Malla Base persiste en `localStorage` y es reiniciable desde la topbar.

---

## Roadmap

- [ ] Modo claro / oscuro
- [ ] Búsqueda en página (`Ctrl+K`)
- [ ] Exportar progreso a PDF
- [ ] Tercera guía: *Texturizado y Polypaint*

---

## Licencia

MIT — úsalo, modifícalo y compártelo. Si te sirvió, deja una ⭐ en el repo.

---

<p align="center">
  Hecho con <code>HTML</code> + <code>CSS</code> + <code>JS</code> puro — sin frameworks, sin atajos.<br>
  <sub>ZBrush Academy · 2026</sub>
</p>
