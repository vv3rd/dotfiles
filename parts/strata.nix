{
  inputs,
  self,
  moduleWithSystem,
  ...
}:
{
  include.nixos.${inputs.personal.host}.module = {
    imports = with self.nixosModules; [ strata ];
  };

  flake.nixosModules.strata = moduleWithSystem (
    { pkgs, self', ... }:
    let
      lib = pkgs.lib;
      strata = self'.packages.strata;
    in
    {
      environment.systemPackages = [ strata ];
      xdg.portal.enable = true;
      xdg.portal.extraPortals = [ strata.fileChooserPortal ];
      xdg.portal.config.niri."org.freedesktop.impl.portal.FileChooser" = lib.mkForce [
        "strata"
        "gnome"
      ];

      services.dbus.packages = [ strata.fileManagerService ];
    }
  );

  perSystem = { system, ... }: {
    packages.strata = inputs.strata.packages.${system}.default;
  };
}
