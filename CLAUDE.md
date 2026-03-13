# CLAUDE.md — Project Guide

This repo contains Reveal.js presentations for Vakamo Inc, hosted on GitHub Pages.

## Project Structure

- Root `index.html` is the landing page listing all presentations as cards
- Each presentation lives in its own folder (e.g. `wap/`) with `index.html`, `styles.css`, and assets
- No build step — pure HTML/CSS/JS served statically
- Reveal.js 5.1.0 loaded from CDN: `https://cdn.jsdelivr.net/npm/reveal.js@5.1.0`

## Design System

### Color Palette
```
--primary:        #0097fb   (accent blue)
--bg-dark:        #091f34   (slide background)
--bg-card:        #1e3448   (card/panel bg)
--card-bg:        rgba(30, 52, 72, 0.5)  (translucent cards)
--text-light:     #bcd4eb   (primary text)
--text-muted:     #8da5ba   (secondary text)
--text-dim:       #5d7389   (subtle/footer text)
--metadata:       #1e857d   (teal — metadata layer)
--manifest-list:  #8da5ba   (gray — manifest list layer)
--manifest:       #dea01e   (gold — manifest layer)
--parquet:        #de1f1f   (red — data files layer)
```

### Typography
- Font stack: `'Segoe UI', system-ui, -apple-system, sans-serif`
- Slide headings: white `#fff`
- Body text: `#bcd4eb`
- Muted/secondary: `#8da5ba`

### Branding
- Footer on every slide: Lakekeeper logo (left), "Vakamo Inc" (center)
- Title slide includes `presented by Vakamo Inc`
- Footer is hidden in print-pdf mode

## Reveal.js Configuration
```js
Reveal.initialize({
  hash: true,
  width: 1280,
  height: 720,
  pdfSeparateFragments: false
});
```

## Slide Conventions

- Use `data-nav-title="Title"` on each `<section>` for the hamburger menu
- Fragments use `class="fragment"` with optional `data-fragment-index`
- Diagrams use CSS-only arrows (border triangles), not SVG
- Takeaway/summary slides use `font-size: 0.7em` on the section
- Keep slides content-light — prefer visuals and keywords over paragraphs

## PDF Export

Each presentation should include a PDF export button:
```html
<button id="pdf-export" title="Export to PDF">⬇ PDF</button>
```
- Opens `?print-pdf` which triggers Reveal.js print layout
- Uses `window.print()` after a 1s delay
- Requires `print-color-adjust: exact` CSS for proper backgrounds
- Footer is hidden via `.print-pdf #slide-footer { display: none !important; }`

## QR Codes

Generated with Python `segno`:
```python
import segno
qr = segno.make("https://url", error="h")
qr.save("qr-name.svg", dark="#bcd4eb", light="#091f34", scale=4)
```

## Custom Navigation

Hamburger menu (☰) in top-left overlay:
- Built from `data-nav-title` attributes on `<section>` elements
- Vanilla JS — no dependencies
- Sits at `z-index: 200`

## Things to Watch

- Footer z-index is 10; Reveal controls are pushed up with `bottom: 44px` to avoid overlap
- Diagram nodes use compact padding (`14px 8px` or `12px 4px`) to prevent overflow on 1280×720
- `.print-pdf` class on `<html>` activates print-specific styles — test PDF after any layout changes
- Each presentation is self-contained — don't create shared CSS/JS across folders
