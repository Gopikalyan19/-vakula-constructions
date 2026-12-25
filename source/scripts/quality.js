
  const top = () => bar.classList.toggle('at-top', scrollY < 8);
  addEventListener('scroll', top, { passive: true }); top();

  // Checks: each row ticks itself off as it comes into view, then its barrier lifts
  const gates = $$('.gate');
  if (still) gates.forEach(g => g.classList.add('on'));
  else {
    const io = new IntersectionObserver(es => es.forEach(e => { if (e.isIntersecting) { e.target.classList.add('on'); io.unobserve(e.target); } }), { rootMargin: '0px 0px -22% 0px', threshold: .5 });
    gates.forEach(g => io.observe(g));
  }

  // Concrete strength: typical share of the 28-day strength on days 0, 1, 3, 7, 14, 21, 28, joined by a smooth curve that never dips
  const X = [0, 1, 3, 7, 14, 21, 28], Y = [0, 16, 40, 65, 90, 96, 100];
  const slope = X.slice(1).map((x, i) => (Y[i + 1] - Y[i]) / (x - X[i]));
  const bend = X.map((x, i) => !i ? slope[0] : i === X.length - 1 ? slope[i - 1] : 2 * slope[i - 1] * slope[i] / (slope[i - 1] + slope[i]));
  const strength = d => {
    let i = 0; while (i < X.length - 2 && d > X[i + 1]) i++;
    const w = X[i + 1] - X[i], t = (d - X[i]) / w, u = 1 - t;
    return u * u * (1 + 2 * t) * Y[i] + t * u * u * w * bend[i] + t * t * (3 - 2 * t) * Y[i + 1] - t * t * u * w * bend[i + 1];
  };
  const line = to => { let s = 'M0 460'; for (let d = .25; d < to; d += .25) s += 'L' + (d / 28 * 900).toFixed(1) + ' ' + (460 - strength(d) * 4.59).toFixed(1); return s + 'L' + (to / 28 * 900).toFixed(1) + ' ' + (460 - strength(to) * 4.59).toFixed(1); };
  const days = $('#days'), plot = $('.plot'), notes = $$('#notes > div'), dot = $('#dot'), chart = $('.plot svg');
  $('#curve-all').setAttribute('d', line(28));
  const show = () => {
    const d = +days.value, s = strength(d), at = d / 28 * 100, whole = Math.floor(d + .001);
    $('#curve').setAttribute('d', line(d)); $('#area').setAttribute('d', line(d) + 'V460Z');
    plot.style.setProperty('--at', at + '%');
    dot.style.left = at + '%'; dot.style.top = chart.clientHeight * (1 - s * .9978 / 100) + 'px';
    $('#pct').textContent = Math.round(s); $('#day').textContent = whole;
    const on = notes.reduce((a, n, i) => whole >= +n.dataset.from ? i : a, 0);
    notes.forEach((n, i) => n.classList.toggle('now', i === on));
    days.setAttribute('aria-valuetext', 'Day ' + whole + ', about ' + Math.round(s) + '% of 28-day strength. ' + $('h3', notes[on]).textContent);
  };
  let playing = false;
  days.addEventListener('input', () => { playing = false; show(); });
  days.addEventListener('keydown', e => {   // the arrow keys move a whole day
    const by = { ArrowRight: 1, ArrowUp: 1, ArrowLeft: -1, ArrowDown: -1 }[e.key]; if (!by) return;
    e.preventDefault(); playing = false; days.value = Math.round(+days.value) + by; show();
  });
  addEventListener('resize', show);
  if (!still) {   // the curve draws itself once, up to the first test on day 7
    days.value = 0;
    new IntersectionObserver((es, o) => es.forEach(e => {
      if (!e.isIntersecting) return; o.disconnect(); if (+days.value) return;
      playing = true; const t0 = performance.now();
      const step = t => { if (!playing) return; const p = clamp((t - t0) / 2600); days.value = 7 * p * p * (3 - 2 * p); show(); if (p < 1) requestAnimationFrame(step); else playing = false; };
      requestAnimationFrame(step);
    }), { threshold: .5 }).observe(plot);
  }
  show();
})();
