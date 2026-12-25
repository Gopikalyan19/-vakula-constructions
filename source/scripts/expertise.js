
  // Drawing: the scene holds while each package is drawn in, then scrolling carries on
  const build = $('#build'), scene = $('#scene'), draw = $('#draw'), truck = $('#truck');
  const stages = $$('.st'), labels = $$('.lbl'), panels = $$('.panel'), steps = $$('#steps button');
  const END = 7.2, FULL = [0, -24, 1000, 620], cams = [FULL, [370, 78, 600, 388], [40, 360, 330, 190], [10, 80, 450, 320], [385, 40, 275, 194], [440, 200, 280, 235], [410, -45, 580, 465], FULL];
  const small = matchMedia('(max-width: 1151px)');
  let unit = 0, live = false, queued = false, cw = 1, ch = 1, em = 1, room = 0, seen = {};
  const fresh = (key, value) => seen[key] !== value && ((seen[key] = value), true);   // only touch the page when something changed
  const render = () => {
    queued = false; if (!live) return;
    const t = Math.min(END, Math.max(0, -build.getBoundingClientRect().top / unit)), on = Math.min(6, Math.round(t));
    stages.forEach((s, i) => { const p = clamp((t - i - .45) / .55); if (fresh('p' + i, p)) { s.style.setProperty('--p', p); steps[i].firstElementChild.style.setProperty('--w', p); }
      const hide = p === 1 || (small.matches && t >= 1 && i > Math.floor(t) + 1); if (fresh('g' + i, hide)) ghosts[i].style.visibility = hide ? 'hidden' : '';   // outlines of what is still to come
    });
    if (fresh('on', on)) {
      stages.forEach((s, i) => s.classList.toggle('on', on === i + 1)); panels.forEach((p, i) => p.classList.toggle('on', on === i));
      steps.forEach((b, i) => on === i + 1 ? b.setAttribute('aria-current', 'step') : b.removeAttribute('aria-current'));
    }
    if (fresh('idle', t < .4)) draw.classList.toggle('idle', t < .4);
    const label = t > on - .25 && t < 6.2 ? on : 0; if (fresh('label', label)) labels.forEach((l, i) => l.classList.toggle('on', label === i + 1));
    // on short screens a long list slides up while its package is on show
    const over = tall[on] - room; if (over > 1) { const y = Math.round((over + 14) * clamp((t - on + (on ? .2 : -.08)) / .5)); if (fresh('y' + on, y)) panels[on].style.top = -y + 'px'; }
    const go = clamp((t - 6.2) / (END - 6.2)), from = small.matches ? -50 : 950 - cw * 620 / ch;   // drives in from beyond the left edge
    if (fresh('go', go)) {
      truck.style.opacity = go > 0 ? 1 : 0; truck.style.transform = 'translateX(' + (from + (490 - from) * go) + 'px)';
      wheels3.forEach(w => { w.style.transform = 'rotate(' + (490 - from) * go / 3.6 + 'rad)'; });
    }
    let v = FULL;
    if (small.matches) { const k = t > 6 ? 6 : Math.floor(t), f = clamp(t > 6 ? go * 2 : (t - k - .3) / .5), e = f * f * (3 - 2 * f); v = cams[k].map((a, n) => a + (cams[k + 1][n] - a) * e); }
    const box = v.map(n => n.toFixed(1)).join(' ');
    if (fresh('box', box)) { draw.setAttribute('viewBox', box); draw.style.setProperty('--fs', 12.5 * em * Math.max(v[2] / cw, v[3] / ch) + 'px'); }
  };
  const ghosts = $$('.ghost', draw), wheels3 = $$('.wh', truck), holder = $('#panels'); let tall = [];
  const size = () => {
    const vh = document.documentElement.clientHeight;
    live = !still && vh >= (small.matches ? 300 : 600);
    draw.style.height = ''; draw.setAttribute('preserveAspectRatio', small.matches ? 'xMidYMid' : 'xMaxYMax');
    build.classList.toggle('live', live); build.classList.remove('tight', 'slide'); panels.forEach(p => { p.style.top = ''; });
    unit = small.matches ? Math.max(vh * .7, 460) : vh * .7;
    if (live) { // make the longest package fit: smaller text and drawing on phones, then let long lists slide; on computers lay everything out plainly
      const extra = () => Math.max(...panels.map(p => p.offsetHeight)) - holder.clientHeight;
      if (extra() > 0 && !small.matches) { live = false; build.classList.remove('live'); }
      else if (extra() > 0) {
        build.classList.add('tight');
        if (extra() > 0 && !matchMedia('(max-height: 599px) and (orientation: landscape)').matches) draw.style.height = Math.max(Math.min(draw.clientHeight, Math.max(170, vh * .3)), draw.clientHeight - extra()) + 'px';
        build.classList.toggle('slide', extra() > 1);
      }
    }
    build.style.height = live ? vh + unit * END + 'px' : '';
    if (!live) { draw.classList.remove('idle'); stages.forEach((s, i) => { s.style.removeProperty('--p'); ghosts[i].style.visibility = ''; }); draw.setAttribute('viewBox', FULL.join(' ')); }
    cw = draw.clientWidth; ch = draw.clientHeight; em = Math.max(1, parseFloat(getComputedStyle(document.documentElement).fontSize) / 16); room = holder.clientHeight; tall = panels.map(p => p.offsetHeight); seen = {};
    render();
  };
  addEventListener('scroll', () => { if (!queued) { queued = true; requestAnimationFrame(render); } }, { passive: true });
  addEventListener('resize', size); size(); document.fonts.ready.then(size);
  const toPackage = n => live ? scrollTo({ top: build.offsetTop + unit * n }) : $('#package-' + n).scrollIntoView();
  $$('[data-go]').forEach(b => b.onclick = () => toPackage(+b.dataset.go));

  // Sector panels: one open at a time, by hover, click, keyboard or link
  const secs = $$('.sec'); let wait;
  const openSec = s => secs.forEach(o => { o.classList.toggle('open', o === s); $('button', o).setAttribute('aria-expanded', o === s); });
  // on phones a panel closing above moves the page: bring the opened one back into view
  const settle = s => setTimeout(() => { if (small.matches && s.getBoundingClientRect().top < 70) s.scrollIntoView(); }, 750);
  secs.forEach(s => {
    $('button', s).onclick = () => { openSec(s); settle(s); };
    s.addEventListener('pointerenter', e => { if (e.pointerType === 'mouse' && !small.matches) wait = setTimeout(openSec, 120, s); });
    s.addEventListener('pointerleave', () => clearTimeout(wait));
  });
  const fromHash = () => {
    const s = /^#sector-[1-6]$/.test(location.hash) && $(location.hash), p = location.hash.match(/^#package-([1-6])$/);
    if (s) { openSec(s); s.scrollIntoView(); settle(s); }
    if (p) toPackage(+p[1]);
  };
  addEventListener('hashchange', fromHash); fromHash();
  $$('a[href^="#sector-"], a[href^="#package-"]').forEach(a => a.addEventListener('click', e => { e.preventDefault(); history.replaceState(null, '', a.hash); fromHash(); }));

  // Chart dots appear when the chart comes into view
  const mx = $('.mx');
  $$('tbody th > span', mx).forEach((s, i) => { const t = $('img', secs[i]).cloneNode(); t.alt = ''; t.className = 'thumb'; s.prepend(t); });
  new IntersectionObserver((es, o) => es.forEach(e => { if (e.isIntersecting) { mx.classList.add('seen'); o.disconnect(); } }), { threshold: .2 }).observe(mx);

  // Enquiry sentence: the plain selects hold the choices, a styled menu replaces the browser's own list
  const picks = $$('#ask select'), send = $('#send'), places = [];
  const compose = () => {
    const [what, where] = picks.map(p => p.selectedOptions[0].text);
    const body = 'Hello Vakula Constructions,\r\n\r\nI need ' + what + ' for ' + where + '.\r\n\r\nLocation: \r\nTimeline: \r\nPhone: \r\n';
    send.href = 'mailto:hello@vakulaconstructions.com?subject=' + encodeURIComponent('Enquiry: ' + what + ' for ' + where) + '&body=' + encodeURIComponent(body);
    places.forEach(f => f());
  };
  picks.forEach((sel, n) => {
    const wrap = document.createElement('span'), btn = document.createElement('button'), list = document.createElement('ul');
    const name = sel.getAttribute('aria-label'), opts = [...sel.options]; let at = 0, typed = '', clear;
    wrap.className = 'relative inline-block max-w-full'; sel.replaceWith(wrap);
    btn.type = 'button'; btn.className = 'pick'; btn.setAttribute('aria-haspopup', 'listbox'); btn.setAttribute('aria-controls', 'pick' + n);
    list.id = 'pick' + n; list.className = 'pick-list'; list.tabIndex = -1; list.setAttribute('role', 'listbox'); list.setAttribute('aria-label', name);
    const items = opts.map((o, i) => {
      const li = document.createElement('li'); li.id = list.id + '-' + i; li.setAttribute('role', 'option'); li.textContent = o.text;
      li.onclick = () => { choose(i); toggle(false); btn.focus(); };
      li.onpointermove = () => point(i);
      return li;
    });
    list.append(...items); sel.hidden = true; sel.className = ''; wrap.append(sel, btn, list);
    const show = () => { btn.textContent = sel.selectedOptions[0].text; btn.setAttribute('aria-label', name + ': ' + btn.textContent); items.forEach((li, i) => li.setAttribute('aria-selected', i === sel.selectedIndex)); compose(); };
    const choose = i => { sel.selectedIndex = i; show(); };
    const point = i => { at = (i + items.length) % items.length; items.forEach((li, k) => li.classList.toggle('at', k === at)); list.setAttribute('aria-activedescendant', items[at].id); };
    const toggle = open => {
      btn.setAttribute('aria-expanded', open); wrap.classList.toggle('open', open);
      if (!open) return;
      const r = btn.getBoundingClientRect(), h = list.offsetHeight + 12;
      list.classList.toggle('up', r.bottom + h > innerHeight && r.top - h > 70);
      point(sel.selectedIndex); list.focus({ preventScroll: true });
    };
    // keep the menu inside the screen, also while it is closed
    places.push(() => { list.style.left = Math.min(0, document.documentElement.clientWidth - 20 - btn.getBoundingClientRect().left - list.offsetWidth) + 'px'; });
    btn.onclick = () => toggle(!wrap.classList.contains('open'));
    btn.onkeydown = e => { if (e.key === 'ArrowDown' || e.key === 'ArrowUp') { e.preventDefault(); toggle(true); } };
    list.onkeydown = e => {
      const step = { ArrowDown: at + 1, ArrowUp: at - 1, Home: 0, End: items.length - 1 }[e.key];
      if (step !== undefined) { e.preventDefault(); point(step); }
      else if (e.key === 'Enter' || (e.key === ' ' && !typed)) { e.preventDefault(); choose(at); toggle(false); btn.focus(); }
      else if (e.key === 'Escape') { toggle(false); btn.focus(); }
      else if (e.key === 'Tab') toggle(false);
      else if (e.key.length === 1) {
        typed += e.key.toLowerCase(); clearTimeout(clear); clear = setTimeout(() => { typed = ''; }, 700);
        const hit = opts.findIndex(o => o.text.replace(/^(the|an?) /, '').startsWith(typed) || o.text.startsWith(typed)); if (hit >= 0) point(hit);
      }
    };
    document.addEventListener('pointerdown', e => { if (!wrap.contains(e.target)) toggle(false); });
    toggle(false); show();
  });

  addEventListener('resize', compose); document.fonts.ready.then(compose);

  // Tipper truck on the closing line: drives in, brakes, unloads, and leaves again when an enquiry is sent
  const road = $('#road'), rig = $('.rig', road), bed = $('.bed', rig), load = $('.load', rig), pile = $('.pile', rig), sway = $('.sway', rig), wheels = $$('.wh', rig), puffs = $$('.puff', rig), stones = $$('.stone', rig);
  let running = [], away;
  const move = (el, frames, duration, delay = 0, easing = 'ease', extra = {}) => { const a = el.animate(frames, { duration, delay, easing, fill: 'both', ...extra }); running.push(a); return a; };
  const reset = () => { clearTimeout(away); running.forEach(a => a.cancel()); running = []; };
  const drive = (from, to, ms, easing) => {
    const turn = (to - from) / (rig.clientWidth / 92 * 6.5) * 180 / Math.PI;
    move(rig, [{ transform: 'translateX(' + from + 'px)' }, { transform: 'translateX(' + to + 'px)' }], ms, 0, easing);
    wheels.forEach(w => move(w, [{ transform: 'rotate(0deg)' }, { transform: 'rotate(' + turn + 'deg)' }], ms, 0, easing));
    move(sway, [{ transform: 'translateY(0)' }, { transform: 'translateY(-.9px)' }, { transform: 'translateY(0)' }], 260, 0, 'ease-in-out', { iterations: Math.floor(ms * .8 / 260), fill: 'none' });
    puffs.forEach((p, i) => move(p, [{ transform: 'translate(0, 0) scale(.3)', opacity: .5 }, { transform: 'translate(-26px, -9px) scale(1.5)', opacity: 0 }], 620, i * 200, 'ease-out', { iterations: Math.max(1, Math.floor(ms * .6 / 620)), fill: 'none' }));
  };
  const arrive = () => {
    reset(); rig.style.visibility = 'visible';
    drive(-(road.clientWidth + rig.clientWidth * .5), 0, 3000, 'cubic-bezier(.2, .55, .3, 1)');
    move(sway, [{ transform: 'rotate(0deg)' }, { transform: 'rotate(1.6deg)' }, { transform: 'rotate(-.7deg)' }, { transform: 'rotate(0deg)' }], 700, 2500, 'ease-out', { fill: 'none' });
    move(bed, [{ transform: 'rotate(0deg)' }, { transform: 'rotate(-38deg)', offset: .35 }, { transform: 'rotate(-38deg)', offset: .68 }, { transform: 'rotate(0deg)' }], 3400, 3300, 'ease-in-out');
    move(load, [{ transform: 'scaleX(1)', opacity: 1 }, { transform: 'scaleX(.15)', opacity: 1, offset: .92 }, { transform: 'scaleX(0)', opacity: 0 }], 1100, 4250, 'ease-in');
    stones.forEach((s, i) => move(s, [{ transform: 'translate(0, 0)', opacity: 0 }, { opacity: 1, offset: .1 }, { transform: 'translate(' + (-9 - i % 4 * 3) + 'px, 21px)', opacity: 1, offset: .92 }, { transform: 'translate(' + (-9 - i % 4 * 3) + 'px, 21px)', opacity: 0 }], 420, 4250 + i * 95, 'ease-in'));
    move(pile, [{ transform: 'scale(.2, 0)' }, { transform: 'scale(1, 1)' }], 1250, 4500, 'ease-out');
  };
  if (still) rig.style.visibility = 'visible';
  else {
    new IntersectionObserver(es => es.forEach(e => {
      if (e.intersectionRatio > .9) { if (!running.length) arrive(); }
      else if (!e.isIntersecting) { reset(); rig.style.visibility = 'hidden'; }
    }), { threshold: [0, .95] }).observe(road);
    send.addEventListener('click', () => {
      reset(); rig.style.visibility = 'visible';
      drive(0, rig.clientWidth * 2.2, 1500, 'cubic-bezier(.6, 0, .9, .6)');
      away = setTimeout(arrive, 2600);
    });
  }
})();
