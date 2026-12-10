# Тема SDDM из папки simple-sddm-2 в корне репозитория.
{ runCommand }:

runCommand "simple-sddm-2-theme" { } ''
  # Копируем локальную тему в каталог SDDM и подключаем генерируемые Matugen цвета как пользовательскую конфигурацию.
  mkdir -p $out/share/sddm/themes/simple-sddm-2
  cp -r ${../simple-sddm-2}/* $out/share/sddm/themes/simple-sddm-2/
  ln -s /var/lib/sddm-wallpaper/colors.conf $out/share/sddm/themes/simple-sddm-2/theme.conf.user
''
