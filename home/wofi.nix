# Минималистичный лаунчер Wofi для Sway, цвета подставляет Matugen.
{ ... }:

{
  xdg.configFile."wofi/config".text = ''
    show=drun
    location=center
    width=440
    height=420
    columns=1
    matching=fuzzy
    insensitive=true
    allow_images=false
    hide_scroll=true
    no_actions=true
    prompt=
    term=kitty
  '';

  xdg.configFile."wofi/style.css".text = ''
    @import url("matugen.css");

    * {
      font-family: "JetBrainsMono Nerd Font", monospace;
      font-size: 13px;
    }

    window,
    window.background,
    #outer-box,
    #inner-box,
    #scroll {
      background-color: @wofi_background !important;
      color: @wofi_foreground;
      border: 1px solid @wofi_outline;
      border-radius: 0;
    }

    #outer-box {
      padding: 10px;
    }

    #input {
      margin: 0 0 8px;
      padding: 8px 10px;
      color: @wofi_foreground;
      background-color: @wofi_surface !important;
      border: 1px solid @wofi_outline;
      border-radius: 0;
      box-shadow: none;
    }

    #input:focus {
      border-color: @wofi_primary;
      box-shadow: none;
    }

    #input image {
      -gtk-icon-source: none;
      opacity: 0;
      min-width: 0;
      min-height: 0;
      margin: 0;
      padding: 0;
    }

    #scroll {
      margin: 0;
    }

    #entry {
      min-height: 34px;
      padding: 4px 8px;
      color: @wofi_foreground;
      background-color: transparent !important;
      border: 1px solid transparent;
      border-radius: 0;
    }

    #entry:selected {
      color: @wofi_on_primary;
      background-color: @wofi_primary !important;
      border-color: @wofi_primary;
      outline: none;
    }

    #text {
      margin: 0 4px;
      color: inherit;
    }

    #img {
      margin-right: 8px;
    }

    #entry:drop(active) {
      background-color: @wofi_surface !important;
    }
  '';
}
