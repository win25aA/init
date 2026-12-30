{ ... }:

{
  #скрытые файлы, сортировка по размеру и свои переходы gh/gd/gp
  programs.yazi = {
    enable = true;

    settings = {
      mgr = {
        show_hidden = true;
        sort_by = "natural";
        sort_dir_first = true;
        linemode = "size";
      };
    };

    keymap.mgr.prepend_keymap = [
      {
        on = [
          "g"
          "h"
        ];
        run = "cd ~";
        desc = "Домашняя директория";
      }
      {
        on = [
          "g"
          "d"
        ];
        run = "cd ~/Downloads";
        desc = "Загрузки";
      }
      {
        on = [
          "g"
          "p"
        ];
        run = "cd ~/Pictures";
        desc = "Изображения";
      }
    ];
  };
}
