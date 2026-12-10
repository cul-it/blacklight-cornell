// Book covers from Google Books, looked up by OCLC number.
// Placeholders look like <div class="bookcover" id="OCLC:123" data-oclc="123">; each is
// replaced with the cover image, or removed if Google has no thumbnail.
// Google's viewapi doesn't allow cross-origin fetch(), so this loads it as a script with
// a callback (JSONP), as jQuery's $.getJSON(...&callback=?) did.
// Wrapped so these names don't collide with others in the concatenated bundle.
(() => {
  const fetchCovers = () => {
    const bibKeys = Array.from(document.querySelectorAll('.bookcover[data-oclc]'))
      .map((el) => el.dataset.oclc)
      .filter(Boolean)
      .map((oclc) => `OCLC:${oclc}`)
    if (bibKeys.length === 0) return

    const callbackName = `bookcoversCallback${Date.now()}`
    const script = document.createElement('script')
    // Remove the temporary global callback and <script> tag once the request is done,
    // as jQuery did. Runs on success, on a failed load, and on load (which fires after
    // the script runs) in case Google's response never calls the callback.
    // Running it more than once is harmless.
    const cleanUp = () => {
      delete window[callbackName]
      script.remove()
    }

    window[callbackName] = (data) => {
      cleanUp()
      insertCovers(data)
    }
    script.onload = cleanUp
    script.onerror = cleanUp
    script.src = 'https://books.google.com/books?jscmd=viewapi' +
      `&bibkeys=${encodeURIComponent(bibKeys.join(','))}&callback=${callbackName}`
    document.head.appendChild(script)
  }

  const insertCovers = (data) => {
    Object.values(data).forEach(({ bib_key: bibKey, thumbnail_url: thumbnailUrl }) => {
      const placeholder = document.getElementById(bibKey)
      if (!placeholder) return

      if (thumbnailUrl) {
        const img = document.createElement('img')
        img.className = 'bookcover img-thumbnail'
        img.alt = ''
        // Default response returns the smallest thumbnail; swap for the largest
        img.src = thumbnailUrl.replace('zoom=5', 'zoom=1')
        placeholder.replaceWith(img)
      } else {
        placeholder.remove()
      }
    })
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', fetchCovers)
  } else {
    fetchCovers()
  }
})()
