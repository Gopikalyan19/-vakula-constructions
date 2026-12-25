
  // List: the photo follows the article being pointed at (phones show the small one in each row)
  const entries = $$('.entry'), pieces = $$('article'), peek = $('#peek');
  const photos = entries.map(e => peek.appendChild($('img', e).cloneNode()));
  let top = 1;
  const show = n => {
    if (entries[n].classList.contains('on')) return;
    entries.forEach((e, i) => e.classList.toggle('on', i === n));
    const im = photos[n]; im.classList.remove('up'); im.style.zIndex = top++; void im.offsetWidth; im.classList.add('up');
  };
  entries.forEach((e, i) => ['pointerenter', 'focus'].forEach(t => e.addEventListener(t, () => show(i))));
  show(0);

  // Articles: mark the part being read, and draw the line above the contents as the article goes by
  const tocs = pieces.map(a => $$('.toc a', a)), bits = pieces.map(a => $$('.bit', a));
  let queued = false;
  const render = () => {
    queued = false;
    const line = bar.offsetHeight * 2.4;
    bar.classList.toggle('at-top', scrollY < 8);
    pieces.forEach((a, k) => {
      const b = a.getBoundingClientRect(); if (b.bottom < 0 || b.top > innerHeight) return;
      const now = bits[k].filter(s => s.getBoundingClientRect().top < line).length - 1;
      tocs[k].forEach((l, i) => i === now ? l.setAttribute('aria-current', 'true') : l.removeAttribute('aria-current'));
      const c = $('.copy', a).getBoundingClientRect();
      a.style.setProperty('--r', clamp((line - c.top) / (c.height - innerHeight * .5)));
    });
  };
  addEventListener('scroll', () => { if (!queued) { queued = true; requestAnimationFrame(render); } }, { passive: true });
  addEventListener('resize', render); render();
})();
