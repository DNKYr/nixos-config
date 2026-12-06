{ config, pkgs, ... }:
{
  imports = [
    ./gaming.nix
    ./mime.nix
    ./noctalia.nix
    ./zen-browser.nix
    ./terminal.nix
    ./android.nix
    ./spotify.nix
    ./claude-desktop.nix
    ./magpie.nix
    ./panim.nix
    # ./zikaron.nix
    ./galeed.nix
    ./eravon.nix
  ];

  # Forward Bluetooth AVRCP commands (headphone buttons) to MPRIS media players
  systemd.user.services.mpris-proxy = {
    Unit = {
      Description = "Bluetooth MPRIS proxy";
      After = [
        "network.target"
        "sound.target"
      ];
    };
    Service = {
      ExecStart = "${pkgs.bluez}/bin/mpris-proxy";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "default.target" ];
  };

  home.packages = with pkgs; [

    # Browser
    chromium
    firefox
    tor-browser

    # Communication
    discord
    telegram-desktop
    qq
    slack

    # Editors
    obsidian
    zed-editor
    code-cursor
    libreoffice

    # voice to text
    (voxtype.override { vulkanSupport = true; })

    # File Explorer
    kdePackages.dolphin
    udiskie

    # File Transfer
    localsend

    # Media Player
    foliate # E-Book
    vlc # Audio

    # Livestream
    obs-studio

    # Image Editing
    krita # painting / drawing
    gimp # general raster editing & photo retouching
    pixelorama # pixel art (sprites, tilesets, animation)

    # Video Editing
    shotcut # timeline video editor
    ffmpeg # CLI convert / trim / compress

    #Niri Dependency
    glibc
    wayland
    wayland-protocols
    libinput
    libdrm
    libxkbcommon
    pixman
    meson
    ninja
    libdisplay-info
    libliftoff
    hwdata
    seatd
    pcre2

    #Niri optional
    xwayland-satellite

    #VPN
    clash-verge-rev

    # ESP32 (UCLA Physics 4AL) — add the esp32 core via Boards Manager
    arduino-ide
    # IDE 1.8 (`arduino`) — unlike IDE 2 it lists Bluetooth /dev/rfcomm* ports
    arduino

    theclicker
  ];

  # voxtype's Quickshell OSD needs its QML tree installed. The nixpkgs package
  # only ships the binaries + default config, not the quickshell/ QML files, so
  # symlink them from the package source into $XDG_DATA_HOME/voxtype/quickshell/.
  xdg.dataFile = {
    "voxtype/quickshell/shell.qml".source = "${pkgs.voxtype.src}/quickshell/shell.qml";
    "voxtype/quickshell/OsdSurface.qml".source = "${pkgs.voxtype.src}/quickshell/OsdSurface.qml";
    "voxtype/quickshell/EnginePicker.qml".source = "${pkgs.voxtype.src}/quickshell/EnginePicker.qml";
    "voxtype/quickshell/MeetingControls.qml".source = "${pkgs.voxtype.src}/quickshell/MeetingControls.qml";
    "voxtype/quickshell/voxtype-shared/AudioBridge.qml".source = "${pkgs.voxtype.src}/quickshell/voxtype-shared/AudioBridge.qml";
    "voxtype/quickshell/voxtype-shared/qmldir".source = "${pkgs.voxtype.src}/quickshell/voxtype-shared/qmldir";
    "voxtype/quickshell/voxtype-shared/StateReader.qml".source = "${pkgs.voxtype.src}/quickshell/voxtype-shared/StateReader.qml";
    "voxtype/quickshell/voxtype-shared/Theme.qml".source = "${pkgs.voxtype.src}/quickshell/voxtype-shared/Theme.qml";
  };

}
