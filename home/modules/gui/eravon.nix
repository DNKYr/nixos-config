# ERAVON (kaptonia/eravon) — escrow trade venue. Repackages the upstream prebuilt .deb: `eravon-app`
# (GUI) and `eravon` (CLI). The GUI dlopen()s its windowing/GL/dbus libs, so
# they're put on LD_LIBRARY_PATH. Update: bump version + hash (SHA256SUMS.txt
# on the release page).
{ pkgs, ... }:
let
  eravon = pkgs.stdenv.mkDerivation rec {
    pname = "eravon";
    version = "0.1.0";

    src = pkgs.fetchurl {
      url = "https://github.com/kaptonia/eravon/releases/download/v${version}/eravon-app_${version}_amd64.deb";
      hash = "sha256-KNg8SUT28dBArvdD1CG44EnXcJw0/PtKlFR6+vBHixI=";
    };

    nativeBuildInputs = with pkgs; [
      dpkg
      autoPatchelfHook
      makeWrapper
    ];
    buildInputs = [ pkgs.stdenv.cc.cc.lib ];

    unpackPhase = "dpkg-deb -x $src .";

    installPhase = ''
      runHook preInstall
      mkdir -p $out
      cp -r usr/* $out/
      wrapProgram $out/bin/eravon-app \
        --prefix LD_LIBRARY_PATH : ${
          pkgs.lib.makeLibraryPath (
            with pkgs;
            [
              dbus
              libGL
              libxkbcommon
              wayland
              libx11
              libxcb
              libxcursor
              libxi
              libxrender
            ]
          )
        }
      runHook postInstall
    '';

    meta = {
      description = "The escrow trade venue";
      homepage = "https://github.com/kaptonia/eravon";
      license = pkgs.lib.licenses.mit;
      platforms = [ "x86_64-linux" ];
      mainProgram = "eravon-app";
    };
  };
in
{
  home.packages = [ eravon ];
}
