// Shared responsive navigation for every public page.
(() => {
    const currentScript = document.currentScript;

    if (!currentScript) {
        return;
    }

    const scriptSource = currentScript.getAttribute('src') || '';
    const scriptMarker = 'assets/js/navbar.js';
    const markerIndex = scriptSource.indexOf(scriptMarker);
    const basePath = markerIndex >= 0 ? scriptSource.slice(0, markerIndex) : '';
    const activePage = currentScript.getAttribute('data-active') || '';
    const activeCareerPage = currentScript.getAttribute('data-career-active') || '';

    // Official Font Awesome Free icons loaded from cdnjs.
    const careerIconStylesheet = 'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css';
    if (!document.querySelector('link[data-kar-career-icons]')) {
        const iconLink = document.createElement('link');
        iconLink.rel = 'stylesheet';
        iconLink.href = careerIconStylesheet;
        iconLink.crossOrigin = 'anonymous';
        iconLink.referrerPolicy = 'no-referrer';
        iconLink.dataset.karCareerIcons = 'true';
        document.head.appendChild(iconLink);
    }

    const navigationItems = [
        { key: 'index', label: 'Beranda', path: '' },
        { key: 'tentang', label: 'Tentang Kami', path: 'pages/tentang.php' },
        { key: 'ekosistem', label: 'Ekosistem', path: 'pages/ekosistem.php' },
        { key: 'capaian', label: 'Capaian', path: 'pages/capaian.php' },
        { key: 'mitra', label: 'Mitra', path: 'pages/mitra.php' },
        { key: 'berita', label: 'Berita', path: 'pages/berita/index.php' },
    ];

    function createNavigationLink(item) {
        const activeClass = item.key === activePage ? ' class="is-active"' : '';
        const currentAttribute = item.key === activePage ? ' aria-current="page"' : '';

        return `
            <a href="${basePath}${item.path}"${activeClass}${currentAttribute}>
                ${item.label}
            </a>
        `;
    }

    const navigationLinks = navigationItems
        .map(createNavigationLink)
        .join('');

    const careerActiveClass = activePage === 'karier' ? ' is-active' : '';
    const careerNavigationMarkup = `
        <details class="navigation-dropdown career-navigation-dropdown">
            <summary class="navigation-dropdown-trigger${careerActiveClass}">
                <span>Karier</span>
                <svg viewBox="0 0 20 20" aria-hidden="true" focusable="false">
                    <path d="m5 7.5 5 5 5-5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>
                </svg>
            </summary>
            <div class="navigation-dropdown-menu">
                <a href="${basePath}pages/magang.php" class="${activeCareerPage === 'magang' ? 'is-current' : ''}">
                    <i class="fa-solid fa-user-graduate navigation-dropdown-web-icon" aria-hidden="true"></i>
                    <strong>Magang</strong>
                </a>
                <a href="${basePath}pages/lowongan-kerja.php" class="${activeCareerPage === 'kerja' ? 'is-current' : ''}">
                    <i class="fa-solid fa-briefcase navigation-dropdown-web-icon" aria-hidden="true"></i>
                    <strong>Lowongan Kerja</strong>
                </a>
                <a href="${basePath}pages/life-at-kar.php" class="${activeCareerPage === 'life' ? 'is-current' : ''}">
                    <i class="fa-solid fa-users navigation-dropdown-web-icon" aria-hidden="true"></i>
                    <strong>Life at KAR</strong>
                </a>
            </div>
        </details>
    `;

    const contactActiveClass = activePage === 'kontak' ? ' is-active' : '';
    const contactCurrentAttribute = activePage === 'kontak'
        ? ' aria-current="page"'
        : '';

    const navigationMarkup = `
        <header class="site-header">
            <div class="site-header-inner">
                <a
                    href="${basePath}"
                    class="site-brand"
                    aria-label="PT Ketiara Aliran Rezeki - Beranda"
                >
                    <span class="site-brand-logo">
                        <img src="${basePath}assets/icons/logo-pt-kar.png" alt="">
                    </span>
                    <span class="site-brand-name">
                        PT Ketiara<br>
                        <b>Aliran Rezeki</b>
                    </span>
                </a>

                <button
                    class="mobile-navigation-toggle"
                    id="hamburgerBtn"
                    type="button"
                    aria-label="Buka menu navigasi"
                    aria-expanded="false"
                    aria-controls="navMenu"
                >
                    <span></span>
                    <span></span>
                    <span></span>
                </button>

                <nav
                    class="primary-navigation"
                    id="navMenu"
                    aria-label="Navigasi utama"
                >
                    ${navigationLinks}
                    ${careerNavigationMarkup}
                    <a
                        href="${basePath}pages/kontak.html"
                        class="primary-navigation-cta${contactActiveClass}"
                        ${contactCurrentAttribute}
                    >
                        Jalin Kerja Sama
                    </a>
                </nav>
            </div>

            <div
                class="mobile-navigation-overlay"
                id="navOverlay"
                aria-hidden="true"
            ></div>
        </header>
    `;

    document.write(navigationMarkup.trim());

    // Career dropdown behavior — ACTIVE/CLICK ONLY on every device.
    // Hover never opens the menu. Native <details> click/tap controls the active state.
    const careerDropdown = document.querySelector('.career-navigation-dropdown');

    if (careerDropdown) {
        const careerTrigger = careerDropdown.querySelector('.navigation-dropdown-trigger');

        // Keep an explicit class in sync with the native <details> open state.
        const syncCareerActiveState = () => {
            careerDropdown.classList.toggle('is-dropdown-active', careerDropdown.open);
            careerTrigger?.setAttribute('aria-expanded', careerDropdown.open ? 'true' : 'false');
        };

        careerDropdown.addEventListener('toggle', syncCareerActiveState);
        syncCareerActiveState();

        // Close when clicking/tapping outside the dropdown.
        document.addEventListener('pointerdown', (event) => {
            if (!careerDropdown.open) return;
            if (careerDropdown.contains(event.target)) return;
            careerDropdown.open = false;
        });

        // Escape closes the active dropdown and returns focus to Karier.
        careerDropdown.addEventListener('keydown', (event) => {
            if (event.key !== 'Escape') return;
            careerDropdown.open = false;
            careerTrigger?.focus();
        });
    }

})();