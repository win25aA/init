# Hyprland: подключение Lua-файлов и настройки мониторов/NVIDIA этого ПК.
# Сами настройки: settings.lua, сочетания клавиш: binds.lua, анимации: animations.lua.
{ config, lib, ... }:

lib.mkMerge [
  # Hyprland
  (
    let
      # Настройки мониторов и NVIDIA этого ПК.
      hardwareLua = ''
        hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "1" })

        hl.monitor({ output = "DVI-D-1", mode = "1440x900@74.98", position = "1024x0", scale = "1" })
        hl.monitor({ output = "HDMI-A-1", mode = "1024x768@70.07", position = "0x355", scale = "1" })
        ${lib.concatMapStrings (ws: ''hl.workspace_rule({ workspace = "${toString ws}", monitor = "DVI-D-1" })
        '') [ 1 2 3 4 5 ]}
        ${lib.concatMapStrings (ws: ''hl.workspace_rule({ workspace = "${toString ws}", monitor = "HDMI-A-1" })
        '') [ 6 7 8 9 10 ]}

        -- NVIDIA
        hl.env("LIBVA_DRIVER_NAME", "nvidia")
        hl.env("GBM_BACKEND", "nvidia-drm")
        hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
        hl.env("NVD_BACKEND", "direct")
        hl.env("WLR_NO_HARDWARE_CURSORS", "1")
      '';
    in
    {
      wayland.windowManager.hyprland = {
        enable = true;
        systemd.enable = true;
        xwayland.enable = true;
        package = null;
        portalPackage = null;

        configType = "lua";

        extraLuaFiles.hardware = {
          content = hardwareLua;
          autoLoad = false;
        };

        extraLuaFiles.settings = {
          content = ./settings.lua;
          autoLoad = false;
        };

        extraLuaFiles.animations = {
          content = ./animations.lua;
          autoLoad = false;
        };

        extraConfig = ''
          local ok, err = pcall(function()
            local theme = require("noctalia")
            if type(theme) == "table" and type(theme.apply_theme) == "function" then
              theme.apply_theme()
            end
          end)
          if not ok then
            print("Noctalia theme: " .. tostring(err))
          end

          require("hardware")
          require("settings")
          require("animations")
        '';
      };

      home.activation.ensureNoctaliaLua = config.lib.dag.entryAfter [ "writeBoundary" ] ''
        hypr_dir=${lib.escapeShellArg "${config.xdg.configHome}/hypr"}
        mkdir -p "$hypr_dir"
        if [ ! -e "$hypr_dir/noctalia.lua" ] && [ ! -L "$hypr_dir/noctalia.lua" ]; then
          cat > "$hypr_dir/noctalia.lua" <<'LUA'
        -- Noctalia заменит этот модуль при следующей генерации цветов.
        return { apply_theme = function() end }
        LUA
        fi
      '';
    }
  )

  # Горячие клавиши
  {
    wayland.windowManager.hyprland.extraLuaFiles.binds = ./binds.lua;
  }
]
