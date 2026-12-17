// Test-only. Injected into every page the Cucumber browser loads (see
// external_requests_stub.rb). Wraps jQuery.ajax so calls to outside services
// (Wikidata, id.loc.gov, DBpedia) get a saved response instead of going live.
// Wrapping $.ajax (not XHR) also covers the JSONP calls LOC and DBpedia use.
(function () {
  var CONFIG = __EXTERNAL_STUB_CONFIG__; // { mode, hosts, responses }
  var STORE = '__externalRequestStub';

  function isStubbed(url) {
    return typeof url === 'string' && CONFIG.hosts.some(function (host) {
      return url.indexOf(host) === 0;
    });
  }

  function keyFor(jq, opts) {
    var data = opts.data;
    if (data && typeof data !== 'string') data = jq.param(data);
    var method = (opts.type || opts.method || 'GET').toUpperCase();
    var sep = opts.url.indexOf('?') >= 0 ? '&' : '?';
    return method + ' ' + opts.url + (data ? sep + data : '');
  }

  // Saved in localStorage so it survives page loads; the Ruby After hook reads it.
  function note(kind, key, data) {
    try {
      var s = JSON.parse(localStorage.getItem(STORE) || '{}');
      if (kind === 'recorded') {
        s.recorded = s.recorded || {};
        s.recorded[key] = data;
      } else {
        s[kind] = s[kind] || [];
        if (s[kind].indexOf(key) < 0) s[kind].push(key);
      }
      localStorage.setItem(STORE, JSON.stringify(s));
    } catch (e) { /* storage unavailable */ }
  }

  function savedResponse(jq, opts, data) {
    var fake = {
      readyState: 4, status: 200, statusText: 'OK', responseJSON: data,
      getResponseHeader: function () { return null; },
      getAllResponseHeaders: function () { return ''; },
      abort: function () {}
    };
    var ctx = opts.context || opts;
    var deferred = jq.Deferred();
    setTimeout(function () {
      if (typeof opts.success === 'function') opts.success.call(ctx, data, 'success', fake);
      deferred.resolveWith(ctx, [data, 'success', fake]);
      if (typeof opts.complete === 'function') opts.complete.call(ctx, fake, 'success');
    }, 0);
    return deferred.promise(fake);
  }

  function wrap(jq) {
    if (!jq || typeof jq.ajax !== 'function' || jq.ajax.__externalStub) return;
    var original = jq.ajax;
    var wrapped = function (url, options) {
      var opts = typeof url === 'object' ? url : jq.extend({}, options, { url: url });
      if (!opts || !isStubbed(opts.url)) return original.apply(this, arguments);

      var key = keyFor(jq, opts);
      if (CONFIG.mode === 'replay' && Object.prototype.hasOwnProperty.call(CONFIG.responses, key)) {
        note('used', key);
        return savedResponse(jq, opts, CONFIG.responses[key]);
      }

      var request = original.apply(this, arguments);
      if (CONFIG.mode === 'record') {
        request.done(function (data) {
          if (data && typeof data === 'object') note('recorded', key, data);
        });
      } else {
        note('missed', key);
      }
      return request;
    };
    wrapped.__externalStub = true;
    jq.ajax = wrapped;
  }

  // jQuery isn't loaded yet when this runs, so wrap it the moment it's assigned.
  var current = window.jQuery;
  wrap(current);
  Object.defineProperty(window, 'jQuery', {
    configurable: true,
    get: function () { return current; },
    set: function (value) { wrap(value); current = value; }
  });
})();
