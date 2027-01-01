import fs from "node:fs";
import path from "node:path";

const web = import.meta.dirname;
const output = process.argv[2] || web;
const assets = process.argv[2] ? "." : "..";
const latexWordmark = fs.readFileSync(path.join(web, "../logo/latex-wordmark.svg"), "utf8").trim();
const templates = [
  ["beamer", "Presentation Slides", "16:9"],
  ["report", "Course Report", "A4"],
  ["poster", "Academic Poster", "A0"],
  ["letter", "Cover Letter", "A4"],
  ["note", "Academic Notes", "A4"],
];
const escape = (s: string) => s.replaceAll("&", "&amp;").replaceAll("<", "&lt;")
  .replaceAll(">", "&gt;").replaceAll('"', "&quot;");
const version = fs.readFileSync(path.join(web, "../../CHANGELOG.md"), "utf8").match(/^##\s+\[?([^\]\s]+)/m)?.[1] ?? "Unreleased";

const cover = (id: string) => `<img src="${assets}/preview/${id}.jpg" alt="">`;
const hero = templates.slice(0, 3).map(([id]) =>
  `<div class="hero-card hero-card-${id}">${cover(id)}</div>`).join("");
const cards = templates.map(([id, label, format]) => `
  <button class="card" aria-haspopup="dialog">
    <span class="preview">${cover(id)}</span>
    ${label} <span class="format">${format}</span>
  </button>`).join("\n");

const html = `<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>WestlakeU-LaTeX · Template Gallery</title>
  <link rel="icon" href="${assets}/logo/westlakeu-logo.svg">
  <link rel="stylesheet" href="styles.css">
  <script defer src="app.js"></script>
</head>
<body>
<header class="site-header"><a class="brand" href="./"><img src="${assets}/logo/westlakeu-logo.svg" alt="">WestlakeU-LaTeX</a><div class="version">${escape(version)}</div>
  <a class="github" href="https://github.com/kairoswong/WestlakeU-LaTeX" aria-label="WestlakeU-LaTeX on GitHub" title="View on GitHub">
    <svg viewBox="0 0 16 16" aria-hidden="true">
      <path fill-rule="evenodd" d="M8 0C3.58 0 0 3.58 0 8c0 3.54 2.29 6.53 5.47 7.59.4.07.55-.17.55-.38 0-.19-.01-.82-.01-1.49-2.01.37-2.53-.49-2.69-.94-.09-.23-.48-.94-.82-1.13-.28-.15-.68-.52-.01-.53.63-.01 1.08.58 1.23.82.72 1.21 1.87.87 2.33.66.07-.52.28-.87.51-1.07-1.78-.2-3.64-.89-3.64-3.95 0-.87.31-1.59.82-2.15-.08-.2-.36-1.02.08-2.12 0 0 .67-.21 2.2.82.64-.18 1.32-.27 2-.27.68 0 1.36.09 2 .27 1.53-1.04 2.2-.82 2.2-.82.44 1.1.16 1.92.08 2.12.51.56.82 1.27.82 2.15 0 3.07-1.87 3.75-3.65 3.95.29.25.54.73.54 1.48 0 1.07-.01 1.93-.01 2.2 0 .21.15.46.55.38A8.013 8.013 0 0 0 16 8c0-4.42-3.58-8-8-8z"/>
    </svg>
  </a>
</header>
<main>
  <section class="hero">
    <div class="container hero-inner">
      <div>
        <p class="eyebrow">Westlake University · ${latexWordmark} Templates</p>
        <h1>Write once.<br><span>Look like Westlake.</span></h1>
        <a class="browse" href="#templates">View templates <span>→</span></a>
      </div>
      <div class="hero-visual">${hero}</div>
    </div>
  </section>
  <section class="templates container" id="templates">
    <h2>Templates</h2>
    <div class="gallery">${cards}</div>
  </section>
</main>
<dialog aria-labelledby="preview-title">
  <form method="dialog"><strong id="preview-title"></strong><button aria-label="Close preview">×</button></form>
  <div class="dialog-content"><img alt=""></div>
</dialog>
</body>
</html>`;
fs.writeFileSync(path.join(output, "index.html"), html);
