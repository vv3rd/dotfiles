# nix build --impure --expr "let pkgs = import <nixpkgs> {}; in pkgs.callPackage ./default.nix {}"

# TODO: just fetching the package from npm is not enough, you need to fetch it's dependencies too

{ writeShellScriptBin, coreutils, }:
let
builderScript = writeShellScriptBin "react-devtools-builder" ''
    set -e
    unset PATH
	PATH="$coreutils/bin"
    mkdir -p "$out"
	cp -r "$src" "$out/lib"
'';
in
derivation {
    name = "react-devtools";
    system = builtins.currentSystem;
    builder = "${builderScript}/bin/react-devtools-builder";
    coreutils = coreutils;

    src = fetchTarball {
		url = "https://registry.npmjs.org/react-devtools/-/react-devtools-8.0.0.tgz";
		sha256 = "02509jfy5lsm1awqbby46d2cwrr97fi5hswdp8fipdh8bkishq2m";
    };
}
