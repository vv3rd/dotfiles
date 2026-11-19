{ stdenv
, lib
, autoPatchelfHook
}:

stdenv.mkDerivation {
  pname = "uwg";
  version = "1.0.0";

  src = fetchTarball {
    url = "https://download.uid.ui.com/?app=UID-WIREGUARD-LINUX-AMD64-TAR";
    sha256 = "044v3fgxbd5c8m1jwyfa69iia23bhapy6js2h28z3fj6nmzywnzq";
  };

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  buildInputs = [
  ];

  installPhase = ''
    runHook preInstall
    install -Dm755 uid_wg uwg uwg-quick -t "$out/bin"
    runHook postInstall
  '';

  meta = with lib; {
    homepage = "https://raison.ui.com/portal/download/linux/vpn-wireguard";
    description = "UID Adaprive VPN";
    platforms = platforms.linux;
  };
}

