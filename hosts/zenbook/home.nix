{
  pkgs,
  config,
  ...
}:
{
  imports = [
    ../../modules/terminal.nix
    ../../modules/helix.nix
  ];

  home.packages = with pkgs; [
    telegram-desktop
    yt-dlp
    youtube-tui

    krita
    obs-studio
    thunderbird
    jira-cli-go

    # required to create video screen capture
    ffmpeg_6-full
    slop

    (prismlauncher.override { jdks = [jdk25]; })
  ];

  xdg = {
    enable = true;
  };

  gtk = {
    enable = true;
    # theme = {
    #   package = pkgs.kanagawa-gtk-theme;
    #   name = "Kanagawa-BL";
    # };
    # gtk2.theme = config.gtk.theme;
    # gtk3.theme = config.gtk.theme;
    # gtk4.theme = config.gtk.theme;
    iconTheme = {
        package = pkgs.kanagawa-icon-theme;
    	name = "Kanagawa";
    };
    colorScheme = "dark";
    cursorTheme = {
      package = pkgs.vimix-cursors;
      name = "Vimix-cursors";
      size = 32;
    };
  };

  programs.imv = {
    enable = true;
  };

  # --config-dir
  programs.mpv = {
    enable = true;
    config = {
      save-position-on-quit = true;
      autofit-larger = "100%x100%";
      sub-scale = 0.4;
      sub-scale-by-window = "no";
      audio-file-auto = "fuzzy";
    };
  };

  # -C or --config-py
  programs.qutebrowser = {
    enable = true;
    settings = {
      tabs.show = "never";
      tabs.tabs_are_windows = true;
      colors.webpage.preferred_color_scheme = "dark";
      colors.webpage.darkmode.enabled = true;
    };
    keyBindings = {
      normal = {
        "d" = "nop";
        "<Ctrl-h>" = "nop";
      };
    };
  };

  programs.foot = {
    enable = true;
    server.enable = true;
    settings = {
      main = {
        font = "GeistMono Nerd Font:size=12";
      };
      scrollback = {
        lines = 20000;
      };
      colors-dark = {
        background = "2d353b";
        foreground = "d3c6aa";
        regular0 = "475258"; # black
        regular1 = "e67e80"; # red
        regular2 = "a7c080"; # green
        regular3 = "dbbc7f"; # yellow
        regular4 = "7fbbb3"; # blue
        regular5 = "d699b6"; # magenta
        regular6 = "83c092"; # cyan
        regular7 = "d3c6aa"; # white
        bright0 = "475258"; # bright black
        bright1 = "e67e80"; # bright red
        bright2 = "a7c080"; # bright green
        bright3 = "dbbc7f"; # bright yellow
        bright4 = "7fbbb3"; # bright blue
        bright5 = "d699b6"; # bright magenta
        bright6 = "83c092"; # bright cyan
        bright7 = "d3c6aa"; # bright white
      };
      key-bindings = {
        pipe-visible = ''[sh -c "f=$(mktemp) && cat - > $f && footclient $EDITOR $f; rm $f"] Alt+L'';
        pipe-command-output = ''[sh -c "f=$(mktemp) && cat - > $f && footclient $EDITOR $f; rm $f"] Alt+l'';
      };
    };
  };

  programs.alacritty = {
    enable = true;
    settings = {
      window.opacity = 1;
      font.size = 12;
      font.normal.family = "GeistMono Nerd Font";
      general.import = [
        "~/.config/alacritty/themes/everforest-dark.toml"
      ];
    };
    settings.keyboard.bindings = [
      {
        key = "N";
        mods = "Control|Shift";
        action = "SpawnNewInstance";
      }
      {
        key = "J";
        mods = "Control|Shift";
        action = "ToggleViMode";
      }
    ];
  };
}
