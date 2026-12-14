// Loaded blocking in <head> so the theme is set before the first paint.
// Uses the saved choice if any, otherwise the system preference.
(() => {
  const root = document.documentElement;

  let theme;
  try {
    theme = localStorage.getItem("theme");
  } catch {}
  if (theme !== "light" && theme !== "dark") {
    theme = matchMedia("(prefers-color-scheme: light)").matches ? "light" : "dark";
  }
  root.dataset.theme = theme;

  document.addEventListener("DOMContentLoaded", () => {
    const toggle = document.querySelector(".theme-toggle");
    if (!toggle) return;
    const sync = () => toggle.setAttribute("aria-pressed", String(root.dataset.theme === "dark"));
    sync();
    toggle.addEventListener("click", () => {
      root.dataset.theme = root.dataset.theme === "dark" ? "light" : "dark";
      try {
        localStorage.setItem("theme", root.dataset.theme);
      } catch {}
      sync();
    });
  });
})();
