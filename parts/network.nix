{ inputs, ... }:
{
  include.nixos.${inputs.personal.host}.module =
    { pkgs, host, ... }:
    {
      # essentials
      networking.hostName = host; # Define your hostname.

      # Enable networking
      networking.networkmanager = {
        enable = true;
        plugins = with pkgs; [
          networkmanager-openvpn
        ];
      };

      programs.nm-applet = {
        enable = true;
        indicator = false;
      };

      # for development purposes
      networking.firewall.allowedTCPPorts = [ 8080 ];
      networking.firewall.enable = false;
    };
}
