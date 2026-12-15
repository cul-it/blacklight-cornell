// Advanced search "Add a row": copy the last query row, give it the next row
// number in its ids, label targets and boolean_row[n] name, and clear its query text.
// Listens on document so it works no matter when this script loads.
document.addEventListener('click', (event) => {
  if (!event.target.closest('#add-row')) return
  event.preventDefault()

  const rows = document.querySelectorAll('.query_zone .input_row')
  const lastRow = rows[rows.length - 1]
  if (!lastRow) return

  const newRow = lastRow.cloneNode(true)
  const nextNum = rows.length // rows are numbered 0..n-1, so the new row is n

  newRow.querySelectorAll('[id]').forEach((el) => { el.id = el.id.replace(/\d+/, nextNum) })
  newRow.querySelectorAll('[for]').forEach((el) => { el.htmlFor = el.htmlFor.replace(/\d+/, nextNum) })
  newRow.querySelectorAll('input[type="text"]').forEach((el) => { el.value = '' })

  // Unlike q_row[] etc., each boolean select has its own name: boolean_row[n]
  const booleanSelect = newRow.querySelector('select[id^="boolean_row"]')
  if (booleanSelect) booleanSelect.name = `boolean_row[${nextNum}]`

  lastRow.parentElement.appendChild(newRow)
})
