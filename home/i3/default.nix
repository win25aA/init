# i3 — отдельная X11-сессия; настройки Sway остаются в соседнем модуле.
{ ... }:

{
  imports = [
    ./settings.nix
    ./binds.nix
    ./appearance.nix
  ];
}
