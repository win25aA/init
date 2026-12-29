# Лаунчер Rofi: поведение и компоновка здесь, цвета — в matugen.rasi.
{ ... }:

{
  xdg.configFile."rofi/config.rasi".text = ''
    configuration {
      modes: "drun";
      show-icons: false;
      font: "FreeMono 11";
      terminal: "kitty";
      location: 0;
      fixed-num-lines: true;
      matching: "normal";
      tokenize: false;
      case-sensitive: false;
      sort: false;
      prompt: "";
      drun-display-format: "{name}";
    }

    @theme "base"
  '';

  # Базовая тема: подключает цвета Matugen и повторяет геометрию Wofi.
  xdg.configFile."rofi/base.rasi".text = ''
    @import "matugen"

    // Окно 460x440, поле ввода 52px, строка 44px.
    window {
      width: 460px;
      location: center;
      border: 1px;
      border-radius: 0px;
      padding: 9px;
    }

    mainbox {
      children: [ inputbar, listview ];
      padding: 0px;
      border: 0px;
      spacing: 0px;
    }

    inputbar {
      children: [ entry ];
      padding: 18px 10px 17px 10px;
      margin: 0px 0px 10px 0px;
      border: 1px;
      border-radius: 0px;
      spacing: 0px;
    }

    entry {
      placeholder: "";
      placeholder-color: transparent;
    }

    listview {
      columns: 1;
      lines: 8;
      fixed-height: true;
      scrollbar: false;
      spacing: 0px;
      padding: 0px 0px 6px 0px;
      border: 0px;
    }

    element {
      children: [ element-text ];
      padding: 13px 8px 14px 8px;
      border: 1px;
      border-radius: 0px;
      spacing: 0px;
    }

    element-text {
      margin: 0px 4px;
      background-color: transparent;
      text-color: inherit;
    }
  '';
}
