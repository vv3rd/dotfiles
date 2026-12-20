{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

let
  system = pkgs.stdenv.hostPlatform.system;
  session = if system == "aarch64-darwin" then "mac" else "wayland";
  zshShellAliases = {
    "gac" = "git add . && git commit";
    "fj" = "$EDITOR";
    "fji" = "$EDITOR $(git diff HEAD --diff-filter=MR --name-only --relative)";
  };
  shellAliases = {
    "ghi" = "git -c diff.external=difft log -p --ext-diff";
    "gd" = "git -c diff.external=difft diff";
    "gsw" = "git switch";
    "gsl" = "git stash list";
    "gsp" = "git stash pop";
    "gsa" = "git stash --include-untracked";
    "glgb" = "git -c diff.external=difft graph";
    "glg" = "git graph --all";
    "gin" = "git status";
    "gdi" = "git diff";
    "gbr" = "git br";
    "gbl" = "git bl";
    "gbrf" = "git br | fzf";
    "gblf" = "git bl | fzf";
    "gswr" = "git br | fzf | xargs git switch";
    "gswl" = "git bl | fzf | xargs git switch";
    "gcb" = "git branch --show-current";
    "mv" = "mv -i";
    "rm" = "rip";
    "l" = "eza -l1 --group-directories-first --icons";
    "la" = "eza -l1 --group-directories-first --icons -a";
	"ll" = "eza -lh --group-directories-first --icons";
    "ls" = "eza --color=auto";
    "j" = "just";
    "more" = "bat --plain -l help";
  }
  // ({
    mac = {
      "clip" = "pbcopy";
      "clip-out" = "pbpaste";
    };
    xorg = {
      "clip" = "${pkgs.xclip} -i -selection c";
      "clip-out" = "${pkgs.xclip} -o -selection c";
    };
    wayland = {
      "clip" = "${pkgs.wl-clipboard}/bin/wl-copy";
      "clip-out" = "${pkgs.wl-clipboard}/bin/wl-paste";
    };
  }).${session};

  envVars = {
    EDITOR = "kak";
    MANROFFOPT = "-c"; # without this man with bat pager outputs escape codes
    MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    WORDCHARS = "*?[]~=&;!#$%^(){}<>";
    DIRENV_LOG_FORMAT = ""; # silences direnv logs

    # configure zoxide zi/cdi fzf
    _ZO_FZF_OPTS="--exact --no-sort --bind=ctrl-z:ignore,btab:up,tab:down --cycle --keep-right --height=45% --info=inline --layout=reverse --tabstop=1 --exit-0 --preview='eza --group-directories-first {2..} --color=always' --preview-window=down,30%,sharp";
  };
in
{
  home.packages = with pkgs; [
    ripgrep
    rip2
    repgrep
    btop
    htop
    eza
    fzf
    jq
    just
    fd
    findup

    kubectl
    kubectx
    kubelogin
    kubelogin-oidc
    awscli2
  ];

  home.sessionVariables = envVars;

  programs.bat = {
    enable = true;
  };

  programs.atuin = {
    enable = false;
    package = inputs.unstable.legacyPackages.${system}.atuin;
    enableZshIntegration = true;
    settings = {
      update_check = false;
      style = "compact";
    };
    flags = [ "--disable-up-arrow" "--disable-ai" ];
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
    config = {
      load_dotenv = true;
    };
  };

  programs.carapace = {
    enable = false;
    enableZshIntegration = true;
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      add_newline = true;
      format = lib.concatStrings [
        "$username"
        "$hostname"
        "$directory"
        "$git_branch"
        "$git_commit"
        "$git_state"
        "$git_metrics"
        "$git_status"
        "$fill "
        "$jobs"
        "$status"
        "$kubernetes"
        "$nix_shell"
        "$time"
        "$line_break"
        "$character"
      ];
      fill = {
        symbol = "·";
      };
      time = {
        disabled = false;
        format = "[$time]($style) ";
      };
      nix_shell = {
        format = "[$symbol $state]($style)";
        impure_msg = "";
        symbol = "󱄅";
      };
    };
  };

  programs.zsh = {
    enable = true;
    shellAliases = shellAliases // zshShellAliases;
    autosuggestion.enable = true;
    dotDir = "${config.xdg.configHome}/zsh";
    initContent =
      # sh
      ''
        source ~/.zuser
        autoload -U edit-command-line
        zle -N edit-command-line
        bindkey "^E" edit-command-line
        bindkey "^[[1;5C" forward-word
        bindkey "^[[1;5D" backward-word
        bindkey '^[[F' end-of-line
        bindkey '^[[H' beginning-of-line

        ${builtins.readFile ../dotconfig/foot/zsh-integration}
      '';
    history = {
      path = "$ZDOTDIR/.zsh_history";
      ignorePatterns = [
        "rm *"
        "EOF"
      ];
      ignoreAllDups = true;
    };
  };

  programs.git = {
    enable = true;
    includes = [ { path = "./config-user"; } ];
    settings = {
      init.defaultBranch = "main";
      alias = {
        graph = "log --graph --pretty=format:'%C(bold blue)%h%C(reset)%C(auto)%d%C(reset)%C(dim white) - %ae [%ah]%C(reset) %n%C(white)%s %C(reset)%n'";
        unstage = "restore --staged";
        search = "log --patch --grep";
        hidden = "! git ls-files -v | grep '^h' | cut -c3-";
        skipped = "! git ls-files -v | grep '^S' | cut -c3-";
        bl = "branch --format='%(refname:short)'";
        br = "branch -r --format='%(refname:lstrip=3)'";
        drop = "!git reset HEAD --hard && git clean -f";
      };
    };
  };

  programs.difftastic = {
    enable = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    options = [ "--cmd cd" ];
  };

  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    shellWrapperName = "yy";
  };

  programs.broot = {
    enable = true;
    enableZshIntegration = true;
  };
}
