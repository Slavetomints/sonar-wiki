const $ = (s, r = document) => r.querySelector(s), $$ = (s, r = document) => [...r.querySelectorAll(s)];
const indexUrl = document.currentScript.dataset.index;

// search
const q = $('#q'), hits = $('#hits');
let index, loading, failed = false;
function search() {
  loading ??= fetch(indexUrl)
    .then(r => { if (!r.ok) throw new Error(r.status); return r.json(); })
    .then(data => { index = data; failed = false; }, () => { loading = null; failed = true; });
  (loading ?? Promise.resolve()).then(showHits);
}
q.addEventListener('focus', search);
q.addEventListener('input', search);
function showHits() {
  const v = q.value.trim().toLowerCase();
  hits.hidden = !v || (!index && !failed);
  if (hits.hidden) return;
  const found = (index ?? []).filter(x => x.t.toLowerCase().includes(v)).slice(0, 8);
  hits.replaceChildren(...(found.length ? found : [null]).map(x => {
    const li = document.createElement('li');
    if (!x) { const p = document.createElement('p'); p.textContent = index ? 'No match.' : 'Search did not load.'; li.append(p); return li; }
    const a = document.createElement('a'), k = document.createElement('small');
    a.href = x.u; k.textContent = x.k; a.append(x.t, k); li.append(a); return li;
  }));
}
document.addEventListener('click', e => { if (!e.target.closest('.search') || e.target.closest('#hits a')) hits.hidden = true; });
document.addEventListener('keydown', e => {
  if (e.key === 'Escape') {
    if (hits.contains(document.activeElement)) q.focus();
    hits.hidden = true;
  }
  if (e.key === 'Enter' && document.activeElement === q && !hits.hidden) $('a', hits)?.click();
});
$('.search').addEventListener('focusout', e => {
  if (e.relatedTarget && !e.currentTarget.contains(e.relatedTarget)) hits.hidden = true;
});

// sortable tables, blanks always last
for (const table of $$('table.sortable')) $$('th', table).forEach((th, i) => {
  const b = document.createElement('button');
  b.append(...th.childNodes); th.append(b);
  b.addEventListener('click', () => {
    const num = th.classList.contains('n');
    const dir = th.ariaSort ? (th.ariaSort === 'ascending' ? -1 : 1) : (num ? -1 : 1);
    $$('th', table).forEach(x => x.removeAttribute('aria-sort'));
    th.setAttribute('aria-sort', dir > 0 ? 'ascending' : 'descending');
    const val = r => { const c = r.cells[i]; return (c.dataset.v ?? c.textContent).trim(); };
    const body = table.tBodies[0];
    body.append(...[...body.rows].sort((x, y) => {
      const a = val(x), z = val(y);
      if (!a || !z) return !a - !z;
      return dir * (num ? a - z : a.localeCompare(z));
    }));
  });
});

// depth chart
const dive = $('#dive');
if (dive) {
  const you = $('#you'), crush = $('#crush'), status = $('#status');
  const draw = () => {
    const d = +dive.value, limit = +$('[name=weld]:checked').value, m = n => n.toLocaleString('en-US') + ' m';
    you.style.setProperty('--d', d); crush.style.setProperty('--d', limit);
    $('#crushtext').textContent = 'Hull fails at ' + m(limit);
    const dead = d >= limit;
    you.classList.toggle('dead', dead);
    dive.setAttribute('aria-valuetext', m(d));
    status.textContent = dead
      ? (limit === 1400 ? `${m(d)}. Hull failed. 1,400 m is the limit with all upgrades.` : `${m(d)}. Hull failed. This depth needs High-Pressure Welds ${limit === 400 ? 'I' : 'II'}.`)
      : d >= limit - 150 ? `${m(d)}. Close to the hull limit.` : d === 0 ? 'Surface.' : `Depth ${m(d)}.`;
    if (dead && limit === 400 && d >= 800) status.textContent = `${m(d)}. Hull failed. This depth needs both levels of High-Pressure Welds.`;
  };
  dive.addEventListener('input', draw);
  $$('[name=weld]').forEach(r => r.addEventListener('change', draw));
  draw();
}

