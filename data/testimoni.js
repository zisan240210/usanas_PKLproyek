(function () {
  const grid = document.getElementById("testimoniGrid");
  const empty = document.getElementById("testimoniEmpty");
  const SUMBER_LABEL = {
    peserta: "Peserta",
    orangtua: "Orang Tua",
    guru: "Guru",
    sekolah: "Sekolah",
    mitra: "Mitra",
    alumni: "Alumni",
  };

  /* Selang-seling warna lingkaran inisial berdasar nama, biar tidak monoton
     saat banyak avatar tanpa foto tampil berdampingan. */
  function isAltAvatar(nama) {
    return (nama || "").charCodeAt(0) % 2 === 1;
  }

  function render(sumber) {
    const list =
      sumber === "semua"
        ? TESTIMONI
        : TESTIMONI.filter((t) => t.sumber === sumber);
    grid.innerHTML = "";
    empty.hidden = list.length > 0;

    list.forEach((t) => {
      const card = document.createElement("article");
      card.className = "testimoni-card";

      const head = document.createElement("div");
      head.className = "testimoni-card-head";

      if (t.foto) {
        const img = document.createElement("img");
        img.src = t.foto;
        img.alt = t.nama;
        img.loading = "lazy";
        img.className = "testimoni-foto";
        head.appendChild(img);
      } else {
        const avatar = document.createElement("div");
        avatar.className =
          "testimoni-avatar" + (isAltAvatar(t.nama) ? " is-alt" : "");
        avatar.textContent = t.nama.charAt(0);
        head.appendChild(avatar);
      }

      const nama = document.createElement("div");
      nama.className = "testimoni-nama";
      nama.textContent = t.nama;
      head.appendChild(nama);
      card.appendChild(head);

      const badge = document.createElement("span");
      badge.className = "testimoni-badge";
      badge.textContent = SUMBER_LABEL[t.sumber] || t.sumber;
      card.appendChild(badge);

      const isi = document.createElement("p");
      isi.className = "testimoni-isi";
      isi.textContent = "“" + t.isi + "”";
      card.appendChild(isi);

      const proof = document.createElement("div");
      proof.className = "testimoni-proof";

      const media = document.createElement("div");
      media.className = "testimoni-proof-media";

      const fotoBukti = t.fotoBukti || t.foto;
      if (fotoBukti) {
        const bigFoto = document.createElement("img");
        bigFoto.src = fotoBukti;
        bigFoto.alt = t.nama;
        bigFoto.loading = "lazy";
        bigFoto.className = "testimoni-proof-foto";
        bigFoto.title = "Klik untuk memperbesar foto";
        bigFoto.addEventListener("click", (e) => {
          e.stopPropagation();
          card.classList.toggle("is-expanded");
        });
        media.appendChild(bigFoto);
      } else {
        const bigAvatar = document.createElement("div");
        bigAvatar.className =
          "testimoni-proof-avatar" + (isAltAvatar(t.nama) ? " is-alt" : "");
        bigAvatar.textContent = t.nama.charAt(0);
        bigAvatar.title = "Klik untuk memperbesar";
        bigAvatar.addEventListener("click", (e) => {
          e.stopPropagation();
          card.classList.toggle("is-expanded");
        });
        media.appendChild(bigAvatar);
      }

      const closeBtn = document.createElement("button");
      closeBtn.type = "button";
      closeBtn.className = "testimoni-expand-close";
      closeBtn.setAttribute("aria-label", "Tutup foto");
      closeBtn.innerHTML = `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"></line><line x1="6" y1="6" x2="18" y2="18"></line></svg>`;
      closeBtn.addEventListener("click", (e) => {
        e.stopPropagation();
        card.classList.remove("is-expanded");
      });
      media.appendChild(closeBtn);

      proof.appendChild(media);

      const info = document.createElement("div");
      info.className = "testimoni-proof-info";

      const rating = Math.min(5, Math.max(0, Number(t.rating) || 0));
      const whole = Math.floor(rating);
      const hasHalf = rating - whole >= 0.5;
      const stars = document.createElement("div");
      stars.className = "testimoni-stars";
      stars.setAttribute("role", "img");
      stars.setAttribute("aria-label", "Rating " + rating + " dari 5 bintang");
      let starsHtml = "";
      for (let i = 0; i < 5; i++) {
        const state = i < whole ? "is-full" : i === whole && hasHalf ? "is-half" : "";
        starsHtml += '<span class="testimoni-star ' + state + '" aria-hidden="true">★</span>';
      }
      stars.innerHTML = starsHtml;
      info.appendChild(stars);

      const statusAsal = document.createElement("div");
      statusAsal.className = "testimoni-status";
      statusAsal.textContent = t.statusAsal;
      info.appendChild(statusAsal);

      const meta = document.createElement("div");
      meta.className = "testimoni-meta";
      meta.textContent = t.event + " · " + t.tahun;
      info.appendChild(meta);

      proof.appendChild(info);
      card.appendChild(proof);

      card.addEventListener("click", () => {
        if (card.classList.contains("is-expanded")) {
          card.classList.remove("is-expanded");
        }
      });

      grid.appendChild(card);
    });
  }

  function renderBg() {
    const bg = document.getElementById("testimoniBg");
    if (!bg || !Array.isArray(TESTIMONI) || TESTIMONI.length === 0) return;

    /*
     * Background selalu memakai SEMUA data testimoni aktif.
     * Setiap kartu membawa data miliknya sendiri: nama, isi, dan foto.
     * Jika sebuah testimoni tidak memiliki foto (atau fotonya gagal dimuat),
     * hanya avatar kartu tersebut yang fallback ke inisial namanya.
     * Dengan begitu data satu orang tidak dipakai untuk mewakili testimoni lain.
     */
    const bgSource = TESTIMONI.filter((t) => t && typeof t === "object");
    if (bgSource.length === 0) return;

    const COLS = 6;
    const REPEAT = Math.max(3, Math.ceil(12 / bgSource.length));

    /* Aman jika fungsi dipanggil ulang setelah data berubah. */
    bg.innerHTML = "";

    const createFallbackAvatar = (t) => {
      const fallback = document.createElement("div");
      fallback.className =
        "testimoni-bg-avatar" + (isAltAvatar(t.nama) ? " is-alt" : "");
      fallback.textContent = (t.nama || "?").charAt(0).toUpperCase();
      return fallback;
    };

    for (let c = 0; c < COLS; c++) {
      const col = document.createElement("div");
      col.className = "testimoni-bg-col" + (c % 2 === 1 ? " is-reverse" : "");

      const unit = [];
      for (let r = 0; r < REPEAT; r++) {
        bgSource.forEach((_, i) => {
          unit.push(bgSource[(i + c) % bgSource.length]);
        });
      }

      unit.concat(unit).forEach((t) => {
        const card = document.createElement("div");
        card.className = "testimoni-bg-card";

        let avatar;
        if (t.foto) {
          avatar = document.createElement("img");
          avatar.src = t.foto;
          avatar.alt = "";
          avatar.loading = "lazy";
          avatar.decoding = "async";
          avatar.className = "testimoni-bg-avatar";

          /* Jika file foto rusak/hilang, jangan tampilkan broken-image. */
          avatar.addEventListener(
            "error",
            () => avatar.replaceWith(createFallbackAvatar(t)),
            { once: true },
          );
        } else {
          avatar = createFallbackAvatar(t);
        }

        const nama = document.createElement("div");
        nama.className = "testimoni-bg-nama";
        nama.textContent = t.nama;

        const isi = document.createElement("div");
        isi.className = "testimoni-bg-isi";
        isi.textContent = t.isi;

        card.append(avatar, nama, isi);
        col.appendChild(card);
      });

      bg.appendChild(col);
    }
  }

  document.getElementById("testimoniFilter").addEventListener("click", (e) => {
    const btn = e.target.closest(".testimoni-chip");
    if (!btn) return;
    document
      .querySelectorAll(".testimoni-chip")
      .forEach((c) => c.classList.remove("is-active"));
    btn.classList.add("is-active");
    render(btn.dataset.sumber);
  });

  render("semua");
  renderBg();
})();
