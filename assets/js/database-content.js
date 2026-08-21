(() => {
  const esc = (value) => String(value ?? '')
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#039;');

  function renderAnnouncements() {
    const track = document.getElementById('papanTrack');
    if (!track || typeof PENGUMUMAN === 'undefined') return;
    const entries = Object.entries(PENGUMUMAN);
    if (!entries.length) return;

    const card = ([id, item], duplicate = false) => {
      const isDone = item.badgeClass === 'is-selesai';
      return `<article class="papan-card${isDone ? ' is-tuntas' : ''}"${duplicate ? ' aria-hidden="true"' : ''}>
        <span class="papan-badge ${esc(item.badgeClass)}">${esc(item.badgeText)}</span>
        <time class="papan-date" datetime="${esc(item.tanggalISO)}">${esc(item.tanggal)}</time>
        <h3>${esc(item.judul)}</h3>
        <p class="papan-ringkasan">${esc(item.ringkasan)}</p>
        <span class="papan-brand">${esc(item.brand)}</span>
        <a href="halaman/pengumuman.html?id=${encodeURIComponent(id)}" class="komp-cta-secondary"${duplicate ? ' tabindex="-1"' : ''}>Baca Detail</a>
      </article>`;
    };

    track.innerHTML = entries.map((entry) => card(entry)).join('') + entries.map((entry) => card(entry, true)).join('');
  }

  const reasonIcons = {
    trophy: '<path d="M8 21h8M12 17v4M7 4h10v5a5 5 0 0 1-10 0V4Z"/><path d="M7 6H4v2a3 3 0 0 0 3 3M17 6h3v2a3 3 0 0 1-3 3"/>',
    globe: '<circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c2.3 2.5 3.5 5.5 3.5 9S14.3 18.5 12 21M12 3C9.7 5.5 8.5 8.5 8.5 12S9.7 18.5 12 21"/>',
    book: '<path d="M4 5.5A2.5 2.5 0 0 1 6.5 3H11v17H6.5A2.5 2.5 0 0 0 4 22V5.5Z"/><path d="M20 5.5A2.5 2.5 0 0 0 17.5 3H13v17h4.5A2.5 2.5 0 0 1 20 22V5.5Z"/>',
    layers: '<path d="m12 3 9 5-9 5-9-5 9-5Z"/><path d="m3 12 9 5 9-5M3 16l9 5 9-5"/>',
    monitor: '<rect x="3" y="4" width="18" height="13" rx="2"/><path d="M8 21h8M12 17v4"/>',
    info: '<circle cx="12" cy="12" r="9"/><path d="M12 11v6M12 7h.01"/>',
    help: '<circle cx="12" cy="12" r="9"/><path d="M9.5 9a2.5 2.5 0 1 1 4 2c-1 .7-1.5 1.2-1.5 2.5M12 17h.01"/>',
    network: '<circle cx="6" cy="7" r="2"/><circle cx="18" cy="7" r="2"/><circle cx="12" cy="17" r="2"/><path d="M7.7 8.2 10.7 15M16.3 8.2 13.3 15M8 7h8"/>'
  };

  function renderReasons() {
    const grid = document.getElementById('alasanGrid');
    if (!grid || typeof ALASAN === 'undefined' || !ALASAN.length) return;
    grid.innerHTML = ALASAN.map((reason, index) => `<article class="alasan-card">
      <span class="alasan-number" aria-hidden="true">${index + 1}</span>
      <span class="alasan-icon" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">${reasonIcons[reason.icon_key] || reasonIcons.trophy}</svg></span>
      <h3>${esc(reason.title)}</h3>
    </article>`).join('');

    const summary = document.querySelector('.alasan-summary strong');
    if (summary) summary.textContent = String(ALASAN.length);
  }

  function renderPartners() {
    const track = document.getElementById('mitraTrack');
    if (!track || typeof MITRA === 'undefined' || !MITRA.length) return;
    const logo = (partner) => {
      const image = `<img src="${esc(partner.logo_path)}" alt="${esc(partner.name)}" loading="lazy" decoding="async">`;
      return `<span class="mitra-logo">${partner.url ? `<a href="${esc(partner.url)}" target="_blank" rel="noopener" aria-label="${esc(partner.name)}">${image}</a>` : image}</span>`;
    };
    const markup = MITRA.map(logo).join('');
    track.innerHTML = markup + markup;
  }

  renderAnnouncements();
  renderReasons();
  renderPartners();
})();
