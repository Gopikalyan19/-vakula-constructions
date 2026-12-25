
  const edge = () => bar.classList.toggle('at-top', scrollY < 8);
  addEventListener('scroll', edge, { passive: true }); edge();

  // Runs a page change as a smooth transition where the browser supports it
  const root = document.documentElement;
  const morph = change => still || !document.startViewTransition ? (change(), Promise.resolve()) : document.startViewTransition(change).finished.catch(() => {});

  // Gallery: lay the visible tiles out in rows of two and three with no gaps
  const tiles = $$('.tile'), tabs = $$('.tab'), grid = $('#grid'), strip = $('#tabs');
  const TWO = [[7, 5], [5, 7]];
  let filter = 'all', shown = tiles;
  const place = () => {
    shown = tiles.filter(t => filter === 'all' || tabs[+t.dataset.sec].dataset.f === filter);
    tiles.forEach(t => { t.hidden = !shown.includes(t); t.classList.remove('odd'); });
    let i = 0, left = shown.length, three = false, flip = 0;
    if (left % 2) shown[left - 1].classList.add('odd');
    while (left) {
      const n = left === 3 ? 3 : left < 5 ? Math.min(2, left) : three ? 3 : 2;
      const spans = n === 3 ? [4, 4, 4] : n === 2 ? TWO[flip++ % 2] : [12], h = { 1: 38, 2: 32.5, 3: 26 }[n];
      spans.forEach(s => { shown[i].style.setProperty('--s', s); shown[i++].style.setProperty('--h', h + 'rem'); });
      left -= n; three = !three;
    }
    tabs.forEach(b => b.setAttribute('aria-pressed', b.dataset.f === filter));
  };
  const toTop = () => scrollTo({ top: grid.offsetTop - strip.offsetHeight - bar.offsetHeight, behavior: 'instant' });
  const setFilter = f => {
    if (f === filter) return;
    root.classList.add('sorting'); tiles.forEach((t, i) => { t.style.viewTransitionName = 'tile-' + i; });
    const tab = tabs.find(b => b.dataset.f === f), row = tab.closest('ul');
    row.scrollTo({ left: tab.offsetLeft - (row.clientWidth - tab.offsetWidth) / 2, behavior: still ? 'auto' : 'smooth' });
    const run = ++setFilter.run;
    morph(() => { filter = f; place(); if (scrollY > grid.offsetTop - strip.offsetHeight - bar.offsetHeight) toTop(); }).then(() => {
      if (run === setFilter.run) { root.classList.remove('sorting'); tiles.forEach(t => { t.style.viewTransitionName = ''; }); }
    });
    $('#found').textContent = shown.length + ' project types shown';
  };
  setFilter.run = 0;
  tabs.forEach(b => b.onclick = () => { setFilter(b.dataset.f); history.replaceState(null, '', '#' + b.dataset.f); });

  // Detail view: which packages a sector needs (2 core, 1 as needed, 0 not typical), same as the Expertise chart
  const NEEDS = ['', '211222', '122111', '212020', '212221', '222112', '222112'], WORDS = ['Not typical', 'As needed', 'Core'];
  const SECTORS = ['', 'Highways & Expressways', 'Bridges, Flyovers & Viaducts', 'Irrigation & Water Resources', 'Urban & Municipal Infrastructure', 'Commercial & Industrial Buildings', 'Residential Projects'];
  const sheet = $('#sheet'), photo = $('#s-img');
  let current = null;
  const fill = t => {
    current = t;
    const img = $('img', t), name = $('.open', t).textContent, n = +t.dataset.sec;
    photo.src = img.src; if (img.dataset.photo) photo.dataset.photo = img.dataset.photo; else delete photo.dataset.photo; photo.alt = img.alt;
    [$('#s-prev'), $('#s-next')].forEach(b => { b.hidden = shown.length < 2; });
    $('#s-count').textContent = shown.indexOf(t) + 1 + ' of ' + shown.length;
    $('#s-sec').textContent = SECTORS[n]; $('#s-name').textContent = name; $('#s-text').textContent = t.dataset.text;
    $$('#s-pk li').forEach((li, i) => { const v = +NEEDS[n][i]; li.className = ['none', 'some', 'core'][v]; $('b', li).textContent = WORDS[v]; });
    const body = 'Hello Vakula Constructions,\r\n\r\nWe are planning a project of this kind: ' + name + '.\r\n\r\nLocation: \r\nScope of work: \r\nTimeline: \r\nPhone: \r\n';
    $('#s-ask').href = 'mailto:hello@vakulaconstructions.com?subject=' + encodeURIComponent('Enquiry: ' + name) + '&body=' + encodeURIComponent(body);
  };
  const grow = (img, from, to, change) => { // one shared name moves from the tile's photo to the large one, or back
    from.style.viewTransitionName = 'photo';
    return morph(() => { from.style.viewTransitionName = ''; to.style.viewTransitionName = 'photo'; change(); }).then(() => { to.style.viewTransitionName = ''; });
  };
  const show = t => {
    if (!shown.includes(t)) { filter = 'all'; place(); }
    const img = $('img', t);
    grow(img, img, photo, () => { if (location.hash.slice(1) !== t.dataset.slug) return; fill(t); sheet.showModal(); sheet.scrollTop = 0; root.style.overflow = 'hidden'; });
  };
  const hide = () => {
    if (!sheet.open) return;
    const t = current, img = $('img', t);
    grow(img, photo, img, () => { sheet.close(); root.style.overflow = ''; t.scrollIntoView({ block: 'nearest', behavior: 'instant' }); $('.open', t).focus({ preventScroll: true }); });
  };
  const step = d => {
    const t = shown[(shown.indexOf(current) + d + shown.length) % shown.length];
    morph(() => { fill(t); sheet.scrollTop = 0; }); history.replaceState(history.state, '', '#' + t.dataset.slug);
  };
  // The browser's Back button closes the detail view; a copied link opens it again
  const close = () => { if (history.state && history.state.sheet) history.back(); else { history.replaceState(null, '', '#' + filter); hide(); } };
  const read = () => {
    const h = location.hash.slice(1), t = tiles.find(x => x.dataset.slug === h);
    if (t) { if (!sheet.open) show(t); else if (t !== current) fill(t); return; }
    hide();
    if (tabs.some(b => b.dataset.f === h)) setFilter(h);
  };
  tiles.forEach(t => { $('.open', t).onclick = () => { history.pushState({ sheet: true }, '', '#' + t.dataset.slug); show(t); }; });
  $('#s-close').onclick = close; $('#s-prev').onclick = () => step(-1); $('#s-next').onclick = () => step(1);
  sheet.addEventListener('cancel', e => { e.preventDefault(); close(); });
  sheet.addEventListener('close', () => { root.style.overflow = ''; if (history.state && history.state.sheet) history.back(); });
  sheet.addEventListener('keydown', e => { if (shown.length > 1 && e.key === 'ArrowRight') step(1); if (shown.length > 1 && e.key === 'ArrowLeft') step(-1); });
  addEventListener('popstate', read);

  // Closing plot: pegged out when it comes into view, with sight lines that follow the mouse
  const plot = $('#plot');
  new IntersectionObserver((es, o) => es.forEach(e => { if (e.isIntersecting) { plot.classList.add('set'); o.disconnect(); } }), { threshold: .3 }).observe(plot);
  plot.addEventListener('pointermove', e => {
    if (e.pointerType !== 'mouse') return;
    const b = plot.getBoundingClientRect(); plot.style.setProperty('--x', e.clientX - b.left + 'px'); plot.style.setProperty('--y', e.clientY - b.top + 'px');
  });
  plot.addEventListener('submit', e => {
    e.preventDefault();
    const where = $('#c-where').value.trim(), what = $('#c-what').value.trim();
    const body = 'Hello Vakula Constructions,\r\n\r\nLocation: ' + where + '\r\nScope of work: ' + what + '\r\nTimeline: \r\nPhone: \r\n';
    plot.dataset.mail = 'mailto:hello@vakulaconstructions.com?subject=' + encodeURIComponent('Project enquiry' + (where ? ': ' + where : '')) + '&body=' + encodeURIComponent(body);
    location.href = plot.dataset.mail;
  });

  const first = tabs.find(b => b.dataset.f === location.hash.slice(1));
  if (first) filter = first.dataset.f;
  place();
  if (first && filter !== 'all') { const go = () => { toTop(); const row = first.closest('ul'); row.scrollLeft = first.offsetLeft - 20; }; go(); addEventListener('load', go); } else read();
})();
