# Presentations — Vakamo Inc

Reveal.js-based presentations hosted on GitHub Pages.

**Live:** [vakamo-labs.github.io/presentations](https://vakamo-labs.github.io/presentations/)

## Structure

```
presentations/
├── index.html              # Landing page (lists all presentations)
├── README.md
├── CLAUDE.md               # AI assistant project guide
├── wap/                    # Apache Iceberg — WAP & Restore
│   ├── index.html          # Reveal.js presentation
│   ├── styles.css          # All custom styles
│   ├── lakekeeper-logo.svg # Footer logo
│   └── qr-*.svg            # QR code assets
└── <next-topic>/           # Future presentations go here
```

## Creating a New Presentation

1. **Create a folder** at the repo root with a short kebab-case name (e.g. `catalog-deep-dive/`).

2. **Copy the scaffold** from an existing presentation or start fresh with this minimal `index.html`:

   ```html
   <!DOCTYPE html>
   <html lang="en">
   <head>
     <meta charset="UTF-8">
     <meta name="viewport" content="width=device-width, initial-scale=1.0">
     <title>Title — Vakamo Inc</title>
     <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/reveal.js@5.1.0/dist/reveal.css">
     <link rel="stylesheet" href="styles.css">
   </head>
   <body>
     <div class="reveal">
       <div class="slides">
         <section>
           <h1>Title</h1>
         </section>
       </div>
     </div>
     <script src="https://cdn.jsdelivr.net/npm/reveal.js@5.1.0/dist/reveal.js"></script>
     <script>
       Reveal.initialize({
         hash: true,
         width: 1280,
         height: 720,
         pdfSeparateFragments: false
       });
     </script>
   </body>
   </html>
   ```

3. **Add a `styles.css`** in the same folder. Use the shared color palette (see `CLAUDE.md` or the WAP presentation for reference).

4. **Register it** on the landing page — add a card inside `<div class="presentations">` in the root `index.html`:

   ```html
   <a href="your-folder/" class="card">
     <h2>Presentation Title</h2>
     <p>Short description.</p>
     <span class="tag">Category</span>
   </a>
   ```

5. **Commit and push** to `main`. GitHub Pages will deploy automatically.

## Conventions

- **Reveal.js 5.1.0** loaded from CDN — no npm/node required
- **Resolution:** 1280 × 720
- **Color palette:** dark background (`#091f34`), primary accent (`#0097fb`), muted text (`#8da5ba`)
- **Footer:** Lakekeeper logo left, "Vakamo Inc" centered — included in each presentation
- **PDF export:** Each presentation should include a `?print-pdf` export button (see WAP for reference)
- **Self-contained:** Each presentation folder has its own `index.html`, `styles.css`, and assets — no shared dependencies beyond CDN

## Local Development

```bash
just open         # Start server + open landing page
just open wap     # Open specific presentation
just stop         # Kill the server
just qr https://example.com qr-name   # Generate a QR code
```

## QR Codes

Generated with Python `segno` library:

```python
import segno
qr = segno.make("https://example.com", error="h")
qr.save("qr-name.svg", dark="#bcd4eb", light="#091f34", scale=4)
```

## License

© Vakamo Inc. All rights reserved.
