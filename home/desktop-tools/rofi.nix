# Минималистичный лаунчер Rofi для i3: поведение здесь, цвета и оформление —
# в теме Matugen (шаблон rofi в matugen.nix).
{ ... }:

{
  xdg.configFile."rofi/config.rasi".text = ''
    configuration {
      modi: "drun";
      show-icons: false;
      font: "FreeMono 11";
      terminal: "kitty";
      prompt: "";
    }

    @theme "matugen"
  '';
}
