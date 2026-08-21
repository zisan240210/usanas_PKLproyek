(function () {
  const wrap = document.getElementById('kurasiEvents');
  const pagination = document.getElementById('kurasiPagination');
  if (!wrap || typeof KURASI_EVENTS === 'undefined') return;

  const PER_PAGE = 5;
  const STATUS_LABEL = {
    belum: 'Belum Diajukan',
    proses: 'Dalam Proses',
    revisi: 'Perlu Revisi',
    selesai: 'Terkurasi'
  };

  function getEventYear(item) {
    const directYear = Number(item.tahun);
    if (Number.isFinite(directYear) && directYear > 0) return directYear;

    const text = [item.judul, item.sub].filter(Boolean).join(' ');
    const matches = text.match(/\b(?:19|20)\d{2}\b/g);
    if (!matches || !matches.length) return 0;

    return Math.max.apply(null, matches.map(Number));
  }

  const events = Array.from(KURASI_EVENTS).map((item, index) => ({
    ...item,
    __year: getEventYear(item),
    __index: index
  })).sort((a, b) => {
    if (b.__year !== a.__year) return b.__year - a.__year;

    const aSort = Number.isFinite(Number(a.sort_order)) ? Number(a.sort_order) : a.__index;
    const bSort = Number.isFinite(Number(b.sort_order)) ? Number(b.sort_order) : b.__index;
    if (aSort !== bSort) return aSort - bSort;

    const aId = Number.isFinite(Number(a.id)) ? Number(a.id) : a.__index;
    const bId = Number.isFinite(Number(b.id)) ? Number(b.id) : b.__index;
    return aId - bId;
  });

  const totalPages = Math.max(1, Math.ceil(events.length / PER_PAGE));
  let currentPage = 1;

  function createIcon(kind) {
    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
    svg.setAttribute('viewBox', '0 0 24 24');
    svg.setAttribute('aria-hidden', 'true');

    const paths = {
      first: ['M11 6 5 12l6 6', 'M19 6l-6 6 6 6'],
      prev: ['M15 6 9 12l6 6'],
      next: ['M9 6l6 6-6 6'],
      last: ['M5 6l6 6-6 6', 'M13 6l6 6-6 6']
    };

    (paths[kind] || []).forEach(d => {
      const path = document.createElementNS('http://www.w3.org/2000/svg', 'path');
      path.setAttribute('d', d);
      svg.appendChild(path);
    });

    return svg;
  }

  function createPagerButton({ label, page, icon, active = false, disabled = false }) {
    const button = document.createElement('button');
    button.type = 'button';
    button.className = 'kurasi-pagination__button';
    button.setAttribute('aria-label', label);

    if (active) {
      button.classList.add('is-active');
      button.setAttribute('aria-current', 'page');
    }

    if (disabled) {
      button.disabled = true;
    }

    if (icon) {
      button.classList.add('is-icon');
      button.appendChild(createIcon(icon));
    } else {
      button.textContent = String(page);
    }

    if (!disabled && !active) {
      button.addEventListener('click', function () {
        goToPage(page, true);
      });
    }

    return button;
  }

  function renderRow(k) {
    const status = k.status || 'proses';
    const row = document.createElement('div');
    row.className = 'kurasi-event-row';

    if (k.logo_path) {
      const logo = document.createElement('img');
      logo.className = 'kurasi-event-logo';
      logo.src = k.logo_path;
      logo.alt = '';
      logo.loading = 'lazy';
      row.appendChild(logo);
    }

    const info = document.createElement('div');
    const title = document.createElement('div');
    title.className = 'kurasi-event-title';
    title.textContent = k.judul;

    const meta = document.createElement('div');
    meta.className = 'kurasi-event-meta';
    meta.textContent = k.sub + ' · ' + k.kategori + ' · ' + k.negara;
    info.append(title, meta);

    const badge = document.createElement('span');
    badge.className = 'kurasi-event-badge kurasi-badge--' + status;
    badge.textContent = STATUS_LABEL[status] || STATUS_LABEL.proses;

    row.append(info, badge);
    return row;
  }

  function renderPagination() {
    if (!pagination) return;
    pagination.replaceChildren();

    if (totalPages <= 1) {
      pagination.hidden = true;
      return;
    }

    pagination.hidden = false;
    const group = document.createElement('div');
    group.className = 'kurasi-pagination__group';

    group.appendChild(createPagerButton({
      label: 'Halaman pertama',
      page: 1,
      icon: 'first',
      disabled: currentPage === 1
    }));

    group.appendChild(createPagerButton({
      label: 'Halaman sebelumnya',
      page: Math.max(1, currentPage - 1),
      icon: 'prev',
      disabled: currentPage === 1
    }));

    let start = Math.max(1, currentPage - 1);
    let end = Math.min(totalPages, start + 2);
    start = Math.max(1, end - 2);

    for (let page = start; page <= end; page += 1) {
      group.appendChild(createPagerButton({
        label: 'Halaman ' + page,
        page,
        active: page === currentPage
      }));
    }

    group.appendChild(createPagerButton({
      label: 'Halaman berikutnya',
      page: Math.min(totalPages, currentPage + 1),
      icon: 'next',
      disabled: currentPage === totalPages
    }));

    group.appendChild(createPagerButton({
      label: 'Halaman terakhir',
      page: totalPages,
      icon: 'last',
      disabled: currentPage === totalPages
    }));

    pagination.appendChild(group);
  }

  function renderPage() {
    wrap.replaceChildren();

    const startIndex = (currentPage - 1) * PER_PAGE;
    const pageItems = events.slice(startIndex, startIndex + PER_PAGE);
    pageItems.forEach(item => wrap.appendChild(renderRow(item)));

    renderPagination();
  }

  function goToPage(page, restoreFocus) {
    const nextPage = Math.min(totalPages, Math.max(1, page));
    if (nextPage === currentPage) return;

    currentPage = nextPage;
    renderPage();

    if (restoreFocus && pagination) {
      requestAnimationFrame(function () {
        const activeButton = pagination.querySelector('[aria-current="page"]');
        if (activeButton) activeButton.focus({ preventScroll: true });
      });
    }
  }

  renderPage();
})();
