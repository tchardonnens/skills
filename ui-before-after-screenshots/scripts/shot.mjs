// Usage: PW=<playwright-core index.mjs> node shot.mjs <url> <out.png> [wait-for-text] [selector]
const [url, out, waitText, selector = "#storybook-root > *"] = process.argv.slice(2);
const { chromium } = await import(process.env.PW);
const browser = await chromium.launch(
  process.env.CHROME ? { executablePath: process.env.CHROME } : {},
);
const page = await browser.newPage({
  viewport: { width: 1280, height: 1600 },
  deviceScaleFactor: 2,
});
await page.goto(url);
if (waitText) await page.waitForSelector(`text=${waitText}`, { timeout: 30000 });
await page.waitForTimeout(1000);
const el = await page.$(selector);
await (el ?? page).screenshot({ path: out, ...(el ? {} : { fullPage: true }) });
await browser.close();
