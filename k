<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Dear Aaron 💘</title>
  <style>
    :root{
      --bg1:#fff6fb;
      --bg2:#ffe9f2;
      --ink:#2a1f2a;
      --pink:#ff4fa3;
      --pink2:#ff8ac8;
      --card:#ffffffcc;
      --shadow: 0 18px 45px rgba(20,10,20,.12);
      --radius: 22px;
    }
    *{box-sizing:border-box}
    html,body{height:100%}
    body{
      margin:0;
      font-family: ui-rounded, system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial, "Apple Color Emoji","Segoe UI Emoji";
      color:var(--ink);
      background: radial-gradient(1200px 800px at 20% 0%, var(--bg2), var(--bg1));
      overflow-x:hidden;
    }

    /* subtle floating hearts */
    .floating-hearts{ position:fixed; inset:0; pointer-events:none; opacity:.28; z-index:0; }

    .wrap{
      min-height:100%;
      display:grid;
      place-items:center;
      padding:28px 16px;
      position:relative;
      z-index:1;
    }
    .card{
      width:min(760px, 92vw);
      background:var(--card);
      border:1px solid rgba(0,0,0,.06);
      box-shadow:var(--shadow);
      border-radius:var(--radius);
      padding:26px 22px;
      backdrop-filter: blur(10px);
      position:relative;
      overflow:hidden;
    }
    .topline{
      display:flex;
      align-items:center;
      justify-content:space-between;
      gap:12px;
      margin-bottom:10px;
      opacity:.95;
    }
    .badge{
      display:inline-flex;
      align-items:center;
      gap:10px;
      padding:8px 12px;
      border-radius:999px;
      background: linear-gradient(90deg, rgba(255,79,163,.14), rgba(255,138,200,.10));
      border:1px solid rgba(255,79,163,.22);
      font-size:13px;
    }
    .badge b{letter-spacing:.2px}
    .tiny{
      font-size:12px;
      opacity:.75;
      line-height:1.25;
      text-align:right;
    }

    h1{
      margin: 12px 0 8px;
      font-size: clamp(28px, 3.4vw, 44px);
      letter-spacing:-.6px;
      line-height:1.05;
    }
    .sub{
      margin:0 0 18px;
      font-size: clamp(15px, 1.5vw, 18px);
      opacity:.85;
      line-height:1.45;
    }

    .section{ display:none; animation: fadeUp .5s ease both; }
    .section.active{ display:block; }
    @keyframes fadeUp{ from{opacity:0; transform: translateY(10px)} to{opacity:1; transform: translateY(0)} }

    /* burst canvas */
    .burst{ position:absolute; inset:0; pointer-events:none; opacity:.92; z-index:2; }
    .reveal{ position:relative; z-index:3; }

    /* buttons */
    .btnrow{
      display:flex;
      gap:12px;
      flex-wrap:wrap;
      margin-top: 18px;
      position:relative;
      min-height: 82px; /* gives the “No” room to flee */
    }
    button{
      border:0;
      border-radius: 999px;
      padding: 14px 18px;
      font-size: 16px;
      cursor:pointer;
      transition: transform .12s ease, filter .12s ease, opacity .12s ease;
      user-select:none;
      -webkit-tap-highlight-color: transparent;
    }
    button:active{transform: scale(.98)}
    .yes{
      background: linear-gradient(180deg, var(--pink), #ff2b8f);
      color:white;
      box-shadow: 0 14px 26px rgba(255,79,163,.28);
      font-weight:800;
    }
    .no{
      background: rgba(42,31,42,.08);
      color: var(--ink);
      border: 1px solid rgba(42,31,42,.15);
      position:absolute;
      left: 170px;
      top: 0;
      font-weight:700;
    }

    .tools{
      margin-top:12px;
      display:flex;
      gap:10px;
      align-items:center;
      flex-wrap:wrap;
    }
    .toolBtn{
      background: linear-gradient(180deg, rgba(255,79,163,.18), rgba(255,79,163,.10));
      border:1px solid rgba(255,79,163,.28);
      color: var(--ink);
      font-weight:700;
      padding: 10px 14px;
    }
    .toolStatus{
      font-size:13px;
      opacity:.75;
      line-height:1.25;
    }

    .count{
      margin-top: 14px;
      font-size: 13px;
      opacity:.82;
    }
    .toast{
      margin-top:10px;
      font-size:13px;
      opacity:.0;
      transform: translateY(6px);
      transition: opacity .2s ease, transform .2s ease;
    }
    .toast.show{ opacity:.78; transform: translateY(0); }

    /* yes page note */
    .note{
      background: white;
      border-radius: 18px;
      padding: 18px 16px;
      border:1px solid rgba(0,0,0,.06);
      box-shadow: 0 14px 30px rgba(20,10,20,.08);
      margin: 10px 0 18px;
      line-height:1.55;
      font-size: 16px;
    }

    /* spotify compact */
    .spotifyWrap{
      margin: 10px 0 18px;
      padding: 14px 14px;
      border-radius: 18px;
      background: rgba(255,255,255,.9);
      border:1px solid rgba(0,0,0,.06);
      box-shadow: 0 14px 30px rgba(20,10,20,.06);
    }
    .spotifyLabel{ font-weight:900; margin-bottom:10px; }
    .spotifyHint{ font-size:13px; opacity:.72; margin-top:8px; line-height:1.35; }

    /* typewriter note */
    .typeNote{ position:relative; overflow:hidden; }
    .letterTop{
      display:flex;
      align-items:center;
      justify-content:space-between;
      gap:12px;
      margin-bottom:10px;
      padding-bottom:10px;
      border-bottom:1px dashed rgba(0,0,0,.12);
      opacity:.9;
    }
    .stamp{ font-size:18px; }
    .meta{ font-size:13px; opacity:.75; font-weight:700; }
    .typed{ white-space:pre-wrap; line-height:1.6; }
    .cursor{
      display:inline-block;
      margin-left:2px;
      opacity:.9;
      animation: blink 0.9s steps(1) infinite;
    }
    @keyframes blink{ 50%{opacity:0} }

    /* hidden until typing finishes */
    .revealBlock{
      opacity:0;
      transform: translateY(10px);
      transition: opacity .6s ease, transform .6s ease;
    }
    .revealBlock.show{
      opacity:1;
      transform: translateY(0);
    }

    /* gallery */
    .gallery{
      display:grid;
      grid-template-columns: 1fr;
      gap:12px;
      margin: 10px 0 24px;
    }
    .viewer{
      border-radius: 18px;
      overflow:hidden;
      border:1px solid rgba(0,0,0,.08);
      background:white;
      box-shadow: 0 14px 30px rgba(20,10,20,.08);
      position:relative;
      aspect-ratio: 16/10;
      display:grid;
      place-items:center;
    }
    .viewer img{ width:100%; height:100%; object-fit:cover; display:block; }
    .viewer .placeholder{ padding: 26px; text-align:center; opacity:.75; line-height:1.4; }
    .gcontrols{ display:flex; gap:10px; align-items:center; justify-content:space-between; flex-wrap:wrap; }
    .gbtn{
      background: rgba(42,31,42,.08);
      border:1px solid rgba(42,31,42,.15);
      color:var(--ink);
      padding: 10px 14px;
      font-weight:800;
    }
    .dots{ display:flex; gap:6px; align-items:center; }
    .dot{
      width:8px; height:8px; border-radius:999px;
      background: rgba(42,31,42,.25);
      border:1px solid rgba(42,31,42,.15);
      opacity:.6;
    }
    .dot.active{ background: var(--pink); opacity:1 }

    /* envelope */
    .envelopeWrap{
      margin-top: 18px;
      padding-top: 14px;
      border-top:1px dashed rgba(0,0,0,.12);
    }
    .envelopeBtn{
      width:100%;
      border-radius: 18px;
      padding: 14px 16px;
      background: linear-gradient(180deg, rgba(255,138,200,.18), rgba(255,79,163,.12));
      border:1px solid rgba(255,79,163,.24);
      font-weight:900;
      display:flex;
      justify-content:space-between;
      align-items:center;
    }
    .secret{
      margin-top: 10px;
      display:none;
      background:white;
      border-radius: 18px;
      padding: 14px 14px;
      border:1px solid rgba(0,0,0,.06);
      box-shadow: 0 14px 30px rgba(20,10,20,.06);
      line-height:1.5;
      font-size: 15px;
    }
    .Rlink{
      display:inline-block;
      margin-top:10px;
      padding: 10px 12px;
      border-radius: 12px;
      background: rgba(255,79,163,.10);
      border:1px solid rgba(255,79,163,.22);
      color: var(--ink);
      text-decoration:none;
      font-weight:900;
    }

    @media (max-width:520px){ .no{left: 140px} }
  </style>
</head>

<body>
  <canvas class="floating-hearts" id="bgHearts"></canvas>

  <div class="wrap">
    <div class="card">

      <div class="topline">
        <div class="badge">💌 <b>Valentine.exe</b> <span style="opacity:.7">for Aaron</span></div>
        <div class="tiny">
          Landing page has silly sounds.<br/>
          Music lives on the Yes page (Spotify controls).
        </div>
      </div>

      <canvas class="burst" id="burst"></canvas>

      <!-- LANDING -->
      <section class="section active reveal" id="landing">
        <h1>Dear Aaron, Will you be my Valentine?</h1>
        <p class="sub">Please select your destiny. One button is… uncooperative. 💖</p>

        <div class="tools">
          <button class="toolBtn" id="toggleSfxBtn">🔊 Sound: ON</button>
          <div class="toolStatus" id="sfxStatus">Boops armed and ready.</div>
        </div>

        <div class="btnrow" id="btnRow">
          <button class="yes" id="yesBtn">Yes 💘</button>
          <button class="no" id="noBtn">No 🙃</button>
        </div>

        <div class="count" id="noCount">“No” clicks: 0</div>
        <div class="toast" id="toast"></div>
      </section>

      <!-- YES PAGE -->
      <section class="section" id="yesPage">
        <h1>Heck yes. 💞</h1>
        <p class="sub">Welcome to the good timeline.</p>

        <!-- Spotify Compact Embed -->
        <div class="spotifyWrap">
          <div class="spotifyLabel">🎶 Press play for “Hanging by a Thread”</div>
          <iframe
            style="border-radius:16px"
            src="https://open.spotify.com/embed/track/7gwMABXj9PBmNyVIAFQZsY?utm_source=generator&theme=0"
            width="100%"
            height="80"
            frameborder="0"
            allowfullscreen=""
            allow="autoplay; clipboard-write; encrypted-media; fullscreen; picture-in-picture"
            loading="lazy"></iframe>
          <div class="spotifyHint">Spotify usually won’t autoplay here. Tap play once and you’re golden. 💚</div>
        </div>

        <!-- Typewriter letter -->
        <div class="note typeNote">
          <div class="letterTop">
            <span class="stamp">💌</span>
            <span class="meta">To: Aaron • From: Meredith</span>
          </div>
          <div id="typedNote" class="typed"></div>
          <div class="cursor" id="cursor">▍</div>
        </div>

        <!-- Reveals after typing -->
        <div id="afterTyping" class="revealBlock">
          <div class="gallery">
            <div class="viewer" id="viewer">
              <div class="placeholder" id="placeholder">
                Add your photos in the JS array (search “const images”).<br/>
                Then this becomes your slideshow. 📸
              </div>
              <img id="photo" alt="Us" style="display:none;">
            </div>

            <div class="gcontrols">
              <button class="gbtn" id="prevBtn">◀ Prev</button>
              <div class="dots" id="dots"></div>
              <button class="gbtn" id="nextBtn">Next ▶</button>
            </div>
          </div>

          <div class="envelopeWrap">
            <button class="envelopeBtn" id="envelopeBtn">
              <span>✉️ Secret letter envelope</span>
              <span id="envChevron">▾</span>
            </button>

            <div class="secret" id="secret">
              <b>Psst…</b> open only if you’re Aaron (and you said yes).<br/>
              Here’s the private link:
              <br/>
              <a class="Rlink" id="privateLink" href="https://YOUR-PRIVATE-LINK-HERE.com" target="_blank" rel="noopener">
                Open the secret link 🔐
              </a>
              <div style="margin-top:8px; opacity:.75; font-size:13px;">
                Replace the URL in the code with your real private gallery link.
              </div>
            </div>
          </div>
        </div>
      </section>

    </div>
  </div>

<script>
/* ---------------------------
   SILLY SFX (Web Audio, no files)
---------------------------- */
let sfxEnabled = true;
let audioCtx = null;

const toggleSfxBtn = document.getElementById("toggleSfxBtn");
const sfxStatus = document.getElementById("sfxStatus");

function getCtx(){
  if (!audioCtx) audioCtx = new (window.AudioContext || window.webkitAudioContext)();
  return audioCtx;
}
async function unlockAudio(){
  const ctx = getCtx();
  if (ctx.state === "suspended") {
    try { await ctx.resume(); } catch(e){}
  }
}
function playTone({freq=440, dur=0.08, type="sine", gain=0.06, slideTo=null} = {}){
  if (!sfxEnabled) return;
  const ctx = getCtx();
  const o = ctx.createOscillator();
  const g = ctx.createGain();
  o.type = type;
  o.frequency.value = freq;
  g.gain.value = 0.0001;
  o.connect(g); g.connect(ctx.destination);

  const t = ctx.currentTime;
  g.gain.setValueAtTime(0.0001, t);
  g.gain.exponentialRampToValueAtTime(gain, t + 0.01);
  g.gain.exponentialRampToValueAtTime(0.0001, t + dur);

  if (slideTo) {
    o.frequency.setValueAtTime(freq, t);
    o.frequency.exponentialRampToValueAtTime(slideTo, t + dur);
  }

  o.start(t);
  o.stop(t + dur + 0.02);
}
function pop(){ playTone({freq: 560 + Math.random()*220, dur: 0.055, type:"triangle", gain:0.05, slideTo: 160}); }
function boop(){ playTone({freq: 240 + Math.random()*80, dur: 0.075, type:"square", gain:0.03, slideTo: 210}); }
function sparkle(){
  const base = 720 + Math.random()*240;
  playTone({freq: base, dur: 0.05, type:"sine", gain:0.03, slideTo: base*1.35});
  setTimeout(()=> playTone({freq: base*1.2, dur: 0.05, type:"sine", gain:0.02, slideTo: base*1.6}), 45);
  setTimeout(()=> playTone({freq: base*1.4, dur: 0.05, type:"sine", gain:0.015, slideTo: base*2.0}), 90);
}

toggleSfxBtn.addEventListener("click", async () => {
  await unlockAudio();
  sfxEnabled = !sfxEnabled;
  toggleSfxBtn.textContent = sfxEnabled ? "🔊 Sound: ON" : "🔇 Sound: OFF";
  sfxStatus.textContent = sfxEnabled ? "Boops armed and ready." : "Quiet mode (stealth Valentine).";
  if (sfxEnabled) sparkle();
});

// unlock audio on first interaction anywhere
window.addEventListener("pointerdown", unlockAudio, { once: true });

/* ---------------------------
   HEART BURST ANIMATION
---------------------------- */
const burstCanvas = document.getElementById("burst");
const bctx = burstCanvas.getContext("2d");
let particles = [];
let burstRunning = false;

function resizeBurst() {
  const card = document.querySelector(".card");
  const rect = card.getBoundingClientRect();
  burstCanvas.width = Math.floor(rect.width * devicePixelRatio);
  burstCanvas.height = Math.floor(rect.height * devicePixelRatio);
  burstCanvas.style.width = rect.width + "px";
  burstCanvas.style.height = rect.height + "px";
  bctx.setTransform(devicePixelRatio,0,0,devicePixelRatio,0,0);
}
window.addEventListener("resize", resizeBurst);

const ICONS = ["💖","💘","💗","💞","💕","✨","🌹","🍓","🫶","💋"];

function spawnBurst() {
  resizeBurst();
  const w = burstCanvas.width / devicePixelRatio;
  const h = burstCanvas.height / devicePixelRatio;
  const cx = w * 0.5;
  const cy = h * 0.28;

  particles = [];
  const n = 95;
  for (let i=0;i<n;i++){
    const a = Math.random() * Math.PI * 2;
    const sp = 1.2 + Math.random() * 3.4;
    particles.push({
      x: cx,
      y: cy,
      vx: Math.cos(a) * sp,
      vy: Math.sin(a) * sp - (1.2 + Math.random()*1.3),
      g: 0.05 + Math.random()*0.06,
      r: 0.75 + Math.random()*0.95,
      t: 0,
      life: 78 + Math.random()*46,
      icon: ICONS[Math.floor(Math.random()*ICONS.length)],
      rot: (Math.random()-0.5)*0.08
    });
  }
}

function drawBurst() {
  if (!burstRunning) return;
  const w = burstCanvas.width / devicePixelRatio;
  const h = burstCanvas.height / devicePixelRatio;
  bctx.clearRect(0,0,w,h);

  particles.forEach(p => {
    p.t++;
    p.vy += p.g;
    p.x += p.vx;
    p.y += p.vy;
    p.vx *= 0.995;
    p.vy *= 0.995;

    const alpha = Math.max(0, 1 - p.t / p.life);
    bctx.globalAlpha = alpha;
    bctx.font = `${18 * p.r}px ui-rounded, system-ui, Apple Color Emoji, Segoe UI Emoji`;
    bctx.save();
    bctx.translate(p.x, p.y);
    bctx.rotate(p.t * p.rot);
    bctx.fillText(p.icon, -8, 8);
    bctx.restore();
  });

  bctx.globalAlpha = 1;
  particles = particles.filter(p => p.t < p.life);

  if (particles.length > 0) requestAnimationFrame(drawBurst);
  else {
    burstRunning = false;
    bctx.clearRect(0,0,w,h);
  }
}

function startBurst(){
  sparkle();
  spawnBurst();
  burstRunning = true;
  drawBurst();
}

/* ---------------------------
   “NO” BUTTON PRANK (polished)
---------------------------- */
const btnRow = document.getElementById("btnRow");
const noBtn = document.getElementById("noBtn");
const yesBtn = document.getElementById("yesBtn");
const noCountEl = document.getElementById("noCount");
const toast = document.getElementById("toast");

let noClicks = 0;
let noScale = 1;
let noEvasionLevel = 1; // ramps up
let swappedOnce = false;

function showToast(msg){
  toast.textContent = msg;
  toast.classList.add("show");
  clearTimeout(showToast._t);
  showToast._t = setTimeout(()=> toast.classList.remove("show"), 1400);
}

function randomizeNoPosition(extraChaos=false) {
  const rowRect = btnRow.getBoundingClientRect();
  const pad = 6;

  const btnW = noBtn.offsetWidth;
  const btnH = noBtn.offsetHeight;

  const maxX = Math.max(pad, rowRect.width - btnW - pad);
  const maxY = Math.max(pad, rowRect.height - btnH - pad);

  let x = pad + Math.random() * maxX;
  let y = pad + Math.random() * maxY;

  if (extraChaos && Math.random() < 0.55) {
    x = (Math.random() < 0.5) ? pad : maxX;
    y = (Math.random() < 0.5) ? pad : maxY;
  }

  noBtn.style.left = x + "px";
  noBtn.style.top = y + "px";
}

function rampNoBehavior(){
  noEvasionLevel = Math.min(6, 1 + Math.floor(noClicks / 2));

  noScale = Math.max(0.42, noScale * 0.88);
  noBtn.style.transform = `scale(${noScale})`;

  const labels = [
    "No 🙃",
    "Nope 🏃‍♂️",
    "Try again 😇",
    "Wrong one 🫣",
    "Nice try 😈",
    "Absolutely not 🚫"
  ];
  noBtn.textContent = labels[Math.min(noEvasionLevel-1, labels.length-1)];
}

function maybeFakeOut(){
  if (noEvasionLevel >= 3 && Math.random() < 0.35) {
    showToast("Almost got it!");
    boop();
    setTimeout(()=> { randomizeNoPosition(true); }, 80);
  }
}

function maybeSwapButtons(){
  if (!swappedOnce && noClicks >= 5 && noClicks <= 7) {
    swappedOnce = true;
    showToast("Wait… did they just move? 🤨");
    pop();
    const yesRect = yesBtn.getBoundingClientRect();
    const rowRect = btnRow.getBoundingClientRect();
    noBtn.style.left = Math.max(6, yesRect.left - rowRect.left + 110) + "px";
    noBtn.style.top = "0px";
    setTimeout(()=> randomizeNoPosition(true), 500);
  }
}

/* dodge when cursor approaches */
btnRow.addEventListener("mousemove", (e) => {
  const r = noBtn.getBoundingClientRect();
  const dx = e.clientX - (r.left + r.width/2);
  const dy = e.clientY - (r.top + r.height/2);
  const dist = Math.hypot(dx, dy);

  const trigger = 95 - (noEvasionLevel * 8);
  if (dist < Math.max(45, trigger)) {
    boop();
    randomizeNoPosition(noEvasionLevel >= 3);
    maybeFakeOut();
  }
});

/* touch devices: dodge on touchstart near it */
noBtn.addEventListener("touchstart", () => {
  if (noEvasionLevel >= 2) {
    boop();
    randomizeNoPosition(true);
  }
}, {passive:true});

/* no click: tally + escalate */
noBtn.addEventListener("click", async (e) => {
  e.preventDefault();
  await unlockAudio();

  noClicks++;
  noCountEl.textContent = `“No” clicks: ${noClicks}`;
  pop();
  setTimeout(boop, 50);

  rampNoBehavior();
  maybeSwapButtons();

  const taunts = [
    "A bold stance.",
    "Weird hill to die on.",
    "Aaron… buddy.",
    "This button is decorative.",
    "It’s giving… incorrect.",
    "Ok now you’re just sightseeing."
  ];
  showToast(taunts[Math.min(noClicks-1, taunts.length-1)]);

  randomizeNoPosition(noEvasionLevel >= 3);

  if (noClicks >= 6) {
    yesBtn.style.transform = "scale(1.02)";
    setTimeout(()=> yesBtn.style.transform = "", 220);
  }
});

/* ---------------------------
   YES: reveal yesPage + start typing sequence
---------------------------- */
const landing = document.getElementById("landing");
const yesPage = document.getElementById("yesPage");

/* typewriter elements */
const typedNoteEl = document.getElementById("typedNote");
const cursorEl = document.getElementById("cursor");
const afterTypingEl = document.getElementById("afterTyping");

/* Edit your love note here */
const loveNoteText =
`My sweet Aaron,

I made this tiny little corner of the internet to say: I choose you, I like you, I adore you,
and I want more ordinary days with you that somehow keep turning magical.

Thank you for being my safe place, my best laugh, and my favorite person to come home to.

Happy Valentine’s Day. I’m yours.

Love,
Meredith ❤️`;

let typingStarted = false;

function typewriter(text, speed=18){
  return new Promise((resolve) => {
    typedNoteEl.textContent = "";
    cursorEl.style.display = "inline-block";
    let i = 0;

    function tick(){
      const ch = text[i];
      if (ch !== undefined) {
        typedNoteEl.textContent += ch;

        let delay = speed + Math.random()*18;
        if (ch === "\n") delay += 60;
        if (ch === "," || ch === ";") delay += 80;
        if (ch === "." || ch === "!" || ch === "?") delay += 140;

        i++;
        setTimeout(tick, delay);
      } else {
        cursorEl.style.display = "none";
        resolve();
      }
    }
    tick();
  });
}

async function startTypingSequence(){
  if (typingStarted) return;
  typingStarted = true;

  sparkle();
  await typewriter(loveNoteText, 16);

  afterTypingEl.classList.add("show");
  sparkle();
}

yesBtn.addEventListener("click", async () => {
  await unlockAudio();
  sparkle();
  setTimeout(sparkle, 120);

  startBurst();
  landing.classList.remove("active");
  yesPage.classList.add("active");
  window.scrollTo({ top: 0, behavior: "smooth" });

  startTypingSequence();
});

/* ---------------------------
   Gallery / Slideshow
   Put your photo paths here
---------------------------- */
const images = [
  // "./images/us1.jpg",
  // "./images/us2.jpg",
  // "./images/us3.jpg",
];

let idx = 0;
const photo = document.getElementById("photo");
const placeholder = document.getElementById("placeholder");
const dots = document.getElementById("dots");

function renderDots(){
  dots.innerHTML = "";
  images.forEach((_, i) => {
    const d = document.createElement("div");
    d.className = "dot" + (i===idx ? " active" : "");
    d.title = `Photo ${i+1}`;
    d.addEventListener("click", () => { idx=i; renderPhoto(); sparkle(); });
    dots.appendChild(d);
  });
}
function renderPhoto(){
  if (!images.length){
    placeholder.style.display = "block";
    photo.style.display = "none";
    dots.innerHTML = "";
    return;
  }
  placeholder.style.display = "none";
  photo.style.display = "block";
  photo.src = images[idx];
  renderDots();
}
document.getElementById("prevBtn").addEventListener("click", async () => {
  await unlockAudio(); boop();
  if (!images.length) return;
  idx = (idx - 1 + images.length) % images.length;
  renderPhoto();
});
document.getElementById("nextBtn").addEventListener("click", async () => {
  await unlockAudio(); boop();
  if (!images.length) return;
  idx = (idx + 1) % images.length;
  renderPhoto();
});
renderPhoto();

/* ---------------------------
   Envelope toggle
---------------------------- */
const envelopeBtn = document.getElementById("envelopeBtn");
const secret = document.getElementById("secret");
const chev = document.getElementById("envChevron");

envelopeBtn.addEventListener("click", async () => {
  await unlockAudio();
  const open = secret.style.display === "block";
  secret.style.display = open ? "none" : "block";
  chev.textContent = open ? "▾" : "▴";
  open ? boop() : sparkle();
});

/* ---------------------------
   Floating hearts background
---------------------------- */
const bg = document.getElementById("bgHearts");
const bgctx = bg.getContext("2d");
let bgParts = [];

function resizeBg(){
  bg.width = Math.floor(innerWidth * devicePixelRatio);
  bg.height = Math.floor(innerHeight * devicePixelRatio);
  bg.style.width = innerWidth + "px";
  bg.style.height = innerHeight + "px";
  bgctx.setTransform(devicePixelRatio,0,0,devicePixelRatio,0,0);
}
window.addEventListener("resize", resizeBg);

function initBg(){
  resizeBg();
  bgParts = [];
  const n = Math.floor(Math.min(42, innerWidth / 18));
  for (let i=0;i<n;i++){
    bgParts.push({
      x: Math.random()*innerWidth,
      y: Math.random()*innerHeight,
      s: 0.8 + Math.random()*1.8,
      v: 0.15 + Math.random()*0.35,
      w: 0.8 + Math.random()*1.2,
      icon: ["♡","♥","❥","✦","✿"][Math.floor(Math.random()*5)],
      a: 0.06 + Math.random()*0.12
    });
  }
}

function tickBg(){
  bgctx.clearRect(0,0,innerWidth,innerHeight);
  bgParts.forEach(p=>{
    p.y += p.v;
    p.x += Math.sin((p.y/80)) * 0.25 * p.w;
    if (p.y > innerHeight + 20) {
      p.y = -20;
      p.x = Math.random()*innerWidth;
    }
    bgctx.globalAlpha = p.a;
    bgctx.font = `${18*p.s}px ui-rounded, system-ui, Apple Color Emoji, Segoe UI Emoji`;
    bgctx.fillText(p.icon, p.x, p.y);
  });
  bgctx.globalAlpha = 1;
  requestAnimationFrame(tickBg);
}

window.addEventListener("load", () => {
  initBg();
  tickBg();
  randomizeNoPosition(false);
  startBurst();
  if (afterTypingEl) afterTypingEl.classList.remove("show");
});
</script>
</body>
</html>
