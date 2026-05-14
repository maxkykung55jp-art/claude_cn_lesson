// 使用 Playwright Chromium 把 welcome.html 渲染成 2 页 A4 PDF。
// 用法：node render.js <html 路径> <输出 PDF 路径>
// NODE_PATH 应包含 `playwright` 模块所在的目录
// （由 build.sh 设置，或运行 `NODE_PATH=$(npm root -g) node render.js ...`）。

const path = require('path');

function loadPlaywright() {
  try {
    return require('playwright');
  } catch (_) {
    const { execSync } = require('child_process');
    const root = execSync('npm root -g', { encoding: 'utf8' }).trim();
    return require(path.join(root, 'playwright'));
  }
}

(async () => {
  const htmlPath = process.argv[2];
  const outPath  = process.argv[3];
  if (!htmlPath || !outPath) {
    console.error('usage: node render.js <html> <out-pdf>');
    process.exit(1);
  }

  const { chromium } = loadPlaywright();
  const browser = await chromium.launch();
  const ctx = await browser.newContext();
  const page = await ctx.newPage();

  const url = 'file://' + path.resolve(htmlPath);
  await page.goto(url, { waitUntil: 'networkidle' });

  // 等待 webfont 加载完成（在 networkidle 之后仍可能需要等待）。
  await page.evaluate(() => document.fonts && document.fonts.ready);
  await page.waitForTimeout(800);

  await page.pdf({
    path: outPath,
    format: 'A4',
    printBackground: true,
    margin: { top: '0', right: '0', bottom: '0', left: '0' },
    preferCSSPageSize: true,
  });

  await browser.close();
  console.log('[render] wrote', outPath);
})().catch(err => {
  console.error(err);
  process.exit(1);
});
