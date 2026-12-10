document$.subscribe(() => {
  var tables = document.querySelectorAll("article table:not([class])");
  tables.forEach((table) => {
    // A header of badges (an app's image sources) isn't column titles.
    if (table.querySelector("thead img")) return;
    new Tablesort(table);
  });
});
