{ inputs, ... }:
{
  include.nixos.${inputs.personal.host}.module =
    { config, pkgs, ... }:
    {
      hardware.graphics = {
        enable = true;
      };

	  environment.systemPackages = [
    	  pkgs.nvtopPackages.intel
	  ];

      services.xserver.videoDrivers = [ "nvidia" ];

      nixpkgs.config.allowUnfree = true;
      hardware.nvidia = {
        modesetting.enable = true;
        open = false;
        branch = "legacy_580";

        prime = {
          offload.enable = true;
          offload.enableOffloadCmd = true;

          intelBusId = "PCI:0@0:2:0";
          nvidiaBusId = "PCI:2@0:0:0";
        };
      };
    };
}