// upgrade checklist
const shop = $('#shop');
if (shop) {
  const key = 'sonar-wiki-upgrades', boxes = $$('input', shop);
  let own = [];
  try { own = JSON.parse(localStorage.getItem(key)); } catch {}
  if (!Array.isArray(own)) own = [];
  boxes.forEach(b => b.checked = own.includes(b.value));
  const tally = () => {
    const on = boxes.filter(b => b.checked), sub = $('#usub').value;
    boxes.forEach(b => { const li = b.closest('li'); li.hidden = !li.dataset.subs.includes(sub); });
    const seen = boxes.filter(b => !b.closest('li').hidden);
    $('#own').textContent = seen.filter(b => b.checked).length;
    $('#total').textContent = seen.length;
    $('#left').textContent = seen.filter(b => !b.checked).reduce((s, b) => s + +b.closest('li').dataset.price, 0).toLocaleString('en-US');
    try { localStorage.setItem(key, JSON.stringify(on.map(b => b.value))); } catch {}
  };
  shop.addEventListener('change', tally);
  $('#usub').addEventListener('change', tally);
  const sort = () => {
    const k = $('#usort').value;
    shop.append(...$$('li', shop).sort((a, b) => k === 'name' ? a.dataset.name.localeCompare(b.dataset.name) : a.dataset[k] - b.dataset[k] || a.dataset.i - b.dataset.i));
  };
  $('#usort').addEventListener('change', sort);
  addEventListener('pageshow', () => { sort(); tally(); }); // Back restores the dropdowns after this script runs
  tally();
}

// mission filters
const mt = $('#mtable');
if (mt) {
  const filter = () => {
    const type = $('#mtype').value, difficulty = $('#mdiff').value, rows = $$('tbody tr', mt);
    rows.forEach(r => { r.hidden = Boolean((type && r.dataset.type !== type) || (difficulty && r.dataset.diff !== difficulty)); });
    $('#mcount').textContent = rows.filter(r => !r.hidden).length;
  };
  $('#mtype').addEventListener('change', filter);
  $('#mdiff').addEventListener('change', filter);
  addEventListener('pageshow', filter);
}

// one menu open at a time
const menus = $$('.menu');
menus.forEach(m => m.addEventListener('toggle', () => { if (m.open) menus.forEach(o => { if (o !== m) o.open = false; }); }));
document.addEventListener('click', e => { if (!e.target.closest('.menu')) menus.forEach(m => m.open = false); });
document.addEventListener('keydown', e => {
  if (e.key !== 'Escape') return;
  for (const m of menus) {
    if (m.open && m.contains(document.activeElement)) $('summary', m).focus();
    m.open = false;
  }
});
menus.forEach(m => m.addEventListener('focusout', e => {
  if (e.relatedTarget && !m.contains(e.relatedTarget)) m.open = false;
}));

// full-size pictures
const pictures = $$('[data-zoom]');
if (pictures.length) {
  const box = document.createElement('dialog');
  const img = document.createElement('img');
  const caption = document.createElement('p');
  let at = 0;

  const show = i => {
    at = (i + pictures.length) % pictures.length;
    const link = pictures[at];
    img.src = link.href;
    img.alt = $('img', link).alt;
    caption.textContent = link.parentElement.querySelector('figcaption').textContent;
    box.classList.toggle('light', link.classList.contains('light'));
  };
  const button = (label, action) => {
    const b = document.createElement('button');
    b.type = 'button';
    b.className = 'act';
    b.textContent = label;
    b.addEventListener('click', action);
    return b;
  };

  box.className = 'zoombox';
  box.setAttribute('aria-label', 'Full-size picture');
  const buttons = document.createElement('div');
  buttons.append(button('Previous', () => show(at - 1)), button('Close', () => box.close()), button('Next', () => show(at + 1)));
  box.append(img, caption, buttons);
  document.body.append(box);

  pictures.forEach((link, i) => link.addEventListener('click', e => {
    if (e.ctrlKey || e.metaKey) return;
    e.preventDefault();
    show(i);
    box.showModal();
  }));
  box.addEventListener('click', e => { if (e.target === box) box.close(); });
  box.addEventListener('keydown', e => {
    if (e.key === 'ArrowRight') show(at + 1);
    if (e.key === 'ArrowLeft') show(at - 1);
  });
}
