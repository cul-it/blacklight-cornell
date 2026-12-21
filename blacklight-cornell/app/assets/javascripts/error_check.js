window.addEventListener("error", (event) => {
    var report = document.getElementById('js_error_report');
    if (!report) return;
    var count = parseInt(report.innerHTML);
    report.innerHTML = ++count;
    // Record the message so test failures say which script broke.
    var detail = (event.message || 'unknown error') + ' (' + (event.filename || '?') + ':' + (event.lineno || '?') + ')';
    report.dataset.errors = report.dataset.errors ? report.dataset.errors + ' | ' + detail : detail;
});