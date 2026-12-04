# GALEED (kaptonia/galeed) — contract and arbitration protocol. Repackages the upstream prebuilt .deb: `galeed-desk`
# (GUI) and `galeed` (CLI). The GUI dlopen()s its windowing/GL/dbus libs, so
# they're put on LD_LIBRARY_PATH. Update: bump version + hash (SHA256SUMS.txt
# on the release page).
{ pkgs, ... }:
let
  galeed = pkgs.stdenv.mkDerivation rec {
    pname = "galeed";
    version = "0.1.0";

    src = pkgs.fetchurl {
      url = "https://github.com/kaptonia/galeed/releases/download/v${version}/galeed-desk_${version}_amd64.deb";
      hash = "sha256-Sdrk2Wrq2IfU9PBe1/CRDU6ZcoQEPDnx4hsHTzlIKD4=";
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
      wrapProgram $out/bin/galeed-desk \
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
      description = "The contract and arbitration protocol";
      homepage = "https://github.com/kaptonia/galeed";
      license = pkgs.lib.licenses.mit;
      platforms = [ "x86_64-linux" ];
      mainProgram = "galeed-desk";
    };
  };
in
{
  home.packages = [ galeed ];
}
