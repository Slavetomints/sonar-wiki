// Interactive sea maps. Each .seamap loads its markers from the JSON file in data-src.
const LAYERS = {
  start: ['Start', '#ffc629'],
  goal: ['Objectives', '#7fd321'],
  port: ['Ports', '#d9a13b'],
  chest: ['Chests and minerals', '#f7e06a'],
  enemy: ['Warships', '#d8453a'],
  base: ['Underwater bases', '#8a1f4d'],
  kraken: ['Krakens', '#8d4bd0'],
  mine: ['Mines', '#20222e'],
  mark: ['Landmarks', '#f08a3c'],
  wreck: ['Shipwrecks', '#a9b7c4'],
  bone: ['Giant bones', '#efe6d2'],
  platform: ['Offshore platforms', '#7d8896'],
  civil: ['Civilians and whales', '#5cc3e8'],
  buoyr: ['Red buoys', '#e0362c'],
  buoyb: ['Blue buoys', '#2f6fe0'],
};
const LABELLED = ['port', 'start', 'goal'];
const SCENERY = ['mark', 'wreck', 'bone'];
const NOISE_RADIUS = 168.75; // added to every detection radius at 100% noise
const MAX_ZOOM = 12;
const COLUMNS = 'ABCDE';
const BASE = document.querySelector('script[data-base]').dataset.base;

const el = (tag, props = {}) => Object.assign(document.createElement(tag), props);
const svg = (tag, attrs) => {
  const node = document.createElementNS('http://www.w3.org/2000/svg', tag);
  for (const name in attrs) node.setAttribute(name, attrs[name]);
  return node;
};
const number = n => n.toLocaleString('en-US');

