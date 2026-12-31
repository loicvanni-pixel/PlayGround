#!/usr/bin/env bash
set -euo pipefail
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd -P)"
cd "$PROJECT_DIR"
PORT="${PORT:-3000}"
OUTPUT_DIR="$PROJECT_DIR/dist"
run() { /usr/bin/time -p "$@"; }

if [[ -f package.json ]]; then
  if [[ -f package-lock.json ]]; then run npm ci --no-audit --no-fund
  else run npm install --no-audit --no-fund
  fi
  if run node -e "process.exit(require('./package.json').scripts?.build ? 0 : 1)"; then
    run npm run build
  elif [[ -f index.html ]]; then
    run mkdir -p "$OUTPUT_DIR"
    run cp index.html "$OUTPUT_DIR/index.html"
  fi
elif [[ -f index.html ]]; then
  run mkdir -p "$OUTPUT_DIR"
  run cp index.html "$OUTPUT_DIR/index.html"
else
  run mkdir -p "$OUTPUT_DIR"
  run node - "$OUTPUT_DIR/index.html" <<'BUILD_PAGE'
const fs = require('node:fs');
const out = process.argv[2];
fs.writeFileSync(out, String.raw`<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><meta name="theme-color" content="#101619"><title>LEVEL 94 — The Painted Orchard</title>
<style>
:root{color-scheme:dark;--ink:#f2ecd9;--muted:#a8b3a5;--lime:#d8e588;--rust:#e77b5c}*{box-sizing:border-box}body{margin:0;background:radial-gradient(ellipse at 50% -35%,#34473e 0,#171e20 45%,#0b1012 100%);color:var(--ink);font:500 14px/1.45 ui-monospace,SFMono-Regular,Menlo,monospace;min-height:100vh;display:grid;place-items:center;padding:clamp(12px,3vw,34px)}.frame{width:min(1120px,100%)}.mast{display:flex;align-items:end;justify-content:space-between;margin:0 2px 13px;gap:12px}.eyebrow{letter-spacing:.25em;text-transform:uppercase;color:var(--lime);font-size:10px}.title{font:800 clamp(22px,4vw,36px)/1.05 Georgia,serif;letter-spacing:-.04em;margin:4px 0 0}.title span{color:#df8766}.meta{color:var(--muted);font-size:10px;letter-spacing:.1em;text-align:right}.screen{position:relative;overflow:hidden;border:1px solid #71807155;border-radius:8px;background:#a5b88a;box-shadow:0 28px 80px #0009,0 0 0 5px #101719,0 0 0 6px #66736744;aspect-ratio:16/9;min-height:280px}.screen:after{content:"";position:absolute;inset:0;pointer-events:none;background:linear-gradient(180deg,#e9e6d008 50%,#060b0a25);box-shadow:inset 0 0 80px #0a121b88}.screen canvas{display:block;width:100%;height:100%;image-rendering:pixelated}.hud{position:absolute;z-index:2;inset:12px 14px auto;display:flex;justify-content:space-between;align-items:flex-start;gap:10px;pointer-events:none;text-shadow:0 2px 6px #000}.badge{background:#121b1bd9;border:1px solid #dfe6c233;border-radius:4px;padding:8px 11px;font-size:10px;letter-spacing:.13em}.badge b{color:var(--lime);font-weight:700}.signal{font-size:10px;letter-spacing:.12em;text-align:right}.signal strong{display:block;color:var(--lime);font-size:16px;margin-top:3px}.message{position:absolute;z-index:3;left:50%;top:50%;transform:translate(-50%,-50%);width:min(450px,88%);padding:24px 25px 20px;text-align:center;background:#101817ed;border:1px solid #c9d59266;border-radius:6px;box-shadow:0 15px 50px #0008;transition:opacity .25s,visibility .25s}.message.hidden{opacity:0;visibility:hidden}.message .kicker{color:var(--lime);letter-spacing:.24em;font-size:9px}.message h2{font:700 clamp(24px,4vw,34px)/1 Georgia,serif;margin:9px 0}.message p{color:#c0c6b6;font-size:11px;max-width:330px;margin:0 auto 15px}.enter{background:var(--lime);border:0;border-radius:3px;color:#152019;padding:11px 20px;font:800 11px ui-monospace,monospace;letter-spacing:.12em;text-transform:uppercase;cursor:pointer}.enter:hover{background:#f1f8b4;transform:translateY(-1px)}.bottom{display:flex;justify-content:space-between;align-items:center;gap:15px;margin-top:14px;color:#aab2a7;font-size:10px}.bottom strong{color:#e1e4d7;font-weight:600}.controls{letter-spacing:.09em}.controls kbd{font:inherit;border:1px solid #89948366;border-radius:3px;padding:2px 5px;color:#e3e7d8}.warning{color:#df8b70;text-align:right}.touch{display:none;position:absolute;z-index:4;bottom:12px;left:12px;gap:6px}.touch button{width:42px;height:42px;border:1px solid #dfe6c266;border-radius:5px;background:#101817bb;color:#f5f2dc;font-size:18px;touch-action:none}.touch .up{position:absolute;left:48px;bottom:48px}.touch .down{position:absolute;left:48px;bottom:0}.touch .left{position:absolute;left:0;bottom:0}.touch .right{position:absolute;left:96px;bottom:0}.touch .interact{position:absolute;left:calc(100vw - 106px);bottom:0;width:88px;font-size:10px}@media(max-width:650px){body{padding:14px}.mast{align-items:center}.meta{font-size:8px}.screen{aspect-ratio:4/3;min-height:320px}.bottom{align-items:flex-start;font-size:9px}.controls{max-width:64%}.touch{display:block}.message{padding:19px 16px}.warning{max-width:32%}}@media(max-height:650px) and (min-width:651px){body{padding:12px}.screen{max-height:calc(100vh - 135px)}}
</style></head><body><main class="frame"><header class="mast"><div><div class="eyebrow">A backrooms field recording · 1994</div><h1 class="title">LEVEL 94 <span>/</span> The Painted Orchard</h1></div><div class="meta">NO CLIP FOUND<br>NO WAY BACK</div></header><section class="screen" id="game-shell" aria-label="Playable pixel-art horror game"><canvas id="world" width="960" height="540" aria-label="Explore the orchard and collect five signal fragments"></canvas><div class="hud"><div class="badge">FIELD TAPE <b>94—07</b><br>● REC <span id="rec">00:00</span></div><div class="badge signal">SIGNAL FRAGMENTS<strong><span id="count">0</span> / 5</strong></div></div><div class="message" id="intro"><div class="kicker">THE FARM IS STILL OPEN</div><h2>Find the way out.</h2><p>Gather five humming tape fragments. Keep moving when the scarecrow turns its head. The painted gate is somewhere beyond the orchard.</p><button class="enter" id="start">Enter the orchard</button></div><div class="touch" aria-label="Touch movement controls"><button class="up" data-key="ArrowUp">▲</button><button class="left" data-key="ArrowLeft">◀</button><button class="down" data-key="ArrowDown">▼</button><button class="right" data-key="ArrowRight">▶</button><button class="interact" id="hide">HIDE</button></div></section><footer class="bottom"><div class="controls"><strong>MOVE</strong> <kbd>WASD</kbd> / <kbd>↑↓←→</kbd> &nbsp; <strong>HIDE</strong> <kbd>SPACE</kbd></div><div class="warning" id="status">Acrylic sky. Real footsteps.</div></footer></main>
<script>
(()=>{const c=document.querySelector('#world'),x=c.getContext('2d'),W=960,H=540,keys=new Set(),fragments=[{x:145,y:155},{x:352,y:370},{x:540,y:160},{x:755,y:355},{x:838,y:150}],p={x:480,y:380,r:12},monster={x:765,y:260},trees=[];let active=false,won=false,lost=false,hidden=false,last=performance.now(),elapsed=0,steps=0;for(let i=0;i<45;i++){let xx=(i*173+57)%W, yy=112+(i*97)%390;trees.push({x:xx,y:yy,s:22+(i*13)%22})}function draw(){let g=x.createLinearGradient(0,0,0,H);g.addColorStop(0,'#a4b586');g.addColorStop(.52,'#d0c78a');g.addColorStop(1,'#697c58');x.fillStyle=g;x.fillRect(0,0,W,H);x.fillStyle='#849371';x.fillRect(0,80,W,116);for(let i=0;i<15;i++){x.fillStyle=i%2?'#8f9b72':'#778866';x.fillRect(i*72,102+(i%3)*15,70,2)}x.fillStyle='#e7d992';x.fillRect(0,188,W,352);x.fillStyle='#89986a';for(let i=0;i<20;i++){x.fillRect(i*51,188,2,352)}for(let i=0;i<9;i++){x.fillRect(0,198+i*43,W,2)}x.fillStyle='#eee3ae';x.fillRect(0,318,W,85);x.fillStyle='#b8aa76';x.fillRect(0,343,W,39);x.fillStyle='#8c7557';for(const t of trees){x.fillRect(t.x-5,t.y,t.s/2,t.s*1.6);x.fillStyle='#536d4e';x.fillRect(t.x-t.s/2,t.y-t.s,t.s,t.s);x.fillStyle='#6c8051';x.fillRect(t.x-t.s/2+5,t.y-t.s+4,t.s-10,t.s-10);x.fillStyle='#536d4e';} // distant barn
x.fillStyle='#78594a';x.fillRect(403,132,142,88);x.fillStyle='#543f3b';x.beginPath();x.moveTo(388,133);x.lineTo(474,79);x.lineTo(560,133);x.fill();x.fillStyle='#d9c77f';x.fillRect(459,170,31,50);x.fillStyle='#eadba0';x.fillRect(419,151,20,19);x.fillRect(505,151,20,19); // fence
x.fillStyle='#ded1a0';for(let i=0;i<13;i++){let xx=i*82;x.fillRect(xx,271,5,50);x.fillRect(xx,280,84,5);x.fillRect(xx,304,84,5)} // exit gate
x.fillStyle='#252d27';x.fillRect(886,286,48,72);x.fillStyle='#e1ddac';x.fillRect(895,294,30,54);x.fillStyle='#d6da9d';x.fillRect(900,302,20,3);x.fillRect(900,311,20,3);x.fillRect(900,320,20,3);
for(let i=0;i<fragments.length;i++){let a=fragments[i];if(a.got)continue;let pulse=2+Math.sin(performance.now()/220+i)*2;x.fillStyle='#eaff9c';x.beginPath();x.arc(a.x,a.y,9+pulse,0,7);x.fill();x.fillStyle='#fffbc3';x.fillRect(a.x-4,a.y-4,8,8);x.fillStyle='#71905e';x.fillRect(a.x-1,a.y+11,2,8)} // scarecrow
if(!won&&!lost){x.fillStyle='#252825';x.fillRect(monster.x-5,monster.y-3,10,26);x.fillStyle='#59463b';x.fillRect(monster.x-14,monster.y-19,28,21);x.fillStyle='#d1b782';x.fillRect(monster.x-11,monster.y-29,22,17);x.fillStyle='#1b201d';x.fillRect(monster.x-6,monster.y-23,3,3);x.fillRect(monster.x+4,monster.y-23,3,3);x.fillStyle='#3c342e';x.fillRect(monster.x-23,monster.y-8,46,5);x.fillRect(monster.x-20,monster.y-5,5,22);x.fillRect(monster.x+15,monster.y-5,5,22)}
// Player painted silhouette
x.fillStyle=hidden?'#40533e':'#334941';x.fillRect(p.x-8,p.y-4,16,19);x.fillStyle='#d7bd91';x.fillRect(p.x-7,p.y-15,14,13);x.fillStyle='#b1644d';x.fillRect(p.x-8,p.y-17,16,5);x.fillStyle='#18221d';x.fillRect(p.x-4,p.y-9,2,2);x.fillRect(p.x+3,p.y-9,2,2);if(hidden){x.fillStyle='#e6edc777';x.beginPath();x.arc(p.x,p.y,25,0,7);x.fill()}requestAnimationFrame(draw)}function finish(text,sub){active=false;const box=document.querySelector('#intro');box.classList.remove('hidden');box.querySelector('.kicker').textContent=text;box.querySelector('h2').textContent=sub;document.querySelector('#start').textContent=won?'Play again':'Try again'}function tick(now){let dt=Math.min(.04,(now-last)/1000);last=now;if(active){elapsed+=dt;document.querySelector('#rec').textContent=String(Math.floor(elapsed/60)).padStart(2,'0')+':'+String(Math.floor(elapsed%60)).padStart(2,'0');let dx=(keys.has('ArrowRight')||keys.has('d')?1:0)-(keys.has('ArrowLeft')||keys.has('a')?1:0),dy=(keys.has('ArrowDown')||keys.has('s')?1:0)-(keys.has('ArrowUp')||keys.has('w')?1:0);if(dx||dy){let l=Math.hypot(dx,dy);p.x=Math.max(15,Math.min(W-15,p.x+dx/l*145*dt));p.y=Math.max(115,Math.min(H-16,p.y+dy/l*145*dt));steps++}for(let a of fragments)if(!a.got&&Math.hypot(a.x-p.x,a.y-p.y)<23){a.got=true;document.querySelector('#count').textContent=fragments.filter(q=>q.got).length;document.querySelector('#status').textContent='The tape remembers you.'}let got=fragments.filter(a=>a.got).length;if(got===5&&Math.hypot(910-p.x,322-p.y)<48){won=true;finish('EXIT FOUND','You made it out.');document.querySelector('#status').textContent='The gate was real.'}if(!hidden){let d=Math.hypot(monster.x-p.x,monster.y-p.y);if(d>25){monster.x+=(p.x-monster.x)/d*48*dt;monster.y+=(p.y-monster.y)/d*48*dt}if(d<20){lost=true;finish('TAPE ENDED','It found you.');document.querySelector('#status').textContent='Something followed you home.'}}}requestAnimationFrame(tick)}document.querySelector('#start').onclick=()=>{if(won||lost){fragments.forEach(a=>a.got=false);p.x=480;p.y=380;monster.x=765;monster.y=260;elapsed=0;document.querySelector('#count').textContent='0';document.querySelector('#rec').textContent='00:00';won=lost=false}active=true;document.querySelector('#intro').classList.add('hidden');document.querySelector('#status').textContent='Five fragments. Then the gate.'};document.querySelector('#hide').onpointerdown=()=>hidden=true;document.querySelector('#hide').onpointerup=()=>hidden=false;addEventListener('keydown',e=>{let k=e.key.length===1?e.key.toLowerCase():e.key;if(['ArrowUp','ArrowDown','ArrowLeft','ArrowRight',' '].includes(e.key))e.preventDefault();if(e.key===' ')hidden=true;keys.add(k)});addEventListener('keyup',e=>{keys.delete(e.key.length===1?e.key.toLowerCase():e.key);if(e.key===' ')hidden=false});document.querySelectorAll('.touch button[data-key]').forEach(b=>{let k=b.dataset.key;b.onpointerdown=e=>{e.preventDefault();keys.add(k)};b.onpointerup=b.onpointercancel=b.onpointerleave=()=>keys.delete(k)});draw();requestAnimationFrame(tick)})();
</script></body></html>`);
BUILD_PAGE
fi

