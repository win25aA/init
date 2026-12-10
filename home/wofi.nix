# Минималистичный лаунчер Wofi для Sway, цвета подставляет Matugen.
{ ... }:

{
  xdg.configFile."wofi/config".text = ''
    show=drun
    location=center
    width=520
    height=480
    columns=1
    matching=fuzzy
    insensitive=true
    allow_images=true
    hide_scroll=true
    no_actions=true
    prompt=Поиск приложений
    term=kitty
  '';

  xdg.configFile."wofi/style.css".text = ''
    @import url("matugen.css");

    * {
      font-family: "JetBrainsMono Nerd Font", monospace;
      font-size: 14px;
    }

    window {
      background-color: @wofi_background;
      color: @wofi_foreground;
      border: 1px solid @wofi_outline;
      border-radius: 12px;
    }

    #outer-box {
      padding: 12px;
      background-color: transparent;
    }

    #inner-box,
    #scroll {
      background-color: transparent;
      border: none;
    }

    #input {
      margin: 0 0 10px;
      padding: 10px 12px;
      color: @wofi_foreground;
      background-color: @wofi_surface;
      border: 1px solid @wofi_outline;
      border-radius: 8px;
      box-shadow: none;
    }

    #input:focus {
      border-color: @wofi_primary;
    }

    #scroll {
      margin: 0;
    }

    #entry {
      min-height: 40px;
      padding: 4px 10px;
      color: @wofi_foreground;
      background-color: transparent;
      border: 1px solid transparent;
      border-radius: 7px;
    }

    #entry:selected {
      color: @wofi_on_primary;
      background-color: @wofi_primary;
      border-color: @wofi_primary;
      outline: none;
    }

    #text {
      margin: 0 4px;
      color: inherit;
    }

    #img {
      margin-right: 10px;
    }

    #entry:drop(active) {
      background-color: @wofi_surface;
    }
  '';
}
