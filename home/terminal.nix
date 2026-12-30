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
    programs.fastfetch.enable = true;

    # three box "columns" merged side by side by the fastfetch fish function
    xdg.configFile."fastfetch/columns/system.jsonc".text = ''
      {
        "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
        "logo": { "type": "none" },
        "display": { "separator": " ", "color": { "keys": "@A@", "output": "default" } },
        "modules": [
          { "type": "custom", "format": "╭─ system ───────────────────────", "outputColor": "@A@" },
          { "type": "os", "key": "│ 󰍹 OS       ", "format": "{name} {version-id} {arch}" },
          { "type": "kernel", "key": "│ 󰒋 Kernel   " },
          { "type": "wm", "key": "│ 󱂬 WM       " },
          { "type": "shell", "key": "│ 󰆍 Shell    " },
          { "type": "packages", "key": "│ 󰏖 Packages ", "format": "{nix-system} + {nix-user} pkgs" },
          { "type": "custom", "format": "╰────────────────────────────────", "outputColor": "@A@" }
        ]
      }
    '';

    xdg.configFile."fastfetch/columns/hardware.jsonc".text = ''
      {
        "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
        "logo": { "type": "none" },
        "display": {
          "separator": " ",
          "color": { "keys": "@A@", "output": "default" },
          "percent": { "type": ["bar"] },
          "bar": {
            "width": 6,
            "border": null,
            "char": { "elapsed": "█", "total": "─" },
            "color": { "elapsed": "@A@", "total": "2;@A@" }
          }
        },
        "modules": [
          { "type": "custom", "format": "╭─ hardware ───────────────────────", "outputColor": "@A@" },
          { "type": "cpu", "key": "│ 󰻠 CPU      ", "format": "{name}" },
          { "type": "gpu", "key": "│ 󰢮 GPU      ", "format": "{name}" },
          { "type": "memory", "key": "│ 󰑭 RAM      ", "format": "{percentage-bar} {used:3}/{total:4} GiB" },
          { "type": "disk", "key": "│ 󰋊 Disk     ", "folders": "/", "format": "{size-percentage-bar} {size-used:3}/{size-total:3} GiB" },
          { "type": "custom", "format": "╰──────────────────────────────────", "outputColor": "@A@" }
        ]
      }
    '';

    xdg.configFile."fastfetch/columns/time.jsonc".text = ''
      {
        "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
        "logo": { "type": "none" },
        "display": { "separator": " ", "color": { "keys": "@A@", "output": "default" } },
        "modules": [
          { "type": "custom", "format": "╭─ time ─────────", "outputColor": "@A@" },
          { "type": "uptime", "key": "│ 󰅐 Up    ", "format": "{hours}h {minutes}m" },
          { "type": "uptime", "key": "│ 󰃰 Age   ", "format": "{days}d {hours}h" },
          { "type": "custom", "key": "│ ", "format": "● ● ● ● ● ●", "outputColor": "@A@" },
          { "type": "custom", "format": "╰────────────────", "outputColor": "@A@" }
        ]
      }
    '';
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
          set -l dir ~/.config/fastfetch/columns
          set -l accent '#dfc8ab'
          set -l mcolors ~/.config/kitty/matugen-colors.conf
          if test -r $mcolors
            set -l hex (string match -r --groups-only '^color2[[:space:]]+(#[[:xdigit:]]{6})' < $mcolors)
            if test -n "$hex"
              set accent $hex
            end
          end
          set -g r (printf '%d' 0x(string sub -s 2 -l 2 -- $accent))
          set -g g (printf '%d' 0x(string sub -s 4 -l 2 -- $accent))
          set -g b (printf '%d' 0x(string sub -s 6 -l 2 -- $accent))
          set -l tmp (mktemp -d)
          _ffprep < $dir/system.jsonc > $tmp/system.jsonc
          _ffprep < $dir/hardware.jsonc > $tmp/hardware.jsonc
          _ffprep < $dir/time.jsonc > $tmp/time.jsonc
          set -l a (command fastfetch --pipe false -c $tmp/system.jsonc)
          set -l b (command fastfetch --pipe false -c $tmp/hardware.jsonc)
          set -l c (command fastfetch --pipe false -c $tmp/time.jsonc)
          rm -rf $tmp
          set -l na (count $a)
          set -l nb (count $b)
          set -l nc (count $c)
          set -l n $na
          test $nb -gt $n; and set n $nb
          test $nc -gt $n; and set n $nc
          for i in (seq $n)
            set -l l1 ""
            set -l l2 ""
            set -l l3 ""
            test $i -le $na; and set l1 "$a[$i]"
            test $i -le $nb; and set l2 "$b[$i]"
            test $i -le $nc; and set l3 "$c[$i]"
            _ffcol "$l1" 34
            printf '  '
            _ffcol "$l2" 36
            printf '  '
            _ffcol "$l3" 18
            printf '\n'
          end
        '';

        # substitute @A@ (accent) in a fastfetch column template read from stdin
        _ffprep = ''
          read -z x
          set -l x (string split -- \n "$x")
          set -l A (string join "" $r ';' $g ';' $b)
          string replace -ra '@A@' "$A" -- $x
        '';

        # pad one fastfetch "box" column to a fixed width and close its right border
        _ffcol = ''
          set -l ln "$argv[1]"
          set -l w "$argv[2]"
          set -l plain (string replace -ra '\x1b\[[0-9;]*m' "" -- "$ln")
          if test -z "$plain"
            set -l pad (string repeat -n $w ' ')
            printf '%s' "$pad"
            return
          end
          set -l vis (string length --visible -- "$ln")
          if test $vis -lt (math $w - 1)
            set -l pad (string repeat -n (math $w - 1 - $vis) ' ')
            set ln "$ln""$pad"
          end
          set -l ch (string sub -s 1 -l 1 -- "$plain")
          set -l corner '│'
          if test "$ch" = '╭'
            set corner '╮'
          else if test "$ch" = '╰'
            set corner '╯'
          end
          printf '%s\x1b[2;38;2;%d;%d;%dm%s\x1b[0m' "$ln" $r $g $b "$corner"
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
