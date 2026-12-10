// "Select all" checkbox (SelectAllComponent) on search results and the book bag page.
// Checking it clicks every unchecked bookmark checkbox, so Blacklight's own click handler
// saves each one; unchecking it clicks every checked one. It shows as checked only when
// every bookmark checkbox on the page is checked.
// Listens on document so it works no matter when this script loads.
// Wrapped so these names don't collide with others in the concatenated bundle.
(() => {
  const bookmarkCheckboxes = () => Array.from(document.querySelectorAll('input.toggle-bookmark'))

  const updateSelectAll = () => {
    const selectAll = document.getElementById('select_all_input')
    if (selectAll) selectAll.checked = bookmarkCheckboxes().every((checkbox) => checkbox.checked)
  }

  // Keep "Select all" in sync when a single bookmark is checked or unchecked
  document.addEventListener('click', (event) => {
    if (event.target.matches('input.toggle-bookmark')) updateSelectAll()
  })

  document.addEventListener('change', (event) => {
    if (event.target.id !== 'select_all_input') return
    const selectAll = event.target.checked
    bookmarkCheckboxes()
      .filter((checkbox) => checkbox.checked !== selectAll)
      .forEach((checkbox) => checkbox.click())
  })

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', updateSelectAll)
  } else {
    updateSelectAll()
  }
})()
