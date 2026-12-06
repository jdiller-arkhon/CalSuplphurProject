// node render.js <width> <fps> <t0> <t1> <outdir>  — screenshots deterministic frames from scene.html
const { chromium } = require('playwright'); const http = require('http'); const fs = require('fs'); const path = require('path');
const [W, FPS, T0, T1, OUT] = [+process.argv[2] || 640, +process.argv[3] || 1, +process.argv[4] || 0, +process.argv[5] || 33, process.argv[6] || 'preview'];
const types = { '.html': 'text/html', '.js': 'text/javascript' };
const srv = http.createServer((q, r) => { const f = path.join(__dirname, decodeURIComponent(q.url.split('?')[0])); fs.readFile(f, (e, d) => { if (e) { r.writeHead(404); r.end(); return; } r.writeHead(200, { 'Content-Type': types[path.extname(f)] || 'application/octet-stream' }); r.end(d); }); }).listen(8765);
(async () => {
  fs.mkdirSync(OUT, { recursive: true });
  const b = await chromium.launch({ args: ['--use-gl=angle', '--use-angle=swiftshader', '--enable-unsafe-swiftshader', '--ignore-gpu-blocklist'] });
  const H = Math.round(W * 9 / 16); const p = await b.newPage({ viewport: { width: W, height: H } });
  p.on('console', m => console.log('page:', m.text())); p.on('pageerror', e => console.log('ERR', e.message));
  await p.goto(`http://localhost:8765/scene.html?w=${W}`); await p.waitForFunction('window.ready===true', null, { timeout: 60000 });
  const n = Math.round((T1 - T0) * FPS); const OFF = Math.round(T0 * FPS);
  for (let i = 0; i <= n; i++) { const t = T0 + i / FPS; await p.evaluate(t => window.renderAt(t), t);
    await p.locator('canvas').screenshot({ path: `${OUT}/f${String(i + OFF).padStart(5, "0")}.png` }); if (i % 48 == 0) console.log('frame', i, '/', n); }
  await b.close(); srv.close();
})();
