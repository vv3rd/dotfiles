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
    { lib, self', ... }:
    let
      strata = self'.packages.strata;
    in
    {
      environment.systemPackages = [ strata ];
      # xdg.portal.enable = true;
      # xdg.portal.extraPortals = [ strata.fileChooserPortal ];
      # xdg.portal.config.common."org.freedesktop.impl.portal.FileChooser" = [
      #   "strata"
      #   "gnome"
      # ];

      services.dbus.packages = [ strata.fileManagerService ];

      # services.udiskie.settings = {
      #   program_options = {
      #     event_hook = [
      #       (lib.getExe strata)
      #       "--udiskie-hook"
      #       "{event}"
      #       "{id_usage}"
      #       "{device_file}"
      #       "{id_uuid}"
      #     ];
      #     password_prompt = false;
      #   };
      #   device_config = [
      #     {
      #       is_luks = true;
      #       automount = false;
      #     }
      #   ];
      # };
    }
  );

  perSystem = { system, ... }: {
    packages.strata = inputs.strata.packages.${system}.default;
  };
}
