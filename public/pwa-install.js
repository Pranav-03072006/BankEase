(function () {
  if (typeof window === 'undefined') return;

  // Register Service Worker
  if ('serviceWorker' in navigator) {
    window.addEventListener('load', function () {
      navigator.serviceWorker.register('/sw.js', { scope: '/' }).catch(function (err) {
        console.warn('[BankEase PWA] Service worker registration failed:', err);
      });
    });
  }

  var deferredPrompt = null;
  var DISMISS_KEY = 'bankease_pwa_dismissed';

  function isStandalone() {
    return (
      window.matchMedia('(display-mode: standalone)').matches ||
      window.navigator.standalone === true
    );
  }

  function removeInstallBanner() {
    var el = document.getElementById('be-pwa-install-bar');
    if (el) el.remove();
  }

  function showInstallBanner() {
    if (isStandalone() || sessionStorage.getItem(DISMISS_KEY) === '1') return;
    if (document.getElementById('be-pwa-install-bar')) return;

    var bar = document.createElement('div');
    bar.id = 'be-pwa-install-bar';
    bar.setAttribute(
      'style',
      'position:fixed;right:16px;bottom:16px;z-index:99999;display:flex;align-items:center;gap:10px;' +
        'background:#1e160c;color:#fff7ed;border:1px solid #d4a942;border-radius:14px;' +
        'padding:10px 14px;box-shadow:0 14px 30px rgba(30,22,12,0.35);font-family:Arial,sans-serif;font-size:13px;'
    );

    var label = document.createElement('span');
    label.textContent = 'Install BankEase App';
    label.setAttribute('style', 'font-weight:700;letter-spacing:0.2px;');

    var installBtn = document.createElement('button');
    installBtn.type = 'button';
    installBtn.textContent = 'Install';
    installBtn.setAttribute(
      'style',
      'background:#8b6914;color:#ffffff;border:1px solid #d4a942;border-radius:8px;padding:6px 12px;' +
        'font-weight:700;font-size:12px;cursor:pointer;'
    );
    installBtn.addEventListener('click', function () {
      if (!deferredPrompt) return;
      deferredPrompt.prompt();
      deferredPrompt.userChoice.finally(function () {
        deferredPrompt = null;
        removeInstallBanner();
      });
    });

    var closeBtn = document.createElement('button');
    closeBtn.type = 'button';
    closeBtn.setAttribute('aria-label', 'Dismiss install prompt');
    closeBtn.textContent = '×';
    closeBtn.setAttribute(
      'style',
      'background:transparent;color:#d6c3a5;border:none;font-size:18px;line-height:1;cursor:pointer;padding:0 4px;'
    );
    closeBtn.addEventListener('click', function () {
      sessionStorage.setItem(DISMISS_KEY, '1');
      removeInstallBanner();
    });

    bar.appendChild(label);
    bar.appendChild(installBtn);
    bar.appendChild(closeBtn);
    document.body.appendChild(bar);
  }

  window.addEventListener('beforeinstallprompt', function (e) {
    e.preventDefault();
    deferredPrompt = e;
    if (document.readyState === 'loading') {
      document.addEventListener('DOMContentLoaded', showInstallBanner, { once: true });
    } else {
      showInstallBanner();
    }
  });

  window.addEventListener('appinstalled', function () {
    deferredPrompt = null;
    removeInstallBanner();
  });

  function updateNetworkBanner() {
    var existing = document.getElementById('be-pwa-offline-pill');
    if (navigator.onLine) {
      if (existing) existing.remove();
      return;
    }
    if (existing || !document.body) return;
    var pill = document.createElement('div');
    pill.id = 'be-pwa-offline-pill';
    pill.textContent = 'Offline Mode — Reconnect for live banking transactions';
    pill.setAttribute(
      'style',
      'position:fixed;left:50%;bottom:16px;transform:translateX(-50%);z-index:99999;' +
        'background:#451a03;color:#fef3c7;border:1px solid #d4a942;border-radius:999px;' +
        'padding:8px 16px;font-family:Arial,sans-serif;font-size:12px;font-weight:700;'
    );
    document.body.appendChild(pill);
  }

  window.addEventListener('online', updateNetworkBanner);
  window.addEventListener('offline', updateNetworkBanner);
  window.addEventListener('DOMContentLoaded', updateNetworkBanner);
})();
