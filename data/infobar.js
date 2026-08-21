(function () {
  const bar = document.getElementById('infoBar');
  const track = document.getElementById('infoTrack');
  if (!bar || !track) return;

  const pesanList = (typeof INFOBAR !== 'undefined' && Array.isArray(INFOBAR)) ? INFOBAR : [];
  if (!pesanList.length) return;

  function buildItem(pesan, hidden) {
    const item = document.createElement('span');
    item.className = 'info-item';
    if (hidden) item.setAttribute('aria-hidden', 'true');
    const dot = document.createElement('span');
    dot.className = 'dot';
    item.appendChild(dot);
    item.appendChild(document.createTextNode(pesan));
    return item;
  }

  // Set dirender dua kali berurutan agar animasi marquee (translateX -50%)
  // di style.css terlihat menyambung tanpa jeda.
  pesanList.forEach(pesan => track.appendChild(buildItem(pesan, false)));
  pesanList.forEach(pesan => track.appendChild(buildItem(pesan, true)));

  bar.hidden = false;
})();