async function seamap(root) {
  const view = root.querySelector('.view');
  const plane = root.querySelector('.plane');
  const lines = root.querySelector('svg');
  const readout = root.querySelector('.readout');

  let data;
  try {
    const response = await fetch(root.dataset.src);
    if (!response.ok) throw new Error(response.status);
    data = await response.json();
  } catch {
    readout.textContent = 'The map markers did not load. Reload the page to try again.';
    return;
  }

  if (root.dataset.only) data.m = data.m.filter(m => m.l !== 'chest' || m.n === root.dataset.only);

  // World coordinates to a 0..1 position on the map image. Marker z runs north, screen y runs south.
  const width = data.half * 2;
  const mapX = worldX => (worldX - data.cx + data.half) / width;
  const mapY = worldZ => (data.half - (worldZ - data.cz)) / width;
  const linePoints = points => points.map(([wx, wz]) => `${mapX(wx) * 1000},${mapY(wz) * 1000}`).join(' ');

  // --- pan and zoom
  let zoom = 1;
  let panX = 0;
  let panY = 0;
  let size = 0; // side of the unzoomed map in px

  // Centre the map when it is smaller than the view, otherwise keep its edges outside the view.
  const clampPan = (pan, side) => {
    const scaled = size * zoom;
    return scaled <= side ? (side - scaled) / 2 : Math.min(0, Math.max(side - scaled, pan));
  };
  const draw = () => {
    panX = clampPan(panX, view.clientWidth);
    panY = clampPan(panY, view.clientHeight);
    plane.style.transform = `translate(${panX}px,${panY}px) scale(${zoom})`;
    plane.style.setProperty('--z', zoom);
    view.classList.toggle('zoomed', zoom > 1.01);
  };
  const zoomBy = (factor, px = view.clientWidth / 2, py = view.clientHeight / 2) => {
    const next = Math.min(MAX_ZOOM, Math.max(1, zoom * factor));
    panX = px - (px - panX) * next / zoom;
    panY = py - (py - panY) * next / zoom;
    zoom = next;
    draw();
  };
  const centreOn = (u, v, nextZoom) => {
    zoom = nextZoom;
    panX = view.clientWidth / 2 - u * size * zoom;
    panY = view.clientHeight / 2 - v * size * zoom;
    draw();
  };
  const scrollToMap = () => {
    const calm = matchMedia('(prefers-reduced-motion: reduce)').matches;
    root.scrollIntoView({ block: 'start', behavior: calm ? 'auto' : 'smooth' });
  };
  new ResizeObserver(() => {
    const before = size;
    size = Math.min(view.clientWidth, view.clientHeight);
    plane.style.setProperty('--s', size + 'px');
    if (before) { panX *= size / before; panY *= size / before; }
    draw();
  }).observe(view);

  // --- sector grid
  for (let col = 0; col < (data.grid || 0); col++) {
    if (col) {
      const at = col * 1000 / data.grid;
      lines.append(svg('line', { class: 'grid', x1: at, x2: at, y1: 0, y2: 1000 }));
      lines.append(svg('line', { class: 'grid', y1: at, y2: at, x1: 0, x2: 1000 }));
    }
    for (let row = 0; row < data.grid; row++) {
      const label = el('span', { className: 'sec', textContent: COLUMNS[col] + (row + 1) });
      label.style.left = `${col * 100 / data.grid}%`;
      label.style.top = `${row * 100 / data.grid}%`;
      plane.append(label);
    }
  }

  // --- selecting a marker
  let patrol;
  let sweep; // the water covered by the selected ship's detection circle along its patrol
  const clearPatrol = () => { patrol?.remove(); sweep?.remove(); patrol = sweep = null; };
  const select = (marker, pin) => {
    plane.querySelector('.pin.on')?.classList.remove('on');
    pin.classList.add('on');
    clearPatrol();
    if (marker.r) {
      patrol = svg(marker.c ? 'polygon' : 'polyline', { class: 'route', points: linePoints(marker.r) });
      if (marker.ring) {
        sweep = svg(marker.c ? 'polygon' : 'polyline', { class: 'sweep', points: linePoints(marker.r) });
        sweep.style.setProperty('--c', LAYERS[marker.l][1]);
        sweep.marker = marker;
        lines.append(sweep);
      }
      lines.append(patrol);
      if (sweep) drawRings();
    }

    const facts = [];
    if (marker.s) facts.push(`Sector ${marker.s}`);
    if (marker.d) facts.push(`Depth ${number(marker.d)} m`);
    if (marker.v) facts.push(`Worth ${number(marker.v)} coins`);
    if (marker.ring) facts.push(`Detection radius ${Math.round(radii[marker.i])}, plus up to ${Math.round(NOISE_RADIUS)} for noise`);
    if (marker.r) facts.push('Patrol route shown');
    readout.replaceChildren(el('strong', { textContent: marker.n }), '. ' + facts.map(f => f + '. ').join(''));

    if (SCENERY.includes(marker.l) && marker.g !== undefined) {
      readout.prepend(el('img', { src: `${BASE}assets/img/landmarks/${marker.g}.webp`, alt: '', className: 'thumb' }));
    }
    const page = marker.u ? `units/${marker.u}/` : marker.w ? `weapons/${marker.w}/` : marker.p ? `ports/${marker.p}/`
      : marker.l === 'chest' ? `items/${marker.n.toLowerCase().replaceAll(' ', '-')}/` : '';
    if (page && !location.pathname.endsWith(page)) readout.append(el('a', { href: BASE + page, textContent: 'Open page' }));
  };

  // --- markers and layer buttons
  const visible = new Set(root.dataset.on.split(','));
  const pins = {}; // layer -> buttons
  for (const marker of data.m) {
    const labelled = LABELLED.includes(marker.l);
    const pin = el('button', { type: 'button', className: labelled ? 'pin big' : 'pin', title: marker.n });
    pin.setAttribute('aria-label', marker.n + (marker.s ? `, sector ${marker.s}` : ''));
    pin.style.left = `${mapX(marker.x) * 100}%`;
    pin.style.top = `${mapY(marker.z) * 100}%`;
    pin.style.setProperty('--c', LAYERS[marker.l][1]);
    if (labelled) pin.append(el('span', { textContent: marker.p ? marker.n.replace('Port ', '') : marker.n }));
    pin.hidden = !visible.has(marker.l);
    pin.addEventListener('click', () => select(marker, pin));
    marker.pin = pin;
    (pins[marker.l] ??= []).push(pin);
    plane.append(pin);
  }
  // --- detection: an enemy spots the submarine when the 3D distance is below its own radius plus the
  // submarine's noise radius. The circle is that sphere cut at the submarine's depth.
  const radii = Object.fromEntries((root.dataset.radii || '').split(',').filter(Boolean).map(r => r.split(':')));
  const watchers = data.m.filter(m => radii[m.i]);
  const sub = { noise: 60, depth: 0 };
  const reach = marker => {
    const sphere = Number(radii[marker.i]) + NOISE_RADIUS * sub.noise / 100;
    const below = sub.depth - (marker.d || 0);
    return Math.sqrt(Math.max(0, sphere * sphere - below * below));
  };
  const rings = {}; // layer -> svg group
  for (const marker of watchers) {
    if (!rings[marker.l]) lines.append(rings[marker.l] = svg('g', {}));
    marker.ring = svg('circle', { class: 'ring', cx: mapX(marker.x) * 1000, cy: mapY(marker.z) * 1000 });
    marker.ring.style.setProperty('--c', LAYERS[marker.l][1]);
    rings[marker.l].append(marker.ring);
  }
  const drawRings = () => {
    for (const marker of watchers) marker.ring.setAttribute('r', reach(marker) / width * 1000);
    if (sweep) sweep.setAttribute('stroke-width', reach(sweep.marker) / width * 2000);
  };
  const spotting = el('div', { className: 'spotting' });
  const slider = (name, key, max, step, unit) => {
    const label = el('label', { textContent: name + ' ' });
    const input = el('input', { type: 'range', min: 0, max, step, value: sub[key] });
    const shown = el('output', { textContent: number(sub[key]) + unit });
    input.addEventListener('input', () => {
      sub[key] = Number(input.value);
      shown.textContent = number(sub[key]) + unit;
      drawRings();
    });
    label.append(input, shown);
    spotting.append(label);
  };
  if (watchers.length) {
    slider('Your depth', 'depth', 1400, 10, ' m');
    slider('Your noise', 'noise', 100, 5, '%');
    root.querySelector('.layers').after(spotting);
    drawRings();
  }
  const updateSpotting = () => { spotting.hidden = !Object.values(rings).some(ring => ring.style.display !== 'none'); };
  const showLayer = {};
  for (const [layer, [name, colour]] of Object.entries(LAYERS)) {
    if (!pins[layer]) continue;
    const button = el('button', { type: 'button', textContent: `${name} (${pins[layer].length})` });
    button.style.setProperty('--c', colour);
    button.dataset.layer = layer;
    showLayer[layer] = show => {
      button.setAttribute('aria-pressed', show);
      pins[layer].forEach(pin => { pin.hidden = !show; });
      if (rings[layer]) { rings[layer].style.display = show ? '' : 'none'; updateSpotting(); }
      if (!show && pins[layer].some(pin => pin.classList.contains('on'))) clearPatrol();
    };
    showLayer[layer](visible.has(layer));
    button.addEventListener('click', () => showLayer[layer](button.getAttribute('aria-pressed') !== 'true'));
    root.querySelector('.layers').append(button);
  }

  // --- pointer: one finger or the mouse drags, two fingers pinch
  const pointers = new Map();
  let dragged = 0; // px moved since the last press; a drag must not count as a click
  view.addEventListener('pointerdown', e => {
    dragged = 0;
    if (e.button || e.target.closest('.zoom')) return;
    pointers.set(e.pointerId, [e.clientX, e.clientY]);
  });
  addEventListener('pointermove', e => {
    const last = pointers.get(e.pointerId);
    if (!last) return;
    const dx = e.clientX - last[0];
    const dy = e.clientY - last[1];
    const other = [...pointers].find(([id]) => id !== e.pointerId)?.[1];
    if (other) {
      const box = view.getBoundingClientRect();
      const before = Math.hypot(last[0] - other[0], last[1] - other[1]) || 1;
      const after = Math.hypot(e.clientX - other[0], e.clientY - other[1]);
      zoomBy(after / before, (e.clientX + other[0]) / 2 - box.left, (e.clientY + other[1]) / 2 - box.top);
    } else {
      panX += dx;
      panY += dy;
      draw();
    }
    dragged += Math.abs(dx) + Math.abs(dy);
    pointers.set(e.pointerId, [e.clientX, e.clientY]);
  });
  for (const type of ['pointerup', 'pointercancel']) addEventListener(type, e => pointers.delete(e.pointerId));
  view.addEventListener('click', e => {
    // e.detail is 0 for clicks made with the keyboard
    if (e.detail && dragged > 6) { e.stopPropagation(); e.preventDefault(); }
  }, true);
  view.addEventListener('wheel', e => {
    const atLimit = e.deltaY > 0 ? zoom <= 1 : zoom >= MAX_ZOOM;
    if (atLimit || !view.contains(document.activeElement)) return; // let the page scroll
    e.preventDefault();
    const box = view.getBoundingClientRect();
    zoomBy(Math.exp(-e.deltaY * .0016), e.clientX - box.left, e.clientY - box.top);
  }, { passive: false });
  root.querySelectorAll('[data-z]').forEach(b => b.addEventListener('click', () => zoomBy(+b.dataset.z)));

  // --- keyboard
  const PAN = { ArrowLeft: [80, 0], ArrowRight: [-80, 0], ArrowUp: [0, 80], ArrowDown: [0, -80] };
  view.addEventListener('keydown', e => {
    if (e.altKey || e.ctrlKey || e.metaKey) return;
    if (PAN[e.key]) {
      panX += PAN[e.key][0];
      panY += PAN[e.key][1];
      draw();
      e.preventDefault();
    } else if (e.key === '+' || e.key === '=') zoomBy(1.6);
    else if (e.key === '-') zoomBy(1 / 1.6);
  });
  plane.addEventListener('focusin', e => {
    if (zoom <= 1 || !e.target.matches(':focus-visible')) return;
    const marker = data.m.find(m => m.pin === e.target);
    if (marker) centreOn(mapX(marker.x), mapY(marker.z), zoom);
  });

  // --- buttons elsewhere on the page
  document.querySelectorAll('[data-sector]').forEach(b => b.addEventListener('click', () => {
    const [col, row] = b.dataset.sector;
    centreOn((COLUMNS.indexOf(col) + .5) / 5, (row - .5) / 5, 4.6);
    scrollToMap();
  }));
  document.querySelectorAll('[data-port]').forEach(b => b.addEventListener('click', () => {
    const port = data.m.find(m => m.p === b.dataset.port);
    showLayer.port(true);
    centreOn(mapX(port.x), mapY(port.z), 4);
    select(port, port.pin);
    scrollToMap();
  }));
  if (root.dataset.focus) {
    const port = data.m.find(m => m.p === root.dataset.focus);
    size = Math.min(view.clientWidth, view.clientHeight); // the resize observer has not run yet
    centreOn(mapX(port.x), mapY(port.z), 4);
    select(port, port.pin);
  }
  if (data.route) {
    const path = svg('polyline', { class: 'route plan-route', points: linePoints(data.route) });
    document.querySelectorAll('[data-route]').forEach(b => b.addEventListener('click', () => {
      const show = !path.isConnected;
      b.setAttribute('aria-pressed', show);
      b.textContent = show ? 'Hide the route' : 'Draw the route on the map';
      if (!show) { path.remove(); return; }
      lines.append(path);
      zoom = 1;
      draw();
      scrollToMap();
    }));
  }
}

document.querySelectorAll('.seamap').forEach(seamap);

// Deathmatch maps sit in a <template> and load when their section is opened.
document.querySelectorAll('.dmaps details').forEach(section => section.addEventListener('toggle', () => {
  const template = section.querySelector('template');
  if (!template) return;
  template.replaceWith(template.content.cloneNode(true));
  seamap(section.querySelector('.seamap'));
}));