if [[ ! -f "$OUTPUT_DIR/index.html" ]]; then
  echo "Build did not create $OUTPUT_DIR/index.html" >&2
  exit 1
fi
METADATA_DIR="/home/runner/work/_temp/omgithub-web"
METADATA_FILE="$METADATA_DIR/deployment-output.json"
run mkdir -p "$METADATA_DIR"
run node - "$PROJECT_DIR" "$OUTPUT_DIR" "$METADATA_FILE" <<'WRITE_METADATA'
const fs = require('node:fs');
const path = require('node:path');
const [project, directory, file] = process.argv.slice(2);
fs.writeFileSync(file, JSON.stringify({ project: path.resolve(project), directory: path.resolve(directory) }));
WRITE_METADATA

run node - "$OUTPUT_DIR" "$PORT" <<'SERVE'
const http = require('node:http');
const fs = require('node:fs');
const path = require('node:path');
const root = path.resolve(process.argv[2]);
const port = Number(process.argv[3]);
const types = { '.html':'text/html; charset=utf-8', '.js':'text/javascript; charset=utf-8', '.css':'text/css; charset=utf-8', '.json':'application/json', '.png':'image/png', '.jpg':'image/jpeg', '.svg':'image/svg+xml', '.ico':'image/x-icon' };
const server = http.createServer((req, res) => {
  let requested;
  try { requested = decodeURIComponent(new URL(req.url, 'http://localhost').pathname); }
  catch { res.writeHead(400).end('Bad request'); return; }
  let file = path.resolve(root, '.' + requested);
  if (!file.startsWith(root + path.sep) && file !== root) { res.writeHead(403).end('Forbidden'); return; }
  try { if (fs.statSync(file).isDirectory()) file = path.join(file, 'index.html'); }
  catch { file = path.join(root, 'index.html'); }
  fs.readFile(file, (error, data) => {
    if (error) { res.writeHead(404).end('Not found'); return; }
    res.writeHead(200, { 'Content-Type': types[path.extname(file)] || 'application/octet-stream', 'Cache-Control': 'no-cache', 'X-Content-Type-Options': 'nosniff' });
    res.end(data);
  });
});
server.listen(port, '0.0.0.0', () => console.log(`Level 94 preview serving ${root} on port ${port}`));
for (const signal of ['SIGINT', 'SIGTERM']) process.on(signal, () => server.close(() => process.exit(0)));
SERVE
