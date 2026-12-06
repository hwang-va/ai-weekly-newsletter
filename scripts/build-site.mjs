// Builds the public site from weekly/ into the site repo (a separate public repo on GitHub Pages).
// Usage: node scripts/build-site.mjs [siteDir]   (default: siteDir in newsletter.config.json)
// Each issue goes to <siteDir>/<issue-date>/index.html; weekly/index.html becomes the front page.
import fs from "node:fs";
import path from "node:path";
import os from "node:os";
import { fileURLToPath } from "node:url";

const repo = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const cfg = JSON.parse(fs.readFileSync(path.join(repo, "newsletter.config.json"), "utf8"));
const weekly = path.join(repo, "weekly");
const site = path.resolve((process.argv[2] ?? cfg.siteDir).replace(/^~/, os.homedir()));

// Pages are fragments; a static host needs a full document. {{name}} and {{tagline}} come from the config.
const fill = (s) => s.replaceAll("{{name}}", cfg.name).replaceAll("{{tagline}}", cfg.tagline);
const wrap = (fragment) =>
  `<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n` +
  `<meta name="viewport" content="width=device-width, initial-scale=1">\n` +
  `<style>body{margin:0}img{max-width:100%}[hidden]{display:none!important}</style>\n` +
  `${fill(fragment).trim()}\n</html>\n`;

fs.mkdirSync(site, { recursive: true });
for (const date of fs.readdirSync(weekly).filter((d) => /^\d{4}-\d{2}-\d{2}$/.test(d)).sort()) {
  const src = path.join(weekly, date, "index.html");
  if (!fs.existsSync(src)) continue;
  fs.mkdirSync(path.join(site, date), { recursive: true });
  const html = fs.readFileSync(src, "utf8").replace("</footer>", `  <p><a href="../">All issues</a></p>\n  </footer>`);
  fs.writeFileSync(path.join(site, date, "index.html"), wrap(html));
  console.log(`issue  ${date}/index.html`);
}
fs.writeFileSync(path.join(site, "index.html"), wrap(fs.readFileSync(path.join(weekly, "index.html"), "utf8")));
fs.writeFileSync(path.join(site, ".nojekyll"), "");
console.log(`front  index.html -> ${site}`);
