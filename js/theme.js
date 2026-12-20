// The stored theme is "light" or "dark"; nothing stored means following the
// system. The <meta name="color-scheme"> element carries the choice and the
// stylesheet maps it to the color-scheme property.
const meta = document.querySelector('meta[name="color-scheme"]');
const buttons = document.querySelectorAll("button[data-theme-value]");

const stored = () => {
  try {
    const theme = localStorage.getItem("theme");
    return theme === "light" || theme === "dark" ? theme : "system";
  } catch {
    return "system";
  }
};

const apply = (theme) => {
  meta.content = theme === "system" ? "light dark" : theme;
  for (const button of buttons) {
    button.setAttribute("aria-pressed", String(button.dataset.themeValue === theme));
  }
};

for (const button of buttons) {
  button.addEventListener("click", () => {
    const theme = button.dataset.themeValue;
    try {
      if (theme === "system") localStorage.removeItem("theme");
      else localStorage.setItem("theme", theme);
    } catch {
      // the theme just won't persist
    }
    apply(theme);
  });
}

// Another tab changed the theme
window.addEventListener("storage", (event) => {
  if (event.key === "theme" || event.key === null) apply(stored());
});

apply(stored());
