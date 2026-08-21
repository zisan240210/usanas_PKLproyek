(() => {
  function applySettings(root = document) {
    if (typeof SITE_SETTINGS === 'undefined') return;
    root.querySelectorAll('[data-site-link]').forEach((el) => {
      const key = el.getAttribute('data-site-link');
      if (key && SITE_SETTINGS[key]) el.href = SITE_SETTINGS[key];
    });
  }
  window.applyPuskanasSiteSettings = applySettings;
  document.addEventListener('DOMContentLoaded', () => applySettings(document));
  document.addEventListener('site-components-loaded', () => applySettings(document));
})();
