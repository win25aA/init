{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

lib.mkMerge [

  {
    #kitty
    programs.kitty = {
      enable = true;
      extraConfig = ''

        include matugen-colors.conf

        font_family      FreeMono
        font_size 11.0

        cursor_shape beam
        cursor_trail 1
        remember_window_size no
        confirm_os_window_close 0
        hide_window_decorations yes
        window_border_width 0
        window_margin_width 0
        background_opacity 1.0
        background_blur 1

        shell fish

        map ctrl+c    copy_or_interrupt
        map ctrl+v    paste_from_clipboard

        map ctrl+f   launch --location=hsplit --allow-remote-control kitty +kitten search.py @active-kitty-window-id
        map kitty_mod+f   launch --location=hsplit --allow-remote-control kitty +kitten search.py @active-kitty-window-id

        map page_up    scroll_page_up
        map page_down    scroll_page_down

        tab_bar_style hidden

        # BEGIN/END_KITTY_THEME 
        # BEGIN_KITTY_THEME
        include current-theme.conf
        # END_KITTY_THEME
      '';
    };
  }

  {
    #fastfetch
    programs.fastfetch = {
      enable = true;
      settings = {
        "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";
        display = {
          separator = "  ";
          color = {
            keys = "green";
            title = "green";
            output = "green";
          };
        };
        modules = [
          "title"
          {
            type = "custom";
            format = "--------------------------";
          }
          {
            type = "os";
            key = "-";
          }
          {
            type = "kernel";
            key = "-";
          }
          {
            type = "cpu";
            key = "-";
          }
          {
            type = "gpu";
            key = "-";
          }
          {
            type = "memory";
            key = "-";
          }
          {
            type = "shell";
            key = "-";
          }
          {
            type = "terminal";
            key = "-";
          }
          {
            type = "wm";
            key = "-";
          }
          {
            type = "uptime";
            key = "-";
          }
          {
            type = "disk";
            key = "-";
          }
        ];
      };
    };
  }

  {
    #btop
    programs.btop = {
      enable = true;
      package = pkgs.btop.override { cudaSupport = true; };
      settings = {

        color_theme = "matugen";
        theme_background = false;
        truecolor = true;
        force_tty = false;
        rounded_corners = true;
        terminal_sync = true;
        vim_keys = false;
        disable_mouse = false;

        shown_boxes = "cpu mem net proc gpu0";
        disable_presets = "off";
        presets = "cpu:1:default,proc:0:default cpu:0:default,mem:0:default,net:0:default cpu:0:block,net:0:tty";
        update_ms = 1000;

        graph_symbol = "braille";
        graph_symbol_cpu = "default";
        graph_symbol_gpu = "default";
        graph_symbol_mem = "default";
        graph_symbol_net = "default";
        graph_symbol_proc = "default";

        proc_sorting = "memory";
        proc_reversed = false;
        proc_tree = false;
        proc_colors = true;
        proc_gradient = true;
        proc_per_core = false;
        proc_mem_bytes = true;
        proc_cpu_graphs = true;
        proc_info_smaps = false;
        proc_left = false;
        proc_filter_kernel = false;
        proc_follow_detailed = true;
        proc_aggregate = false;
        keep_dead_proc_usage = false;

        cpu_graph_upper = "Auto";
        cpu_graph_lower = "Auto";
        cpu_invert_lower = true;
        cpu_single_graph = false;
        cpu_bottom = false;
        show_uptime = true;
        show_cpu_watts = true;
        check_temp = true;
        cpu_sensor = "Auto";
        show_coretemp = true;
        cpu_core_map = "";
        temp_scale = "celsius";
        show_cpu_freq = true;
        freq_mode = "first";
        custom_cpu_name = "";

        mem_graphs = true;
        mem_below_net = false;
        zfs_arc_cached = true;
        show_swap = true;
        swap_disk = true;
        show_disks = true;
        only_physical = true;
        use_fstab = true;
        zfs_hide_datasets = false;
        disk_free_priv = false;
        show_io_stat = true;
        io_mode = false;
        io_graph_combined = false;
        io_graph_speeds = "";
        disks_filter = "";
        base_10_sizes = false;

        swap_upload_download = false;
        net_download = 100;
        net_upload = 100;
        net_auto = true;
        net_sync = true;
        net_iface = "";
        base_10_bitrate = "Auto";

        show_battery = true;
        selected_battery = "Auto";
        show_battery_watts = true;

        show_gpu_info = "Auto";
        nvml_measure_pcie_speeds = true;
        rsmi_measure_pcie_speeds = true;
        gpu_mirror_graph = true;
        shown_gpus = "nvidia amd intel";
        custom_gpu_name0 = "";
        custom_gpu_name1 = "";
        custom_gpu_name2 = "";
        custom_gpu_name3 = "";
        custom_gpu_name4 = "";
        custom_gpu_name5 = "";

        clock_format = "%X";
        background_update = true;
        log_level = "WARNING";
        save_config_on_exit = true;
      };
    };
  }

  {
    #fish
    programs.fish = {
      enable = true;

      shellAbbrs = {

        gd = "git diff";
        ga = "git add .";
        gc = "git commit -am";
        gl = "git log";
        gs = "git status";
        gst = "git stash";
        gsp = "git stash pop";
        gp = "git push";
        gpl = "git pull";
        gsw = "git switch";
        gsm = "git switch main";
        gb = "git branch";
        gbd = "git branch -d";
        gco = "git checkout";
        gsh = "git show";

        l = "ls";
        ll = "ls -l";
        la = "ls -a";
        lla = "ls -la";
      };

      shellAliases = {
        ls = "eza --icons --group-directories-first -1";
      };

      functions = {

        fastfetch = ''
          set -l colors ~/.config/kitty/matugen-colors.conf
          if test -r $colors
            set -l accent (string match -r --groups-only '^color2[[:space:]]+(#[[:xdigit:]]{6})' < $colors)
            if test -n "$accent"
              command fastfetch --color-keys "$accent" --color-title "$accent" --color-output "$accent" $argv
              return $status
            end
          end
          command fastfetch $argv
        '';

        fish_greeting = ''
          set_color normal
          hyfetch
        '';

        mark_prompt_start = {
          body = ''echo -en "\e]133;A\e\\"'';
          onEvent = "fish_prompt";
        };
      };

      shellInit = ''
        test -f ~/.config/fish/matugen-colors.fish; and source ~/.config/fish/matugen-colors.fish
      '';
    };

    programs.starship.enable = true;

    home.packages = [ pkgs.hyfetch ];

    home.sessionVariables = {
      NPM_CONFIG_PREFIX = "$HOME/.npm-global";
    };

    home.sessionPath = [
      "$HOME/.npm-global/bin"
      "$HOME/.local/bin"
    ];
  }
]
