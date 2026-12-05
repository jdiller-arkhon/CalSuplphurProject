// Renders transparent 1920x1080 title/logo layers from HTML using Playwright.
const { chromium } = require('playwright');
const fs = require('fs');
const path = require('path');
(async () => {
  const jobs = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'));
  const b = await chromium.launch();
  const p = await b.newPage({ viewport: { width: jobs.w || 1920, height: jobs.h || 1080 } });
  for (const j of jobs.layers) {
    await p.setContent(`<!doctype html><html><head><style>
      @font-face{font-family:IDisp;src:local('Inter Display');}
      html,body{margin:0;width:100%;height:100%;background:transparent;}
      body{display:flex;align-items:center;justify-content:center;flex-direction:column;
        font-family:'Inter Display','Inter',sans-serif;color:#F4F5FA;-webkit-font-smoothing:antialiased;}
      ${jobs.css || ''}</style></head><body>${j.html}</body></html>`, { waitUntil: 'load' });
    await p.waitForTimeout(150);
    await p.screenshot({ path: path.resolve(j.out), omitBackground: true });
    console.log('wrote', j.out);
  }
  await b.close();
})();
