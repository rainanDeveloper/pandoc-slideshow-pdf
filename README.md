# Markdown Slides

A simple, elegant slide generator using Pandoc + CSS. No JavaScript frameworks required.

## Features

- **Pandoc-only**: Converts Markdown to HTML slides using a Lua filter
- **Elegant serif fonts**: Cinzel for headings, Cormorant Garamond for body text
- **Golden color scheme**: Warm, traditional aesthetic
- **PDF-ready**: Print to PDF with one slide per page
- **Image support**: Place assets in `assets/` and reference them normally

## Requirements

- [Pandoc](https://pandoc.org/) (3.x recommended)

## Quick Start

### 1. Copy the example file

```bash
cp slide.example.md slide.md
```

### 2. Write your slides

Edit `slide.md`. Separate slides with `---`:

```markdown
---
title: My Presentation
author: Your Name
date: 2026
---

# First Slide

Some content here.

---

# Second Slide

- Point A
- Point B
- Point C

![Description](assets/my-image.png)
```

### 3. Compile

```bash
pandoc slide.md --lua-filter=slide-filter.lua -s -c slide.css -o slide.html
```

### 4. Open in browser

Open `slide.html` and navigate with arrow keys or scroll.

### 5. Export to PDF

Open `slide.html` in your browser, press `Ctrl+P`:
- Destination: **Save as PDF**
- Margins: **None**
- Scale: **Default**

## Project Structure

```
.
├── slide.md              # Your presentation (markdown) — ignored by git
├── slide.example.md      # Template/example presentation
├── slide.css             # Slide styling (golden/serif theme) — ignored by git
├── slide.example.css     # Template/example CSS
├── slide-filter.lua      # Pandoc Lua filter (splits slides)
├── assets/               # Images and other assets
└── slide.html            # Generated output
```

## Customization

- **Colors**: Edit `slide.css`
- **Fonts**: Change the `@import` URL in `slide.css` and use whatever you want as document font for each kind of text
- **Slide size**: The default is fullscreen (100vw x 100vh)

## License

MIT
