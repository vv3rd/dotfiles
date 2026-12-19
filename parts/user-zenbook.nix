{ self, inputs, ... }:
{
  include.nixos.${inputs.personal.host}.module =
    {
      pkgs,
      lib,
      user,
      ...
    }:
    {
      imports = with self.nixosModules; [ home-cleanup ];

      # Define a user account. Don't forget to set a password with ‘passwd’.
      users.users.${user} = {
        isNormalUser = true;
        extraGroups = [
          "networkmanager"
          "wheel"
          "docker"
        ];
        shell = pkgs.zsh;
      };
    };

  flake.nixosModules.home-cleanup = { ... }: {
    environment.sessionVariables = {
      XCOMPOSECACHE = "$HOME/.cache/compose-cache";
      GTK2_RC_FILES = "$HOME/.config/gtk-2.0/gtkrc-2.0";
      GRADLE_USER_HOME = "$XDG_DATA_HOME/gradle";
      KUBECONFIG = "$XDG_CONFIG_HOME/kube/config";
      KUBECACHEDIR = "$XDG_CACHE_HOME/kube";
      CARGO_HOME = "$XDG_DATA_HOME/cargo";
      NPM_CONFIG_USERCONFIG = "$XDG_CONFIG_HOME/npm/npmrc";
      DOCKER_CONFIG = "$XDG_CONFIG_HOME/docker";
    };
  };
}
