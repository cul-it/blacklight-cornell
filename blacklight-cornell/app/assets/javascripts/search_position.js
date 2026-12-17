// Opening a result in a new tab skips Blacklight's click tracking, so pass its position in the
// search results to the item page (CornellCatalog#use_search_position_cookie) for Previous/Next.
['pointerdown', 'contextmenu'].forEach((eventName) => {
  document.addEventListener(eventName, (event) => {
    const link = event.target.closest('a[data-context-href]');
    if (!link) return;

    const position = encodeURIComponent(link.dataset.contextHref.split('?')[1]);
    document.cookie = `search_position=${position}; path=/; max-age=60; SameSite=Lax`;
  });
});
