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
          in
          [
            zed
            pkgs.kakoune
            pkgs.kakoune-cr
            pkgs.kak-tree-sitter
            pkgs.vtsls
            # inputs.kak-lsp.packages.${system}.default
            pkgs.kakoune-lsp
            pkgs.nixfmt
          ]
          ++ tools;
      };
  };
}
