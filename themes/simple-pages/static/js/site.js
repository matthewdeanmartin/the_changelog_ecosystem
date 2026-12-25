// Everything here is optional: the site works without JavaScript.
(() => {
  const root = document.documentElement;
  const toggle = document.querySelector("[data-theme-toggle]");
  const systemDark = window.matchMedia("(prefers-color-scheme: dark)");
  const isDark = () => (root.dataset.theme ? root.dataset.theme === "dark" : systemDark.matches);

  if (toggle) {
    const label = () => {
      toggle.textContent = isDark() ? "Light" : "Dark";
      toggle.setAttribute("aria-label", isDark() ? "Use the light theme" : "Use the dark theme");
    };
    toggle.hidden = false;
    toggle.addEventListener("click", () => {
      root.dataset.theme = isDark() ? "light" : "dark";
      try {
        localStorage.setItem("theme", root.dataset.theme);
      } catch {
        // Storage can be blocked; the choice then lasts until the next page.
      }
      label();
    });
    systemDark.addEventListener("change", label);
    label();
  }

  const menus = [...document.querySelectorAll("details.menu")];
  document.addEventListener("click", (event) => {
    menus.forEach((menu) => {
      if (!menu.contains(event.target)) menu.open = false;
    });
  });
  document.addEventListener("keydown", (event) => {
    if (event.key !== "Escape") return;
    menus.filter((menu) => menu.open).forEach((menu) => {
      menu.open = false;
      menu.querySelector("summary").focus();
    });
  });

  const filter = document.querySelector("[data-filter]");
  if (filter) {
    const input = filter.querySelector("input");
    const status = filter.querySelector("[role=status]");
    const rows = [...document.querySelectorAll(".tools-table tbody tr")];
    filter.hidden = false;
    input.addEventListener("input", () => {
      const words = input.value.toLowerCase().split(/\s+/).filter(Boolean);
      let shown = 0;
      rows.forEach((row) => {
        const text = row.textContent.toLowerCase();
        row.hidden = !words.every((word) => text.includes(word));
        if (!row.hidden) shown += 1;
      });
      document.querySelectorAll(".tools-table").forEach((table) => {
        const empty = !table.querySelector("tbody tr:not([hidden])");
        table.hidden = empty;
        if (table.previousElementSibling) table.previousElementSibling.hidden = empty;
      });
      status.textContent = words.length ? `${shown} of ${rows.length} tools` : "";
    });
  }
})();
