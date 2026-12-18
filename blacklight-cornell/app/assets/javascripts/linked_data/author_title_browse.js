// Display enhanced music metadata from Wikidata (BAMWOW!) in Author-Title Browse
// https://wiki.lyrasis.org/display/LD4P3/WP3%3A+Discovery#WP3:Discovery-BAMWOW!(BrowsingAcrossMusicWithObtainableWikidata)
function AuthorTitleBrowse() {
  const locConnector = LOCConnector();
  const bamwowHelper = BamwowHelper();
  const ldExcluder = LDExcluder();

  async function renderLinkedData() {
    let wikidata = {};
    try {
      // Skip fetching if excluded in excludeEntities.yml
      if (!ldExcluder.entityIsNotExcluded) return;

      // Query Library of Congress for localName that can be used to fetch Wikidata results
      const headingAttr = $('#author-title-heading').data('heading');
      const locQuery = parseHeadingAttr(headingAttr);
      const localName = await locConnector.getLocalName(locQuery, 'NameTitle');

      if (localName) {
        // If LOC name found for heading, query Wikidata for additional data to display
        wikidata = ldExcluder.omitExcludedProperties(await bamwowHelper.getWikidata(localName));
      }
    } catch(err) {
      console.log(err);
    } finally {
      // Either display linked data or default catalog metadata
      showDetails(wikidata);
    }
  };

  // Remove pipe value from heading attr in catalog
  function parseHeadingAttr(headingAttr) {
    return bamwowHelper.reformatHeading(headingAttr);
  };

  function showDetails(data) {
    if (bamwowHelper.canRender(data)) {
      renderWikidata(data);
      displayLinkedData();
    } else {
      displayCatalogMetadata();
    }
    displayAcknowledgement();
  };

  // when there's no wikidata or an error occurs in one of the ajax calls
  function displayCatalogMetadata() {
    $('#bio-without-ld').removeClass('d-none');
  };

  function displayLinkedData() {
    $('#bio-with-ld').removeClass('d-none');
    $('#ref-info').addClass('mt-4');
  };

  // Drop acknowledgement elements that nothing was rendered into, and only show
  // the acknowledgement container if at least one of them has content
  function displayAcknowledgement() {
    $('#wiki-acknowledge, #wiki-image-acknowledge').each(function() {
      if (!this.innerHTML.trim().length) $(this).remove();
    });
    if ($('#ld-acknowledge').children().length) {
      $('#ld-acknowledge').removeClass('d-none');
    } else {
      $('#ld-acknowledge').remove();
    }
  };

  function renderWikidata(data) {
    const fieldHtml = generateFieldHtml(data);
    $('dl#item-details').append(fieldHtml);

    const sourceLinkHtml = generateWikidataSourceLinks(data);
    $('#wiki-acknowledge').html(sourceLinkHtml);
  }

  // Generate fields
  function generateFieldHtml(data) {
    let html = '';
    if (data.codes?.length) {
      const codesArr = data.codes.map(code => `<li class='list-unstyled'>${code.catalogLabel} : ${code.code} *</li>`);
      html += (
        `<dt>Catalog numbers:</dt>
        <dd>
          <ul class='list-group'>${codesArr.join(' ')}</ul>
        </dd>`
      );
    }
    if ('createdFor' in data) {
      const { loc: createdForLoc, label: createdForLabel } = data.createdFor;
      html += (
        `<dt class="blacklight-wd-created">Created for:</dt>
        <dd loc="${createdForLoc}">${createdForLabel} *</dd>`
      );
    }

    // Don't display prop from Wikidata if we are already displaying from solr
    const rdaLabels = $('[data-rda-label]').map(function() { return $(this).data('rda-label') }).get();
    $.each(bamwowHelper.fieldMapping, function(prop, label) {
      if (prop in data && !rdaLabels.includes(label)) {
        let value = data[prop];
        if (prop === 'date') value = bamwowHelper.formatDates(value);
        if ($.isArray(value)) value = value.join(', ');
        html += `<dt>${label}:</dt><dd>${value} *</dd>`;
      }
    });

    return html;
  };

  function generateWikidataSourceLinks(data) {
    if (!('entity' in data)) return '';
    return (
      `* <a href="${data.entity}">From Wikidata<i class="fa fa-external-link" aria-hidden="true"></i></a>`
    );
  }

  return { renderLinkedData };
}

Blacklight.onLoad(function() {
  // Only load this code on Author-Title Browse entity page
  if ($('#author-title-heading').length) {
    AuthorTitleBrowse().renderLinkedData();
  }
});
