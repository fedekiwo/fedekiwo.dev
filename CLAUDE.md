# fedekiwo.dev

Personal site of Federico Kiwowicz. Static HTML and CSS with no build step. GitHub Pages serves the `main` branch at https://fedekiwo.dev.

## Files

- `index.html`: English page (default language).
- `es/index.html`: Spanish (Argentina) page.
- `style.css`: shared styles. The `@media print` block at the end makes the CV PDF layout.
- `theme.js`: light/dark theme switch.
- `cv/`: CV PDFs. They are generated files. Do not edit them by hand.
- `scripts/build-cv.sh`: builds the CV PDFs from the two pages.
- `favicon.svg`: browser tab icon.
- `assets/og-en.png`, `assets/og-es.png`, `apple-touch-icon.png`: link preview images and iPhone home screen icon. They are generated files. Do not edit them by hand.
- `scripts/templates/`: HTML templates for the generated images.
- `scripts/build-images.sh`: builds the images from the templates.

## Updating the content

The two pages have the same structure, and the CV PDFs are made from them. A content change is complete only when all four files are up to date:

1. Edit `index.html` (English).
2. Make the same change in `es/index.html` (Spanish). Keep the same HTML structure and classes in both pages.
3. Rebuild the PDFs:

   ```sh
   ./scripts/build-cv.sh
   ```

   This writes `cv/Federico-Kiwowicz-CV.pdf` and `cv/Federico-Kiwowicz-CV-ES.pdf`.
4. Open both PDFs and check them (see the next section).
5. Commit the HTML changes and the new PDFs in the same commit.

### Checking the PDFs

- The background is white, also when the site is in dark mode.
- The PDF has no nav, buttons, number boxes, "Personal" paragraph or footer.
- Each role shows its dates on the right.
- The PDF is approximately 2 A4 pages. If it grows, make the content shorter.

### What goes into the PDF

The print styles in `style.css` control the PDF:

- Hidden in the PDF: nav, hero greeting, location, hero buttons, number boxes, the "Personal" paragraph and the footer.
- Only in the PDF: the contact line (`.print-contact`) in the hero. If the contact details change, update it in both pages.
- Do not add the phone number. The PDFs are public.
- If you add a new type of section or element, rebuild the PDFs and check how it prints.
- The Languages section uses the Education classes (`education-items`, `education-item`), so it gets the same layout on screen and in the PDF.

## Updating the head of the pages

Each page has, in its `<head>`, data that visitors do not see. Some of it repeats the page content, so keep it in sync:

- **Title and description:** the `og:title` and `og:description` tags repeat `<title>` and `<meta name="description">`. If you change one, change the other.
- **Structured data:** the `<script type="application/ld+json">` block is a `ProfilePage` whose `mainEntity` is a `Person` with the job title, employer, education, skills and social links. Update it in both pages when these change (for example, a new job). After deploying, check it with the Google Rich Results Test (https://search.google.com/test/rich-results). It must detect one "Profile page" item with no errors.

## Updating the link preview images

The preview images show the name, the title and the four numbers from the hero. If any of these change:

1. Edit `scripts/templates/og.html`. It has the English and Spanish text in `data-en` and `data-es` attributes.
2. Run `./scripts/build-images.sh`.
3. Open `assets/og-en.png` and `assets/og-es.png` and check that no text wraps or overflows.
4. Commit the template and the new images together.

Sites such as LinkedIn keep old previews in a cache. To refresh one after a change, use the LinkedIn Post Inspector (https://www.linkedin.com/post-inspector/).

## Spanish translation conventions

- Use Argentine Spanish.
- Keep job titles (Senior Software Engineer, Tech Lead) and common tech terms (deploy, code reviews, event-driven) in English.
- Months: Ene, Feb, Mar, Abr, May, Jun, Jul, Ago, Sep, Oct, Nov, Dic. "Present" is "Actualidad".
- Use a decimal comma: "2,5 años", "8,4/10".

## Requirements

`scripts/build-cv.sh` and `scripts/build-images.sh` use Google Chrome on macOS by default. To use a different Chrome or Chromium binary, set `CHROME`:

```sh
CHROME=/path/to/chrome ./scripts/build-cv.sh
```
