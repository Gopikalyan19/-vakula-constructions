
  // Principles: the one nearest the middle of the screen is lit, and its photo slides up in the held frame
  const rules = $$('.rule'), frame = $('#frame'), run = $('#run');
  const shots = rules.map(r => { const i = $('img', r).cloneNode(); i.alt = ''; i.loading = 'eager'; frame.append(i); return i; });
  const stages = $$('.stage'), dots = $$('.level i');
  let queued = false;
  const render = () => {
    queued = false;
    const vh = innerHeight, mid = vh / 2;
    const gap = r => { const b = r.getBoundingClientRect(); return Math.abs((b.top + b.bottom) / 2 - mid); };
    const on = rules.reduce((a, r, i) => gap(r) < gap(rules[a]) ? i : a, 0);
    rules.forEach((r, i) => r.classList.toggle('on', i === on));
    shots.forEach((s, i) => s.classList.toggle('up', i <= on));
    bar.classList.toggle('at-top', scrollY < 8);
  };
  addEventListener('scroll', () => { if (!queued) { queued = true; requestAnimationFrame(render); } }, { passive: true });
  addEventListener('resize', render); render();

  // Process: the page holds still while scrolling draws the finished level, then moves on.
  // The line follows the scroll but never draws faster than SECONDS from end to end.
  const SECONDS = 5;
  const held = $('#held'), sheet = held.firstElementChild;
  let p = 0, last = 0, running = false, wide = 0, tall = 0;
  const level = () => {
    run.style.setProperty('--p', p);
    [stages, dots].forEach(l => l.forEach((s, i) => s.classList.toggle('on', p > i * .25 + .005)));
    stages.forEach((s, i) => s.classList.toggle('now', i === Math.min(3, Math.floor(p * 4 + .001))));
  };
  // Hold only when everything fits on the screen; on very short screens the line plays by itself instead
  const fit = () => {
    if (innerWidth === wide && Math.abs(innerHeight - tall) < 120) return;   // a phone's address bar sliding away
    wide = innerWidth; tall = innerHeight;
    held.classList.add('hold');
    const need = run.getBoundingClientRect().bottom - sheet.firstElementChild.getBoundingClientRect().top;
    held.classList.toggle('hold', need + bar.offsetHeight + 24 <= innerHeight);
  };
  const tick = now => {
    const dt = Math.min(.05, (now - last) / 1000), b = held.getBoundingClientRect(), hold = held.classList.contains('hold');
    last = now;
    const seen = b.top < innerHeight * .75 && b.bottom > 0;
    const goal = hold ? clamp(-b.top / (held.offsetHeight - sheet.offsetHeight) / .88) : seen ? 1 : p;   // the last part rests on the finished line
    const gap = goal - p, most = dt / SECONDS;
    p = Math.abs(gap) < .0005 || (hold && !seen) ? goal : p + Math.max(-most, Math.min(most, gap * dt * 7));
    level();
    running = p !== goal;
    if (running) requestAnimationFrame(tick);
  };
  const wake = () => { if (!running) { running = true; last = performance.now(); requestAnimationFrame(tick); } };
  if (still) { p = 1; level(); }
  else { fit(); level(); addEventListener('scroll', wake, { passive: true }); addEventListener('resize', () => { fit(); wake(); }); wake(); }

  // Scope charts: the blocks are laid one by one when the charts come into view
  const charts = $('#charts');
  $$('.units', charts).forEach((u, r) => [...u.children].forEach((b, i) => b.style.setProperty('--k', i + (r % 6) * 1.5)));
  if (!still) {
    charts.classList.add('wait');
    new IntersectionObserver((es, o) => es.forEach(e => { if (e.isIntersecting) { charts.classList.remove('wait'); o.disconnect(); } }), { rootMargin: '0px 0px -30% 0px' }).observe(charts);
  }

  // On desktop the bars stand as towers, and the panel below shows the list for the one being pointed at.
  // On smaller screens each row opens its own list.
  const bars = $$('.bar'), pick = $('#pick'), desk = matchMedia('(min-width: 1152px)');
  let chosen = -1, wait = 0;
  const fill = n => {
    const d = bars[n], items = $$('li', d), h = document.createElement('h4'), of = document.createElement('p'), left = document.createElement('div');
    h.textContent = $('summary span', d).textContent;
    of.className = 'of'; of.textContent = items.length + (n < 6 ? ' kinds of project' : ' site activities');
    left.append(h, of, $('a', d).cloneNode(true));
    pick.replaceChildren(left, $('ul', d).cloneNode(true));
  };
  const choose = n => {
    if (n === chosen) return;
    chosen = n; fill(n);
    bars.forEach((d, i) => { d.classList.toggle('on', i === n); if (desk.matches) $('summary', d).setAttribute('aria-pressed', i === n); });
    pick.classList.remove('swap'); void pick.offsetWidth; pick.classList.add('swap');
  };
  bars.forEach((d, n) => {
    const s = $('summary', d);
    s.addEventListener('click', e => { if (desk.matches) { e.preventDefault(); choose(n); } });
    s.addEventListener('focus', () => { if (desk.matches) choose(n); });
    d.addEventListener('pointerenter', () => { clearTimeout(wait); if (desk.matches) wait = setTimeout(choose, 90, n); });   // a short pause, so crossing a tower does not change the panel
    d.addEventListener('pointerleave', () => clearTimeout(wait));
    $$('.units i', d).forEach((b, i) => ['pointerenter', 'pointerleave'].forEach(t => b.addEventListener(t, () => {
      const l = $('ul', pick); if (chosen !== n || !l) return;
      l.classList.toggle('one', t === 'pointerenter'); [...l.children].forEach((x, k) => x.classList.toggle('at', k === i));
    })));
  });
  // The panel keeps the height of its longest list, so nothing below it moves
  const settle = () => {
    bars.forEach(d => { const s = $('summary', d); if (desk.matches) { d.open = false; s.setAttribute('role', 'button'); } else { s.removeAttribute('role'); s.removeAttribute('aria-pressed'); } });
    pick.style.minHeight = '';
    if (desk.matches) { let most = 0; bars.forEach((d, i) => { fill(i); most = Math.max(most, pick.offsetHeight); }); pick.style.minHeight = most + 'px'; }
    const n = Math.max(0, chosen); chosen = -1; choose(n);
  };
  let across = 0;
  const resettle = () => { if (innerWidth !== across) { across = innerWidth; settle(); } };
  addEventListener('resize', resettle); resettle();
  document.fonts.ready.then(settle);
})();
