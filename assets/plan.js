document.querySelectorAll('[data-plan]').forEach(root => {
  const out = root.querySelector('.readout');
  root.querySelectorAll('[data-show]').forEach(b => b.addEventListener('click', () => {
    const on = b.getAttribute('aria-pressed') !== 'true';
    b.setAttribute('aria-pressed', on);
    root.querySelectorAll(`.mk.${b.dataset.show}`).forEach(m => m.classList.toggle('off', !on));
  }));
  const pick = g => {
    root.querySelector('.on')?.classList.remove('on'); g.classList.add('on');
    const name = document.createElement('strong'); name.textContent = g.dataset.n;
    out.replaceChildren(name, g.dataset.has ? '. Has: ' + g.dataset.has.toLowerCase().replace('co2', 'CO2') + '.' : '.');
    if (g.dataset.href) { const a = document.createElement('a'); a.href = g.dataset.href; a.textContent = 'Open page'; out.append(a); }
  };
  root.querySelectorAll('.room,.mk').forEach(g => {
    g.addEventListener('click', () => pick(g));
    g.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); pick(g); } });
  });
});
