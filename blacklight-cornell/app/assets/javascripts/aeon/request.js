(function () {
  // Only run when there is an Aeon request form
  const aeonForm = document.getElementById('RequestForm');
  if (!aeonForm) return;

  /**
   * Clears the form by resetting the form fields and removing the selected items.
   * @param {Event} event - The event object.
   */
  function clearForm(event) {
    document.getElementById("RequestForm").reset();
    itemCount = document.querySelectorAll('.ItemNo').length;
    if (document.querySelectorAll('.ItemNo').length === 1) {
      document.getElementById("num-selections").textContent = '1';
    } else {
      document.getElementById("num-selections").textContent = '0';
      const selections = document.getElementById("selections");
      selections.innerHTML = '';
      selections.removeAttribute("role");
    }
  }

  /**
   * Builds the request for the selected item and appends the necessary hidden input fields to the form.
   * @param {number} _ - The index of the element in the jQuery collection.
   * @param {HTMLElement} element - The DOM element.
   * @param {boolean} multipleFlag - Whether multiple items will be submitted in the request.
   */
  function buildRequestForItem(_, element, multipleFlag) {
    let req = $(element).attr('name');  
    // if the itemdata key doesn't exist, use "iid-" prefix for items without a barcode
    if (!itemdata[req]) {
      req = `iid-${req}`;
    }
    if ($(element).is(':checked')) {
      const {
        enumeration = '',
        barcode = '',
        chron = '',
        cslocation = '',
        location = '',
        callnumber = '',
        copy = '',
        loc_code = '',
      } = itemdata[req] ?? {};

      // DACCESS-512 combine location fields but make sure they are unique, do not use code field it contains 'rmc' on kheel items 

      const fields = [
        { name: `ItemVolume`, value: `${enumeration} ${chron}` },
        { name: `Location`, value: cleanLocation(cslocation + ' ' + location + ' ' + loc_code) },
        { name: `CallNumber`, value: callnumber },
        { name: `ItemInfo1`, value: chron },
        { name: `ItemNumber`, value: barcode },
        { name: `ItemIssue`, value: copy },
        { name: `Site`, value: /kheel|ilr/i.test(cslocation + ' ' + location + ' ' + loc_code) ? 'KHEEL' : 'RMC' },
      ];
      $("#RequestForm").append(`<input type="hidden" class="dynamic-input" name="Request" value="${req}">`);
      const ext = multipleFlag ? `_${req}` : '';
      fields.forEach(field => {
        $("#RequestForm").append(`<input type="hidden" class="dynamic-input" name="${field.name}${ext}" value="${field.value}">`);
      });
    }

  }

  /**
   * Submits the form after performing necessary validations and appending hidden input fields based on the document type.
   * @param {Event} _ - The event object.
   * @returns {boolean} - Returns true if the form is successfully submitted, false otherwise.
   */
  function doSubmit(_) {
    const numSelected = $("#num-selections").text();

    if (!numSelected || numSelected == "0") {
      alert("Please select an item or items for your request.");
      return false;
    }

    // Replace newline characters - not accepted in Aeon and break routing
    $('#SpecialRequest').val($('#SpecialRequest').val().replace(/\r?\n|\r/g, ' --- '));

    if(numSelected == "1") { 
      // for a single item request, hidden input field names can NOT have that ID appended
      $('.ItemNo').each((_, element) => buildRequestForItem(_, element, false));
    } else {
      // for requests w/multiple items, hidden input field names must have '_item#' appended
      $('.ItemNo').each((_, element) => buildRequestForItem(_, element, true));
    }

    return true;
  }

  /**
   * Cleans the location fields for all items by removing duplicate words
   * may have duplicates due to the variety of ways location is stored for different items
   * @param  {string} location - original string cslocation + ' ' + location + ' ' + loc_code 
   * @returns {string} - cleaned location string
   */
  function cleanLocation(location) {
    const parts = location.split(' ');
    const newLocation = [...new Set(parts)];
    newLocationstr = newLocation.join(' ');

    // if "Rare and Manuscript Collections" is a location, then ensure 'rmc' is included so routing rules work
    // necessary for: 'sasa,rare' 'hote,rare' 'was,rare' 'ech,rare' etc.
    if (newLocationstr.includes("Rare and Manuscript Collections") && !newLocationstr.includes('rmc')) {
      newLocationstr += ' rmc';
    }
    return newLocationstr;
  }

  /**
   * Handles the click event on a checkbox.
   * Moves the item to the selected items box when a checkbox is checked or unchecked.
   * This function is bound to the checkbox click event only if there are more than 1 items that can be selected.
   * @param {Event} event - The event object.
   */
  function doClick(event) {
    const id = $(this).val();
    const {
      location,
      callnumber,
      enumeration,
      copy = ''
    } = itemdata[id] || itemdata[`iid-${id}`];

    $("#ItemNumber").val(id);
    $("#Location").val(location);
    $("#CallNumber").val(callnumber);
    $("#ItemVolume").val(enumeration);
    $("#ItemIssue").val(copy);


    if ($(this).is(":checked") && ($('.ItemNo').length > 1)) {
      const remId = `tremid${id}`;
      appendItemToSelection(id, true);

      let numSelections = $("#num-selections").text();
      $("#num-selections").text(++numSelections);

      // Bind a click event to the remove icon to give us a way to remove the item from the list
      $(`#${remId}`).click(() => {
        let numSelections = parseInt($("#num-selections").text());
        $("#num-selections").text(--numSelections);
        $(`#t${id}`).remove();
        $(`#${id}`).prop('checked', false);
        // Remove role="list" if no items are left selected
        if (selections.children.length === 0) {
          selections.removeAttribute("role");
        }
      });
    } else {
      let numSelections = $("#num-selections").text();
      $("#num-selections").text(--numSelections);
      $(`#t${id}`).remove();
      // Remove role="list" if no items are left selected
      if (selections.children.length === 0) {
        selections.removeAttribute("role");
      }
    }
  }

  /**
   * Appends the selected item to the selected items box.
   * 
   * @param {number} id - The item id.
   * @param {boolean} removable - Whether the item can be removed from the selected items box.
   */
  const appendItemToSelection = (id, removable) => {
    const {
      callnumber,
      enumeration,
      copy,
      chron = '',
    } = itemdata[id] || itemdata[`iid-${id}`];
    const copyString = copy ? `c. ${copy}` : '';
    const remId = `tremid${id}`;
    //const remSpan = removable ? `<span id='${remId}'>&nbsp;<image src='/img/cross-small.png' alt='Remove'>&nbsp;</span>` : '';
    const remBtn = removable ? `<button id='${remId}' aria-label='Remove ${callnumber} ${copyString} ${enumeration} ${chron}' class="remove-btn"><i class="fa fa-times" aria-hidden="true"></i></button>` : '';
    const itemDiv = `<div id='t${id}'> <span role="listitem">${callnumber} ${copyString} ${enumeration} ${chron} ${remBtn}</span></div>`;
    
    const selections = document.getElementById("selections");
    // Add role="list" if this is the first item
    if (selections.children.length === 0) {
      selections.setAttribute("role", "list");
    }
    selections.insertAdjacentHTML("beforeend", itemDiv);
  }

  /**
   * Sets up the click event handlers for the page 
   * and selects the item by default if there is only 1 item to select
   */
  $(document).ready(function () {
    document.querySelectorAll(".dynamic-input").forEach((el) => el.remove());
    document.getElementById("num-selections").textContent = '0';
    document.getElementById('clear').addEventListener('click', clearForm);
    document.getElementById('RequestForm').addEventListener('submit', doSubmit);
    document.querySelectorAll('.ItemNo').forEach((element) => element.addEventListener('click', doClick));

    // Give each checkbox an accessible label
    document.querySelectorAll('.ItemNo').forEach((element) => {
      const text = element.parentElement.textContent.replace(/\s+/g, ' ').trim();
      if (text) {
        element.setAttribute('aria-label', `Select ${text}`);
      }
    });

    if ($('.ItemNo').length === 1) {
      const item = $('.ItemNo').first();
      item.click().unbind('click');
      // set the checked attribute so the form reset works as expected
      item.attr('checked', 'checked'); 
      $("#num-selections").text('1');
      // Append the item to the selected items box; 'false' indicates that the item is not removable
      appendItemToSelection(item.val(), false);
      // Disable the checkbox so that it matches the non-removable behavior of the single selected item
      // accessible friendly way to disable the checkbox so user can focus on it and know it's disabled
      $('.ItemNo')
        .attr('aria-disabled', 'true').prop('tabindex', '0').attr('onclick', 'return false;').addClass('aria-disabled')
        .attr('onkeydown', "if(event.key === ' ' || event.key === 'Enter') return false;");
      document.getElementById('clearBtnSpan')?.remove();
    }
  });

  /** 
   * for the scan request form, monitor the char limit on textarea fields
   * when the character max limit is reached, show (and announce to screen readers) 
   * a warning message
   */
  function checkLength(textareaId, warningId) {
    const textarea = document.getElementById(textareaId);
    const warning = document.getElementById(warningId);
    if (textarea.value.length >= textarea.maxLength) {
      warning.style.display = 'block';
    } else {
      warning.style.display = 'none';
    }
  }

  window.clearForm = clearForm;
  window.checkLength = checkLength;
})();