# Westlake University Visual Language

Use this guide when preparing Westlake University reports, presentations, posters, letters, and notes. It keeps colour, typography, layout, and logo treatment consistent across the templates.

## 1. Core character

The visual language rests on five ideas:

- A rigorous, open, and contemporary academic tone.
- Blue as the primary visual anchor for trust, clarity, and stability.
- Orange as an accent for exploration, energy, and important information.
- Generous whitespace, clear hierarchy, and restrained decoration.
- Consistent alignment, weight, and hierarchy when Chinese and English appear together.

In the templates, blue carries the structure, orange marks emphasis, and grey supports secondary information.

## 2. Logo and university emblem

### 2.1 Meaning

The university symbol is a variation of the Chinese character “西” combined with the initials W and U from Westlake University. Its upper arc suggests communication, connection, and crossing boundaries. Together, these elements express integration between East and West, interdisciplinary work, and a future-oriented outlook.

### 2.2 LaTeX usage rules

- Prefer the standard artwork supplied under `assets/`.
- Do not redraw, stretch, rotate, skew, or change the proportions of the mark.
- Do not add outlines, shadows, gradients, or decorative effects.
- Do not recolor the emblem or place it inside a photograph or illustration.
- Use an approved reversed or monochrome version on a complex background.
- Preserve sufficient clear space. Adjust logo size with height or width while keeping the aspect ratio.
- Follow the official source files for exact minimum sizes, clear space, and special variants.

Use the common asset interface in templates:

```latex
\wlsetup{style={assetdir=assets}}
\logoleft{\includegraphics[height=4cm,keepaspectratio]{\wlasset{logo.png}}}
```

## 3. Colour system

### 3.1 Primary colours

| Role | Name | RGB | HEX | LaTeX colour |
| --- | --- | --- | --- | --- |
| Primary | Westlake Blue | 0, 75, 175 | `#00498F` | `wl-blue100` |
| Accent | Golden Orange | 241, 139, 28 | `#F18B1C` | `wl-orange100` |
| Supporting neutral | Stone Grey | 91, 86, 87 | `#5B5657` | `xcolor` value |

Use blue for title bars, structure rules, links, and the primary hierarchy. Use orange for highlights, alert blocks, and small visual focal points. Use grey for supporting text, notes, and lower-priority interface elements.

### 3.2 Application principles

- Keep the primary colour relationship stable on each page or poster. Avoid introducing several saturated colours.
- Prefer white or low-saturation light backgrounds for large areas so body text and formulas remain readable.
- Reserve orange for emphasis instead of long passages or large backgrounds.
- Reduce reliance on pale backgrounds and thin rules for print. Use `theme=print` to preserve hierarchy in greyscale.
- Use reversed text and sufficient contrast on dark backgrounds. Use the corresponding approved reversed logo artwork.

Semantic colours are provided centrally by `style/westlakeu-colors.sty`:

```latex
\wlsetup{style={theme=light}}
% Choices: light, dark, print
```

Template code should use semantic colours such as `wl-primary`, `wl-accent`, and `wl-foreground`. Keep RGB values in the colour package.

## 4. Typography and hierarchy

Chinese and English need the same level of care. Choose font combinations that cover Chinese, Latin letters, numbers, and mathematical symbols, and keep their apparent height and visual weight balanced in mixed text.

Recommended hierarchy:

1. Page titles use a large sans-serif face with a clear weight.
2. Section titles use the primary colour or dark grey with stable level differences.
3. Body text uses a face suitable for extended reading and a moderate line height.
4. Charts, footnotes, and supporting information use smaller type and quieter colours while remaining legible in print.
5. English university and school names remain aligned with their Chinese counterparts. Do not stretch tracking to fill space.

`westlakeu-fonts.sty` manages font selection. Use `fontset=overleaf` for Overleaf releases to keep the TeX Gyre, Fandol, XITS, or STIX Two combinations reproducible.

## 5. Layout and information hierarchy

### 5.1 General layout

- Set explicit margins and keep a stable baseline grid.
- Distinguish levels with type size, weight, colour, and spacing. Decorative borders should not carry the hierarchy.
- Keep the title, author, affiliation, and date together as one information group.
- Align figures, tables, and formulas with the body text boundaries.
- Keep headers and footers quiet so the main content remains the focus.

### 5.2 Poster layout

- Start with a clear title area, then arrange the content and footer.
- Keep column widths, column gaps, and rules consistent in multi-column layouts.
- Use pale blue or pale orange to highlight key conclusions. Keep body areas white or low saturation.
- Place logos only in stable, uncluttered areas with clear space.
- Give titles, section titles, and key numbers enough size and contrast for viewing at a distance.

### 5.3 Presentation layout

- Give each slide one clear visual focus.
- Use the primary colour consistently for titles, progress, and navigation.
- Reserve orange for content that needs immediate attention.
- Subdue footers, page numbers, and speaker information so the content remains primary.

## 6. Prohibited-use checklist

Before submitting a new template page or visual component, check each item below:

- The standard logo artwork is used.
- The logo proportion, colour, and clear space are preserved.
- No unregistered brand primary colour was introduced.
- Text on light backgrounds has sufficient contrast.
- Decorative elements do not overpower titles, body text, charts, or formulas.
- The page remains readable in print and dark themes.
- Mixed Chinese and English text has no missing glyphs, mismatched apparent heights, or unsuitable weight combinations.

## 7. Project implementation map

| Visual responsibility | Project interface |
| --- | --- |
| Colour themes | `style/westlakeu-colors.sty` |
| Font selection | `style/westlakeu-fonts.sty` |
| Asset resolution | `\wlasset{...}`, `\wlgraphicspath` |
| Shared configuration | `\wlsetup{style={...}}` |
| Poster components | `style/westlakeu-poster.sty` |
| Presentation components | `style/westlakeu-beamer.sty` |
| Note typography and study aids | `style/westlakeu-note.cls` |

These interfaces keep colour, font, and logo rules in one place. Content files should describe the content and structure without redefining brand colours or visual parameters in each `main.tex`.

## 8. Source and usage boundary

This document is based on the Westlake University Visual Identity Guidelines V.2020 supplied with the project. Illustrations and standard logo artwork in the manual have their own copyright and usage requirements. The project should use only authorized assets. Confirm the latest version and permission with the relevant university office before using the emblem in official publicity, printed materials, or external communications.
