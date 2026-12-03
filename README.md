<div align="center">

# Footer Designs

**Five modern, responsive HTML & CSS website footers. Free, dependency-free, copy-paste ready.**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Validate](https://github.com/sachinrajsharma/Footer-Designs-/actions/workflows/validate.yml/badge.svg)](https://github.com/sachinrajsharma/Footer-Designs-/actions/workflows/validate.yml)
![Dependencies: none](https://img.shields.io/badge/dependencies-none-brightgreen)
![PRs welcome](https://img.shields.io/badge/PRs-welcome-orange.svg)

[Live gallery](https://sachinrajsharma.github.io/Footer-Designs-/) · [Customisation guide](docs/CUSTOMIZATION.md) · [Contributing](CONTRIBUTING.md)

</div>

---

## Overview

A curated collection of production-quality website footers written in plain HTML and CSS. Each design is a self-contained
folder: copy two files into your project, change a handful of CSS variables, and ship.

- **Zero dependencies** — no frameworks, no build step, no JavaScript, no CDN requests.
- **Responsive** — every design adapts from desktop down to mobile breakpoints.
- **Themeable** — colours, radii, spacing and fonts are exposed as CSS custom properties at the top of each stylesheet.
- **System font stack** — fast loading and no layout shift from web fonts.
- **MIT licensed** — free for personal and commercial use, no attribution required.

## The designs

| # | Design | Style | Folder |
|---|--------|-------|--------|
| 01 | **Floating Glassmorphic Card** | Dark, frosted-glass card with an ambient gradient glow and live status badge | [`footers/01-glassmorphic-card`](footers/01-glassmorphic-card) |
| 02 | **Massive Editorial Typography** | Bold, high-contrast agency look with a large call-to-action and back-to-top control | [`footers/02-editorial-typography`](footers/02-editorial-typography) |
| 03 | **Multi-Column SaaS & Newsletter Hub** | Clean light layout with newsletter sign-up banner and five-column directory | [`footers/03-saas-newsletter-hub`](footers/03-saas-newsletter-hub) |
| 04 | **Kinetic Wave & Organic Curve** | Animated multi-layer SVG wave divider (respects `prefers-reduced-motion`) | [`footers/04-kinetic-wave`](footers/04-kinetic-wave) |
| 05 | **Bento-Grid Modular** | Modular tile layout on a 12-column grid with hover states | [`footers/05-bento-grid`](footers/05-bento-grid) |

### Previews

<table>
  <tr>
    <td align="center"><b>01 · Glassmorphic Card</b><br><img src="docs/screenshots/01-glassmorphic-card.png" alt="Glassmorphic card footer" width="420"></td>
    <td align="center"><b>02 · Editorial Typography</b><br><img src="docs/screenshots/02-editorial-typography.png" alt="Editorial typography footer" width="420"></td>
  </tr>
  <tr>
    <td align="center"><b>03 · SaaS & Newsletter Hub</b><br><img src="docs/screenshots/03-saas-newsletter-hub.png" alt="SaaS newsletter footer" width="420"></td>
    <td align="center"><b>04 · Kinetic Wave</b><br><img src="docs/screenshots/04-kinetic-wave.png" alt="Kinetic wave footer" width="420"></td>
  </tr>
  <tr>
    <td align="center" colspan="2"><b>05 · Bento Grid</b><br><img src="docs/screenshots/05-bento-grid.png" alt="Bento grid footer" width="420"></td>
  </tr>
</table>

## Quick start

```bash
git clone https://github.com/sachinrajsharma/Footer-Designs-.git
cd Footer-Designs-
```

Open any `footers/<design>/index.html` in your browser to preview it, or serve the whole gallery locally:

```bash
python -m http.server 8000   # then visit http://localhost:8000
```

### Using a footer in your project

1. Copy the `<footer>…</footer>` block from the design's `index.html` into your page.
2. Copy `style.css` into your project (or merge its rules into your own stylesheet) and link it.
3. Edit the variables in the `:root` block at the top of the stylesheet to match your brand.
4. Replace the placeholder brand name, text and `#` links with your own.

> Each demo stylesheet also contains a small base reset and `.demo-content` / `body` rules used only to preview the footer
> at the bottom of the page. Remove or adapt those when merging into an existing site.

See the [customisation guide](docs/CUSTOMIZATION.md) for details.

## Repository structure

```
.
├── footers/
│   ├── 01-glassmorphic-card/       index.html + style.css
│   ├── 02-editorial-typography/
│   ├── 03-saas-newsletter-hub/
│   ├── 04-kinetic-wave/
│   └── 05-bento-grid/
├── docs/
│   ├── CUSTOMIZATION.md
│   └── screenshots/
├── scripts/validate.sh             structure checks used by CI
├── .github/                        workflows, issue & PR templates
├── index.html                      gallery landing page (GitHub Pages)
├── CONTRIBUTING.md
├── CHANGELOG.md
└── LICENSE
```

## Browser support

Targets current evergreen browsers (Chrome, Edge, Firefox, Safari). Design 01 uses `backdrop-filter`, which degrades
gracefully to a translucent surface where unsupported.

## Contributing

New footer designs, accessibility improvements and bug fixes are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md)
and follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## License

Released under the [MIT License](LICENSE). Use it anywhere, for free.

If this saved you time, a ⭐ on the repo is much appreciated.
