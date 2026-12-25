
  const edge = () => bar.classList.toggle('at-top', scrollY < 8);
  addEventListener('scroll', edge, { passive: true }); edge();

  // Enquiry: every answer is written straight onto the sheet
  const form = $('#form'), say = $('#say'), hint = $('#hint'), note = hint.textContent;
  const text = n => form.elements[n].value.trim();
  const needs = $$('[name=need]');
  const list = a => a.length < 2 ? a.join('') : a.slice(0, -1).join(', ') + ' and ' + a[a.length - 1];
  const small = (s, i) => i ? s[0].toLowerCase() + s.slice(1) : s;
  const read = () => {
    const kind = $('[name=kind]:checked'), start = $('[name=start]:checked');
    return { need: list(needs.filter(n => n.checked).map(n => n.value).map(small)), kind: kind ? kind.value : '', of: kind ? kind.dataset.say : '', start: start ? start.value : '',
      where: text('where'), name: text('name'), company: text('company'), phone: text('phone'), notes: text('notes') };
  };
  const draw = () => {
    const v = read(), gap = (w, word) => { if (w) return document.createTextNode(w); const s = document.createElement('span'); s.className = 'blank'; s.setAttribute('role', 'img'); s.setAttribute('aria-label', word); return s; };
    say.replaceChildren(gap(v.need, 'work needed'), ' for ', gap(v.of, 'project'), ' in ', gap(v.where, 'location'), '.');
    $$('[data-out]').forEach(d => { if (d.dataset.out !== 'date') d.textContent = v[d.dataset.out] || ''; });
    $$('#sketch g').forEach(g => g.classList.toggle('on', g.dataset.k === v.kind));
  };
  $('[data-out=date]').textContent = new Date().toLocaleDateString('en-IN', { day: 'numeric', month: 'long', year: 'numeric' });
  const message = () => {
    const v = read(), line = (k, x) => x ? k + ': ' + x + '\r\n' : '';
    return 'Hello Vakula Constructions,\r\n\r\n' + line('Work needed', v.need) + line('Project', v.kind) + line('Location', v.where) + line('Start', v.start) + line('Notes', v.notes) + '\r\n' + line('Name', v.name) + line('Company', v.company) + line('Phone', v.phone);
  };

  // The complete works and single packages rule each other out
  needs.forEach((n, i) => n.addEventListener('change', () => { if (n.checked) needs.forEach((o, k) => { if ((i === 0) !== (k === 0)) o.checked = false; }); }));

  const MUST = { where: 'Add the site location so we know where the work is.', name: 'Add your name so we know who to reply to.' };
  const flag = (n, on) => {
    const f = form.elements[n], e = $('#e-' + n);
    e.hidden = !on; e.textContent = on ? MUST[n] : '';
    on ? (f.setAttribute('aria-invalid', 'true'), f.setAttribute('aria-describedby', e.id)) : (f.removeAttribute('aria-invalid'), f.removeAttribute('aria-describedby'));
  };
  const ready = () => {
    const miss = Object.keys(MUST).filter(n => !text(n));
    Object.keys(MUST).forEach(n => flag(n, miss.includes(n)));
    if (miss.length) { const f = form.elements[miss[0]]; f.focus({ preventScroll: true }); f.scrollIntoView({ block: 'center', behavior: still ? 'auto' : 'smooth' }); }
    return !miss.length;
  };
  form.addEventListener('input', e => { if (MUST[e.target.name] && text(e.target.name)) flag(e.target.name, false); hint.textContent = note; draw(); });
  form.addEventListener('change', draw);
  form.addEventListener('submit', e => {
    e.preventDefault(); if (!ready()) return;
    const v = read();
    form.dataset.mail = 'mailto:hello@vakulaconstructions.com?subject=' + encodeURIComponent('Project enquiry: ' + (v.kind ? v.kind + ', ' : '') + v.where) + '&body=' + encodeURIComponent(message());
    location.href = form.dataset.mail;
    hint.textContent = 'Your email app should open with the enquiry filled in. If it doesn’t, use “Copy text” and paste it into any email.';
  });
  $('#copy').onclick = async () => {
    const t = 'To: hello@vakulaconstructions.com\r\n\r\n' + message(); let ok = true;
    try { await navigator.clipboard.writeText(t); } catch {
      const a = document.createElement('textarea'); a.value = t; a.style.cssText = 'position:fixed;opacity:0'; document.body.append(a); a.select(); ok = document.execCommand('copy'); a.remove(); $('#copy').focus();
    }
    hint.textContent = ok ? 'Copied. Paste it into any email or message.' : 'Copying was blocked by the browser. Please use the email button.';
  };
  const wa = $('#wa');
  if (wa) wa.onclick = () => { if (ready()) open('https://wa.me/' + wa.dataset.to + '?text=' + encodeURIComponent(message()), '_blank', 'noopener'); };
  addEventListener('pageshow', draw); draw();
})();
