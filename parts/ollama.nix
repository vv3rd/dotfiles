{ inputs, ... }:
{
  # include.nixos.${inputs.personal.host}.module = {
  #   imports = with self.nixosModules; [ ollama ];
  # };

  flake.nixosModules.ollama = { pkgs, ... }: {
    services.ollama = {
      enable = true;
      # todo mv unstable chanel to _module.args.unstablePkgs
      package = inputs.unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.ollama;
    };
  };
}
