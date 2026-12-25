
  const edge = () => bar.classList.toggle('at-top', scrollY < 8);
  addEventListener('scroll', edge, { passive: true }); edge();

  // Links start at the site root, because a host shows this page at any wrong address. Opened from a folder, they become relative.
  if (location.protocol === 'file:') $$('a[href^="/"]').forEach(a => a.setAttribute('href', a.getAttribute('href').slice(1)));
})();
