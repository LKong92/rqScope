(() => {
  'use strict';
  const $ = selector => document.querySelector(selector);
  const timeline = $('#timeline'), periods = $('#periods');
  const filter = $('#filter'), reset = $('#reset'), total = $('#total');
  const sections = [...timeline.children];
  const rows = [...timeline.querySelectorAll('.change')];
  const nav = [...periods.children];
  const links = new Map(nav.map(a => [document.getElementById(a.hash.slice(1)), a]));
  const normalize = text => text.toLowerCase().normalize('NFKD')
    .replace(/[\u0300-\u036f]/g, '').replace(/[^a-z0-9α-ω]+/g, ' ').trim();
  const words = rows.map(row => {
    const parts = [...row.querySelectorAll('b,time,.status,h3,.what>p,.what>ul>li,.files li')];
    return normalize([row.querySelector('time').dateTime, ...parts.map(p => p.textContent)].join(' '));
  });
  const compact = words.map(w => w.replaceAll(' ', ''));
  const versions = rows.map(row => row.querySelector('.stamp b')?.textContent || '');
  const dates = rows.map(row => row.querySelector('time').dateTime);
  let active;
  function highlight() {
    let current = null;
    for (const block of timeline.children) {
      if (!block.hidden && (!current || block.getBoundingClientRect().top <= 170)) current = block;
    }
    if ($('#sources').getBoundingClientRect().top <= 170) current = $('#sources');
    if (active === current) return;
    if (active) links.get(active).classList.remove('active');
    if (current) links.get(current).classList.add('active');
    active = current;
  }
  function apply() {
    const raw = filter.value.trim().toLowerCase();
    const version = raw.match(/^v?(\d+\.\d{1,2}(?:\.\d{0,2})?(?:-[a-z]+)?)$/);
    const byDate = /^\d{4}(-\d{1,2}(-\d{1,2})?)?$/.test(raw);
    const query = normalize(raw.replace(/\bv(?=\d+\.)/i, ''));
    const tokens = query.split(' '), squeezed = tokens.join('');
    let count = 0;
    rows.forEach((row, i) => {
      const show = version ? versions[i].startsWith(version[1]) :
        byDate ? dates[i].startsWith(raw) : !query || compact[i].includes(squeezed) ||
          tokens.every(token => words[i].includes(token));
      row.hidden = !show;
      if (show) count++;
    });
    for (const section of sections) {
      const matches = section.querySelectorAll('.change:not([hidden])').length;
      section.hidden = !matches;
      links.get(section).hidden = !matches;
      section.querySelector('h2 span').textContent = matches;
    }
    total.textContent = !query ? rows.length + ' entries' : count ?
      count + ' of ' + rows.length + ' entries' : 'No matching updates. Try another version or tool.';
    reset.hidden = !filter.value;
    highlight();
  }
  function reorder(first) {
    if (first.getAttribute('aria-pressed') === 'true') return;
    $('#oldest').setAttribute('aria-pressed', String(first === $('#oldest')));
    $('#newest').setAttribute('aria-pressed', String(first === $('#newest')));
    for (const section of [...timeline.children].reverse()) {
      const changes = section.querySelector('.changes');
      changes.append(...[...changes.children].reverse());
      timeline.append(section);
      periods.insertBefore(links.get(section),links.get($('#sources')));
    }
    highlight();
  }
  function reveal() {
    const target = document.getElementById(location.hash.slice(1));
    if (target && target.closest('.change[hidden],.period[hidden]')) {
      filter.value = '';
      apply();
      target.scrollIntoView({block:'start'});
    }
  }
  $('.filters').hidden = false;
  filter.addEventListener('input', apply);
  reset.onclick = () => { filter.value=''; apply(); filter.focus(); };
  $('#oldest').onclick = event => reorder(event.currentTarget);
  $('#newest').onclick = event => reorder(event.currentTarget);
  document.addEventListener('click', e => {
    const link = e.target.closest('a[href^="#"]');
    if (link && link.hash === location.hash) reveal();
  });
  window.addEventListener('hashchange', reveal);
  window.addEventListener('pageshow', () => { apply(); reveal(); });
  window.addEventListener('scroll', highlight, {passive:true});
  apply();
})();
