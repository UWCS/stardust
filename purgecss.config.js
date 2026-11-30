module.exports = {
  content: ["public/*.html", "public/**/*.html", "public/*.js", "public/**/*.js"],
  css: ["public/*.css", "public/**/*.css"],
  output: ".",
  dynamicAttributes: ["data-bs-theme", "aria-expanded", "data-bs-toggle", "data-bs-popper"],
  safelist: [/day-2/, /day-3/, /show/, "a", "dropdown", "dropdown-menu", "dropdown-item", "dropdown-toggle", "nav-item", "nav-link", "me-lg-2", "search-open", "search-results__item", "home-footer"],
};
