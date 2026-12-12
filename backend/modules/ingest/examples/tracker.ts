// Reference: the tracking script sites add with <script defer data-site="acme.com" src="https://stats.example.com/t.js">.
// Rules: tiny (< 2 KB minified), no cookies, no localStorage, never blocks the page, works with SPAs.
(() => {
  const script = document.currentScript as HTMLScriptElement | null;
  if (!script) return;
  const site = script.dataset.site;
  const endpoint = script.dataset.api ?? new URL('/api/event', script.src).toString();
  if (!site) return;

  const isExcluded = () =>
    /^localhost$|^127\.|^0\.0\.0\.0$/.test(location.hostname) ||
    localStorage.getItem('analytics_ignore') === 'true' || // set by "Exclude my visits" on the dashboard
    (navigator as Navigator & { webdriver?: boolean }).webdriver === true;

  let lastPath: string | undefined;

  function send(name: string, props?: Record<string, string | number | boolean>) {
    if (isExcluded()) return;
    const body = JSON.stringify({
      site,
      name,
      url: location.href,
      referrer: document.referrer || null,
      width: window.innerWidth,
      props,
    });
    // sendBeacon survives page unloads; fetch with keepalive is the fallback.
    if (!navigator.sendBeacon?.(endpoint, new Blob([body], { type: 'text/plain' }))) {
      void fetch(endpoint, { method: 'POST', body, keepalive: true, headers: { 'Content-Type': 'text/plain' } }).catch(() => undefined);
    }
  }

  function pageview() {
    const path = location.pathname + location.search;
    if (path === lastPath) return; // hash changes and replaceState with the same URL are not new pages
    lastPath = path;
    send('pageview');
  }

  // Single-page apps change the URL without loading a page.
  const pushState = history.pushState;
  history.pushState = function (...args: Parameters<History['pushState']>) {
    pushState.apply(this, args);
    pageview();
  };
  addEventListener('popstate', pageview);

  // Custom events: window.analytics('Signup', { plan: 'pro' })
  (window as unknown as { analytics: typeof send }).analytics = send;

  // A prerendered page the person never opens must not count.
  if ((document as Document & { prerendering?: boolean }).prerendering) {
    document.addEventListener('prerenderingchange', pageview, { once: true });
  } else {
    pageview();
  }
})();
