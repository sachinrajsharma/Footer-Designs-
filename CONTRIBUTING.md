# Contributing

Thanks for helping improve Footer Designs. Contributions of new footers, accessibility fixes and bug reports are all welcome.

## Adding a new footer

1. Fork the repo and create a branch: `git checkout -b feat/06-your-footer-name`.
2. Create `footers/NN-short-kebab-name/` containing exactly:
   - `index.html` — a full, valid HTML5 document that links `style.css`.
   - `style.css` — all styles, with a `CUSTOMIZABLE VARIABLES` block of CSS custom properties at the top.
3. Add a 1440 px wide screenshot to `docs/screenshots/NN-short-kebab-name.png`.
4. Register the design in the table in `README.md` and the card list in `index.html`.
5. Add an entry under **Unreleased** in `CHANGELOG.md`.
6. Open a pull request.

## Design standards

- **Zero dependencies** — no frameworks, CDNs, web fonts or JavaScript unless essential.
- **Semantic and accessible** — use `<footer>`, `<nav aria-label>`, real headings, visible focus states, sufficient contrast, and honour `prefers-reduced-motion` for any animation.
- **Responsive** — verify at 1440, 900 and 375 px widths.
- **Themeable** — colours, radii and fonts belong in `:root` variables.
- **Placeholder content only** — use `#` links and fictional brand names.

## Local preview

Open any `index.html` directly in a browser, or run a static server from the repo root:

```bash
python -m http.server 8000
```

## Checks

`scripts/validate.sh` runs in CI and verifies each footer folder has the required files and no external dependencies. Run it locally before pushing.
