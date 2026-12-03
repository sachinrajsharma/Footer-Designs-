# Customisation guide

Every stylesheet starts with a `CUSTOMIZABLE VARIABLES` block. Changing those values is the fastest way to rebrand a footer
without touching any layout rules.

## 1. Change colours and radii

```css
:root {
  --accent-primary: #6366f1;   /* swap for your brand colour */
  --accent-secondary: #06b6d4;
  --radius-lg: 24px;
}
```

Variable names differ slightly between designs, so open the stylesheet and edit the values at the top.

| Design | Key variables |
|--------|---------------|
| 01 Glassmorphic Card | `--bg-page`, `--glass-bg`, `--accent-primary`, `--accent-secondary`, `--radius-lg` |
| 02 Editorial Typography | `--footer-bg`, `--text-main`, `--accent-highlight`, `--font-display` |
| 03 SaaS Newsletter Hub | `--footer-bg`, `--brand-primary`, `--brand-hover`, `--card-bg` |
| 04 Kinetic Wave | `--wave-primary`, `--wave-deep`, `--wave-accent`, `--text-light` |
| 05 Bento Grid | `--tile-bg`, `--accent-bg`, `--accent-highlight`, `--tile-radius`, `--grid-gap` |

> Design 04 also hard-codes the wave layer fills as `rgba()` values in `.wave-layer-1…3`; update those if you change `--wave-primary`.

## 2. Change fonts

All designs use a system font stack via `--font-sans`. To use a web font, add your `<link>` or `@font-face`, then override:

```css
:root { --font-sans: "Inter", system-ui, sans-serif; }
```

## 3. Edit content

Replace the placeholder brand, copy and `href="#"` links directly in `index.html`. Keep the heading hierarchy
(`h2` for banner titles, `h3` for link-group titles) for good document outline and accessibility.

## 4. Integrate with an existing site

The demo stylesheets include a minimal reset and `body` / `.demo-content` rules so each page previews on its own.
When merging into a real site:

- Delete the `.demo-content` rules and the `<main class="demo-content">` spacer.
- Keep or replace the `* { box-sizing: border-box; margin: 0; padding: 0; }` reset — the footer layouts assume `border-box`.
- Scope the `body` rules (flex column, `min-height: 100vh`) to your own layout if you want the footer pinned to the bottom of short pages.

## 5. Newsletter form (design 03)

The form posts to `action="#"`. Point `action` at your email provider's endpoint or handle `submit` with your own script.
