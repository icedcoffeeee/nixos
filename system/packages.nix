{
  inputs,
  system,
  pkgs,
  user,
  host,
  ...
}:
let
  noctalia = inputs.noctalia.packages.${system}.default;

  # a real executable (not a shell function) so `sudo nrs` / `s nrs` can find it
  nrs = pkgs.writeShellScriptBin "nrs" ''
    target=''${1:-${host}}
    if [ $# -gt 0 ]; then shift; fi
    nixos-rebuild switch --flake /home/${user}/nixos#$target "$@" |& nom
  '';
in
{
  environment.systemPackages = with pkgs; [
    # code
    bear
    bun
    clang-tools
    cmake
    gcc14
    gdb
    gnumake
    gnumeric
    go
    nodejs_24
    perl
    rustup
    typst
    uv

    (python313.withPackages (
      p: with p; [
        numpy
        matplotlib
        pyqt6
        ipython
        scipy
        sympy
      ]
    ))

    # utilities
    nrs
    android-tools
    appimage-run
    btop
    cairo
    curl
    fd
    ffmpeg
    gh
    git
    gpu-screen-recorder
    docker-compose
    hyprshade
    inetutils
    jq
    killall
    kitty
    kitty-themes
    lazydocker
    lazygit
    libsecret
    nix-output-monitor
    noctalia
    p7zip
    pandoc
    pango
    ripgrep
    scrcpy
    tack
    tree
    tree-sitter
    unzip
    usbutils
    vim
    wget
    wl-clipboard
    xdg-utils
    xmodmap
    xwayland-satellite
    zip

    # graphics
    adwaita-icon-theme
    evince
    imagemagick
    inkscape
    krita
    libreoffice
    loupe
    mangohud
    nautilus
    SDL2
  ];

  environment.variables = {
    CPLUS_INCLUDE_PATH = with pkgs.gcc14; [
      "${cc}/include/c++/${version}"
      "${cc}/include/c++/${version}/x86_64-unknown-linux-gnu"
    ];
  };
}
