{ self, inputs, ... }:
{
  include.nixos.${inputs.personal.host}.module = {
    imports = with self.nixosModules; [ steam ];
  };

  flake.nixosModules.steam = { pkgs, ... }: {
    programs.steam = {
      enable = true;
    };
    nixpkgs.config.allowUnfreePredicate =
      pkg:
      builtins.elem (pkgs.lib.getName pkg) [
        "steam"
        "steam-original"
        "steam-unwrapped"
        "steam-run"
      ];
  };
}
