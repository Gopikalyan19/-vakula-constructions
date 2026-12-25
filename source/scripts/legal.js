
  const edge = () => bar.classList.toggle('at-top', scrollY < 8);
  addEventListener('scroll', edge, { passive: true }); edge();

  // Contents list: mark the section being read
  const toc = $$('.toc a'), parts = toc.map(a => $(a.getAttribute('href')));
  const mark = () => {
    const now = Math.max(0, parts.filter(p => p.getBoundingClientRect().top < 130).length - 1);
    toc.forEach((a, i) => i === now ? a.setAttribute('aria-current', 'true') : a.removeAttribute('aria-current'));
  };
  addEventListener('scroll', mark, { passive: true }); addEventListener('resize', mark); mark();
})();
