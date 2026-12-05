#pragma once
#include <Arduino.h>

const char CHROMA_HTML[] PROGMEM = R"rawliteral(
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>CHROMA Pixel Editor</title>
<style>
:root{color-scheme:dark;--bg:#101014;--panel:#1b1b23;--accent:#c6b5ff;--muted:#aaa5b8}
*{box-sizing:border-box}body{margin:0;padding:22px;font:16px system-ui,sans-serif;background:var(--bg);color:#f6f3ff}
main{max-width:520px;margin:auto}h1{margin:0;font-size:28px;letter-spacing:.14em}p{color:var(--muted);margin:6px 0 18px}
.panel{background:var(--panel);padding:16px;border:1px solid #33303e;border-radius:18px;margin:14px 0}
#grid{display:grid;grid-template-columns:repeat(8,1fr);gap:6px;touch-action:manipulation}
.cell{aspect-ratio:1;border:1px solid #ffffff25;border-radius:7px;background:#08080b;padding:0}
.controls{display:flex;gap:10px;align-items:center;flex-wrap:wrap}
input[type=color]{width:54px;height:42px;border:0;background:none}
button{border:0;border-radius:12px;padding:11px 14px;background:var(--accent);color:#191323;font-weight:650}
button.secondary{background:#34313e;color:#f6f3ff}
#status{min-height:1.4em;color:var(--muted);font-size:14px}
</style>
</head>
<body><main>
<h1>CHROMA</h1><p>Draw a design on the 8 × 8 pixel display.</p>
<section class="panel"><div id="grid" aria-label="64 pixel editor"></div></section>
<section class="panel">
<div class="controls"><label>Colour <input id="colour" type="color" value="#b9a7ff"></label>
<button id="paint">Fill all</button><button class="secondary" id="clear">Clear</button></div>
<div class="controls" style="margin-top:12px"><button id="send">Send to CHROMA</button><button class="secondary" id="load">Load saved</button></div>
<p id="status" role="status">Connect to CHROMA-SETUP, then open this page.</p>
</section>
</main>
<script>
const grid=document.querySelector('#grid'), picker=document.querySelector('#colour'), statusEl=document.querySelector('#status');
let pixels=Array(64).fill('#000000');
function render(){grid.innerHTML='';pixels.forEach((c,i)=>{const b=document.createElement('button');b.className='cell';b.style.background=c;b.title='Pixel '+(i+1);b.setAttribute('aria-label','Pixel '+(i+1));b.addEventListener('click',()=>{pixels[i]=picker.value.toUpperCase();render()});grid.appendChild(b)})}
async function request(path,options){const r=await fetch(path,options);if(!r.ok)throw new Error(await r.text());return r}
document.querySelector('#paint').onclick=()=>{pixels.fill(picker.value.toUpperCase());render()};
document.querySelector('#clear').onclick=()=>{pixels.fill('#000000');render()};
document.querySelector('#send').onclick=async()=>{try{statusEl.textContent='Sending…';await request('/api/design',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({pixels})});statusEl.textContent='Design sent and saved on the device.'}catch(e){statusEl.textContent='Could not send: '+e.message}};
document.querySelector('#load').onclick=async()=>{try{const r=await request('/api/design');const d=await r.json();if(!Array.isArray(d.pixels)||d.pixels.length!==64)throw new Error('Unexpected design data');pixels=d.pixels;render();statusEl.textContent='Saved design loaded.'}catch(e){statusEl.textContent='Could not load: '+e.message}};
render();
</script>
</body></html>
)rawliteral";
