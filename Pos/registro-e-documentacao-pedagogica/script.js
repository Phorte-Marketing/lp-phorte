(function () {
  var root = document.documentElement;
  root.classList.add('js');
  var scope = document.querySelector('.rdp') || document;

  // Revelar ao rolar
  var items = scope.querySelectorAll('.reveal');
  if ('IntersectionObserver' in window) {
    var io = new IntersectionObserver(function (es) {
      es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } });
    }, { threshold: 0.12, rootMargin: '0px 0px -6% 0px' });
    items.forEach(function (el) { io.observe(el); });
  } else {
    items.forEach(function (el) { el.classList.add('in'); });
  }

  // Acordeão da matriz
  scope.querySelectorAll('.module').forEach(function (mod) {
    var head = mod.querySelector('.module-head');
    var body = mod.querySelector('.module-body');
    head.addEventListener('click', function () {
      var open = mod.classList.toggle('open');
      head.setAttribute('aria-expanded', open ? 'true' : 'false');
      body.style.maxHeight = open ? body.scrollHeight + 'px' : '0px';
    });
  });

  // Vídeos do YouTube só carregam no clique
  scope.querySelectorAll('[data-yt]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var f = document.createElement('iframe');
      f.src = 'https://www.youtube-nocookie.com/embed/' + btn.getAttribute('data-yt') + '?autoplay=1&rel=0&modestbranding=1';
      f.allow = 'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; fullscreen';
      f.allowFullscreen = true;
      f.title = btn.getAttribute('aria-label') || 'Vídeo';
      btn.innerHTML = '';
      btn.appendChild(f);
      btn.style.cursor = 'default';
    }, { once: true });
  });

  // CTA fixo: aparece depois do hero e some na seção de investimento
  var hero = scope.querySelector('.hero');
  var invest = scope.querySelector('.invest');
  var bars = [document.getElementById('stickyCta'), document.getElementById('stickyCtaM')].filter(Boolean);
  function toggleBars() {
    if (!hero || !bars.length) return;
    var y = window.scrollY || window.pageYOffset;
    var pastHero = y > hero.offsetTop + hero.offsetHeight - 120;
    var rect = invest ? invest.getBoundingClientRect() : null;
    var onInvest = rect && rect.top < window.innerHeight * 0.6 && rect.bottom > 0;
    bars.forEach(function (b) { b.classList.toggle('show', pastHero && !onInvest); });
  }
  window.addEventListener('scroll', toggleBars, { passive: true });
  toggleBars();
})();
