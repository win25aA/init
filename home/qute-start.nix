# Стартовая страница qutebrowser (терминальный стиль).
# Сам файл — шаблон для matugen; запись в templates смотр. в matugen.nix.
{ lib, ... }:

let
  # --- настройки страницы ---
  user = "winarowk";
  host = "nix";
  # путь к картинке (PNG/SVG) или null — колонка скрыта
  image = null;

  # --- ссылки ---
  columns = [
    { name = "dev/"; links = [
      { text = "github";   url = "https://github.com"; }
    ]; }
    { name = "ai/"; links = [
      { text = "gemini";   url = "https://gemini.google.com"; }
      { text = "claude";   url = "https://claude.ai"; }
    ]; }
    { name = "media/"; links = [
      { text = "youtube";  url = "https://youtube.com"; }
      { text = "soundcloud"; url = "https://soundcloud.com"; }
    ]; }
    { name = "social/"; links = [
      { text = "gmail";    url = "https://mail.google.com"; }
      { text = "reddit";   url = "https://reddit.com"; }
    ]; }
  ];

  renderColumn = col: ''
    <div class="col">
      <div class="cat">${col.name}</div>
      ${lib.concatMapStringsSep "\n"
        (l: ''<a href="${l.url}">${l.text}</a>'')
        col.links}
    </div>
  '';
in
{
  # шаблон; matugen рендерит его в ~/.config/qutebrowser/start.html
  xdg.configFile."matugen/qute-start.html".text =
    ''
      <!DOCTYPE html>
      <html lang="en">
      <head>
        <meta charset="utf-8">
        <title>~</title>
        <style>
          :root {
            --bg: {{colors.background.default.hex}};
            --fg: {{colors.on_surface.default.hex}};
            --muted: {{colors.on_surface_variant.default.hex}};
            --primary: {{colors.primary.default.hex}};
            --secondary: {{colors.secondary.default.hex}};
            --outline: {{colors.outline_variant.default.hex}};
          }
          * { margin: 0; padding: 0; box-sizing: border-box; }
          html, body {
            height: 100%;
            overflow: hidden;
            background: var(--bg);
            color: var(--fg);
            font-family: 'JetBrains Mono', 'Iosevka', 'Fira Code', monospace;
            font-size: 15px;
          }
          .wrap {
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: clamp(3rem, 8vw, 7rem);
          }
          .art {
            max-width: 34vw;
            max-height: 60vh;
            /* адаптация картинки под палитру matugen */
            filter: grayscale(1) opacity(0.85);
          }
          .right { display: flex; flex-direction: column; gap: 2.2rem; }
          .prompt { color: var(--fg); font-size: 1.05rem; cursor: text; }
          .prompt .path { color: var(--muted); }
          .prompt .cursor {
            color: var(--primary);
            animation: blink 1.1s steps(1) infinite;
          }
          @keyframes blink { 50% { opacity: 0; } }
          #search {
            background: transparent;
            border: none;
            outline: none;
            border-bottom: 1px solid var(--outline);
            color: var(--fg);
            font: inherit;
            width: 24rem;
            max-width: 60vw;
            padding: 2px 0;
            display: none;
            caret-color: var(--primary);
          }
          #search:focus { border-bottom-color: var(--primary); }
          .cols { display: flex; gap: 3.2rem; }
          .col { display: flex; flex-direction: column; gap: 0.45rem; }
          .cat { color: var(--secondary); margin-bottom: 0.35rem; }
          a {
            color: var(--muted);
            text-decoration: none;
            transition: color 0.15s;
          }
          a:hover { color: var(--primary); }
        </style>
      </head>
      <body>
        <div class="wrap">
          ${lib.optionalString (image != null)
            "<img class=\"art\" src=\"file://${image}\">"}
          <div class="right">
            <div class="prompt" id="prompt"><span id="prompttext">&gt; ${user}@${host} <span class="path">~/</span></span><span class="cursor">_</span>
              <input id="search" type="text" autocomplete="off" spellcheck="false">
            </div>
            <div class="cols">
              ${lib.concatMapStringsSep "\n" renderColumn columns}
            </div>
          </div>
        </div>
        <script>
          const input = document.getElementById('search');
          const prompttext = document.getElementById('prompttext');
          const prompt = document.getElementById('prompt');
          function openSearch() {
            input.style.display = 'inline-block';
            input.focus();
          }
          function closeSearch() {
            input.value = ''';
            input.style.display = 'none';
            input.blur();
          }
          input.addEventListener('keydown', (e) => {
            if (e.key === 'Escape') {
              closeSearch();
            } else if (e.key === 'Enter' && input.value.trim()) {
              location.href = 'https://www.google.com/search?q=' + encodeURIComponent(input.value.trim());
            }
          });
          document.addEventListener('keydown', (e) => {
            if (e.key === '/' && document.activeElement !== input) {
              e.preventDefault();
              openSearch();
            }
          });
          prompt.addEventListener('click', openSearch);
          // автофокус поиска при открытии страницы
          if (document.hasFocus()) {
            openSearch();
          } else {
            window.addEventListener('focus', openSearch);
          }
        </script>
      </body>
      </html>
    '';
}
