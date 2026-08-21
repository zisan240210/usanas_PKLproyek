// Populate halaman detail brand. Tiap brand/<id>.html menaruh <body data-brand="id">,
// script ini yang mengisi kontennya dari data BRAND (data-brand.js) — pola sama dengan
// detail.js/pengumuman.js: satu sumber data, satu script render.
(function () {
  const id = document.body.getAttribute('data-brand');
  const b = BRAND[id];
  if (!b) return;

  document.title = b.nama + ' — Ekosistem PUSKANAS';

  // Resolve aset relatif terhadap root project (brand.js ada di /data/, jadi naik
  // satu level), bukan terhadap halaman /brand/*.html. Ini menjaga path logo tetap
  // benar di semua halaman brand.
  const projectRoot = new URL('../', document.currentScript.src);
  document.getElementById('logo').src = new URL(b.logo, projectRoot).href;
  document.getElementById('logo').alt = 'Logo ' + b.nama;
  document.getElementById('nama').textContent = b.nama;
  document.getElementById('tagline').textContent = b.tagline;
  document.getElementById('tentang').textContent = b.tentang;
  document.getElementById('positioning').textContent = b.positioning;
  document.getElementById('targetPeserta').textContent = b.targetPeserta;

  document.getElementById('eventUtama').innerHTML = (b.eventUtama || []).map(ev =>
    `<li><strong>${ev.nama}</strong><span>${ev.info}</span></li>`
  ).join('');

  document.getElementById('bidangKompetisi').innerHTML = (b.bidangKompetisi || [])
    .map(bid => `<span class="ekosistem-chip">${bid}</span>`).join('');

  document.getElementById('capaian').innerHTML = (b.capaian || []).map(c =>
    `<div class="brand-stat"><strong>${c.angka}</strong><span>${c.label}</span></div>`
  ).join('');

  const testi = b.testimoni || {};
  document.getElementById('testimoniIsi').textContent = testi.isi ? '“' + testi.isi + '”' : 'Belum ada testimoni yang ditampilkan.';
  document.getElementById('testimoniNama').textContent = testi.nama || '';
  document.getElementById('testimoniPeran').textContent = testi.peran || '';

  const sosial = b.sosial || {};
  document.getElementById('sosialInstagram').href = sosial.instagram || '#';
  document.getElementById('sosialTiktok').href = sosial.tiktok || '#';
  document.getElementById('sosialYoutube').href = sosial.youtube || '#';
})();
