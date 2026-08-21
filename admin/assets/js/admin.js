(() => {
  const shell = document.querySelector('[data-admin-shell]');
  const toggle = document.querySelector('[data-sidebar-toggle]');
  const backdrop = document.querySelector('[data-sidebar-backdrop]');
  if (!shell || !toggle || !backdrop) return;

  const setOpen = (open) => {
    shell.classList.toggle('is-sidebar-open', open);
    toggle.setAttribute('aria-expanded', String(open));
    backdrop.hidden = !open;
    document.documentElement.style.overflow = open ? 'hidden' : '';
  };

  toggle.addEventListener('click', () => setOpen(!shell.classList.contains('is-sidebar-open')));
  backdrop.addEventListener('click', () => setOpen(false));
  shell.querySelectorAll('.admin-sidebar a').forEach((link) => link.addEventListener('click', () => {
    if (window.innerWidth <= 900) setOpen(false);
  }));
  window.addEventListener('resize', () => {
    if (window.innerWidth > 900) setOpen(false);
  });
})();
