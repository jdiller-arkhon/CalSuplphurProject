// Builds end-card layer JSON with brand marks embedded as data URIs, then render with render_layers.js
const fs=require('fs');const b=p=>'data:image/png;base64,'+fs.readFileSync(p).toString('base64');
const A='../Brand-Assets/';
const RQ=b(A+'RouteHQ/marks/routehq-mark-white-1024.png'), LN=b(A+'RouteHQ/marks/lane-mark-white-1024.png'), RL=b(A+'Roster/roster-lockup-white-2048w.png');
const css=`.mk{display:flex;align-items:center;gap:30px;margin-top:-150px} .mk img{height:120px} .wm{font-size:96px;font-weight:600;letter-spacing:-.03em} .with{display:flex;align-items:center;gap:14px;margin-top:22px;font-family:Inter;font-size:30px;color:#B8BAC6} .with img{height:40px}
.line{font-weight:500;font-size:44px;letter-spacing:-.01em} .cta{font-family:Inter;font-weight:500;font-size:24px;letter-spacing:.18em;text-transform:uppercase;color:#B8BAC6} .by{font-family:Inter;font-size:18px;letter-spacing:.24em;text-transform:uppercase;color:#7E808C}
.slog{font-family:Inter;font-size:28px;color:#B8BAC6;margin-top:18px} .slog em{font-style:italic;color:#F4F5FA} .pill{border:1.5px solid #F4F5FA;border-radius:999px;padding:16px 38px;font-family:Inter;font-weight:600;font-size:26px;letter-spacing:.04em;color:#F4F5FA}`;
const sp=h=>`<div style='height:${h}px'></div>`;
const L=[
 {out:'layers/rq_a.png',html:`<div class=mk><img src='${RQ}'><span class=wm>RouteHQ</span></div><div class=with>with <img src='${LN}'> Lane</div>`},
 {out:'layers/rq_b.png',html:sp(330)+`<div class=line>A clearer way forward.</div>`},
 {out:'layers/rq_c.png',html:sp(720)+`<div class=by>Built by Arkhon Industries · sample company data shown</div>`},
 {out:'layers/rp_a.png',html:`<img src='${RL}' style='width:540px;margin-top:-300px'><div class=slog>Your aerial team, <em>on retainer.</em></div>`},
 {out:'layers/rp_b.png',html:sp(300)+`<div class=line>Built for those who fly.</div>`},
 {out:'layers/rp_c.png',html:sp(760)+`<div class=pill>Join the Roster</div><div style='height:28px'></div><div class=cta>arkhonindustries.com/pilots</div><div style='height:60px'></div><div class=by>Built by Arkhon Industries</div>`},
 {out:'layers/rb_a.png',html:`<img src='${RL}' style='width:540px;margin-top:-300px'><div class=slog>Your aerial team, <em>on retainer.</em></div>`},
 {out:'layers/rb_b.png',html:sp(300)+`<div class=line>A higher standard of perspective.</div>`},
 {out:'layers/rb_c.png',html:sp(760)+`<div class=pill>Book a discovery call</div><div style='height:28px'></div><div class=cta>arkhonindustries.com</div><div style='height:60px'></div><div class=by>Built by Arkhon Industries</div>`},
 {out:'layers/cap_sample.png',html:`<div style="position:absolute;left:96px;bottom:70px;font-family:Inter;font-size:20px;letter-spacing:.14em;text-transform:uppercase;color:#B8BAC6"><b style="color:#F4F5FA;margin-right:14px">RouteHQ</b>Real product · sample company data</div>`},
 {out:'layers/cap_rsite.png',html:`<div style="position:absolute;left:96px;bottom:70px;font-family:Inter;font-size:20px;letter-spacing:.14em;text-transform:uppercase;color:#B8BAC6"><b style="color:#F4F5FA;margin-right:14px">Roster</b>arkhonindustries.com</div>`},
 {out:'layers/lab_roster.png',html:`<div style="position:absolute;left:110px;bottom:96px;display:flex;flex-direction:column;gap:12px"><img src='${RL}' style='width:250px'><div style="font-family:Inter;font-size:19px;letter-spacing:.2em;text-transform:uppercase;color:#C9CBD6">Professional aerial operations</div></div>`},
 {out:'layers/lab_rq.png',html:`<div style="position:absolute;left:110px;bottom:96px;display:flex;flex-direction:column;gap:14px"><div style="display:flex;align-items:center;gap:16px"><img src='${RQ}' style='height:52px'><span style="font-size:46px;font-weight:600;letter-spacing:-.03em">RouteHQ</span><span style="font-family:Inter;font-size:24px;color:#C9CBD6;display:flex;align-items:center;gap:8px;margin-left:6px">with <img src='${LN}' style='height:24px'> Lane</span></div><div style="font-family:Inter;font-size:19px;letter-spacing:.2em;text-transform:uppercase;color:#C9CBD6">For the business on the ground</div></div>`},
];
fs.writeFileSync('endcard_layers.json',JSON.stringify({css,layers:L}));
