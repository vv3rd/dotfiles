{ inputs, ... }:
{
  include.nixos.${inputs.personal.host}.module = {
    home-manager.users.${inputs.personal.name} =
      { pkgs, ... }:
      {
        home.packages =
          let
            tools = mkTools pkgs;
            mkTools =
              pkgs: with pkgs; [
                vscode-langservers-extracted
                typescript-language-server
                vtsls
                nil
                typescript-go
                prettier
                prettierd
              ];

            zed = pkgs.zed-editor.fhsWithPackages mkTools;
            kakoune = pkgs.kakoune.override {
              plugins = with pkgs.kakounePlugins; [
                kak-ansi
                kakoune-buffers
              ];
            };
          in
          [
            zed
            kakoune
            pkgs.kakoune-cr
            pkgs.kakoune-lsp
            pkgs.nixfmt
          ]
          ++ tools;
      };
  };
}
