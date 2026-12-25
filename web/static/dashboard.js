// Scorecard rows open the metric's detail page; filter drop-downs apply as soon as they change.
document.querySelectorAll('.clickable-row').forEach((row) => {
  row.addEventListener('click', (event) => {
    if (!event.target.closest('a')) {
      window.location = row.dataset.href;
    }
  });
});

document.querySelectorAll('select[data-autosubmit]').forEach((select) => {
  select.addEventListener('change', () => select.form.submit());
});

// Sortable columns: click a header to sort its domain, click again to reverse.
document.querySelectorAll('th.sortable').forEach((header) => {
  header.addEventListener('click', () => {
    const table = header.closest('table');
    const key = `sort${header.dataset.sortKey[0].toUpperCase()}${header.dataset.sortKey.slice(1)}`;
    const numeric = header.dataset.sortType === 'number';
    const descending = header.dataset.order === 'asc';
    table.querySelectorAll('th.sortable').forEach((th) => delete th.dataset.order);
    header.dataset.order = descending ? 'desc' : 'asc';

    table.querySelectorAll('tbody').forEach((body) => {
      const rows = [...body.querySelectorAll('.clickable-row')];
      rows.sort((a, b) => {
        const [x, y] = [a.dataset[key], b.dataset[key]];
        const order = numeric ? Number(x) - Number(y) : x.localeCompare(y);
        return descending ? -order : order;
      });
      rows.forEach((row) => body.appendChild(row));
    });
  });
});

// Keep the tag panel open or closed across page loads.
const tagPanel = document.getElementById('tag-panel');
if (tagPanel) {
  if (localStorage.getItem('tags_open') === '1') {
    tagPanel.classList.add('show');
  }
  tagPanel.addEventListener('shown.bs.collapse', () => localStorage.setItem('tags_open', '1'));
  tagPanel.addEventListener('hidden.bs.collapse', () => localStorage.setItem('tags_open', '0'));
}
