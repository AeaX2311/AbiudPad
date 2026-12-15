// Lighthouse audit of the four Stage 9 pages, mobile and desktop, against `npm run preview` (local mode).
// Logs in through the UI as the demo writer, then audits the signed-in pages.
// Usage: node scripts/lighthouse.mjs <label>   (reports go to lighthouse-reports/<label>/, git-ignored)
// Each page/device is audited RUNS times (default 3) and the run with the median Performance score is kept,
// because single runs swing with the machine's CPU load.
// Env: BASE_URL (default http://localhost:4173), CHROME_PATH (default: Microsoft Edge on Windows), RUNS,
// ONLY (audit just this page name, e.g. ONLY=editor).
import { mkdir, writeFile } from "node:fs/promises";
import { argv, env } from "node:process";
import puppeteer from "puppeteer-core";
import lighthouse from "lighthouse";
import desktopConfig from "lighthouse/core/config/desktop-config.js";

const base = env.BASE_URL ?? "http://localhost:4173";
const label = argv[2] ?? "run";
const runs = Number(env.RUNS ?? 3);
const outDir = new URL(`../lighthouse-reports/${label}/`, import.meta.url);
const pages = [
  ["home", "/"],
  ["book-detail", "/books/1"],
  ["reading", "/read/1/1"],
  ["editor", "/write/1"],
];
const devices = [
  ["mobile", undefined],
  ["desktop", desktopConfig],
];

const browser = await puppeteer.launch({
  executablePath:
    env.CHROME_PATH ??
    "C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe",
  headless: true,
  defaultViewport: null,
});
await mkdir(outDir, { recursive: true });
const rows = [];

try {
  const page = await browser.newPage();
  for (const [name, path] of pages) {
    if (name === "book-detail") await login(page);
    if (env.ONLY && env.ONLY !== name) continue;
    for (const [device, config] of devices) {
      const results = [];
      for (let i = 0; i < runs; i++)
        results.push(await audit(page, path, config));
      results.sort(
        (a, b) =>
          a.lhr.categories.performance.score -
          b.lhr.categories.performance.score,
      );
      const result = results[Math.floor(runs / 2)];
      const finalUrl = result.lhr.finalDisplayedUrl;
      if (!finalUrl.endsWith(path))
        throw new Error(`${base + path} ended on ${finalUrl}`);
      const [json, html] = result.report;
      await writeFile(new URL(`${name}-${device}.json`, outDir), json);
      await writeFile(new URL(`${name}-${device}.html`, outDir), html);
      const score = (id) => Math.round(result.lhr.categories[id].score * 100);
      rows.push({
        page: name,
        device,
        perf: score("performance"),
        a11y: score("accessibility"),
        bp: score("best-practices"),
        seo: score("seo"),
      });
      console.log(Object.values(rows.at(-1)).join("\t"));
    }
  }
  await writeFile(
    new URL("summary.json", outDir),
    JSON.stringify(rows, null, 2),
  );
} finally {
  await browser.close();
}

async function audit(page, path, config) {
  const cdp = await page.createCDPSession();
  await cdp.send("Network.clearBrowserCache"); // cold load; storage stays so the session survives
  await cdp.detach();
  return lighthouse(
    base + path,
    { output: ["json", "html"], logLevel: "error", disableStorageReset: true },
    config,
    page,
  );
}

async function login(page) {
  await page.setViewport({ width: 1280, height: 800 });
  await page.goto(base + "/", { waitUntil: "networkidle0" });
  await clickButton(page, "Iniciar sesión");
  await clickButton(page, "Iniciar sesión como escritor");
  await page.click('form button[type="submit"]');
  await page.waitForFunction(() => localStorage.getItem("abiudpad:v1:session"));
  await page.setViewport(null);
}

async function clickButton(page, text) {
  const button = await page.waitForFunction(
    (t) =>
      [...document.querySelectorAll("button")].find(
        (b) => b.textContent.trim() === t,
      ),
    {},
    text,
  );
  await button.click();
}
