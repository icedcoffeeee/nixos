{ ... }:
let
  aliases = {
    ga = "git add";
    gc = "git commit";
    gs = "git status";
    gd = "git diff --cached";
    ld = "lazydocker";
    gg = "lazygit";
    ll = "ls -alF";
    mk = "mkdir -p";
    ps = "ps -A|rg";
    ff = "fastfetch";
    rgf = "rg --files|rg ";
    rmf = "rm -rf ";

    ns = "nix-shell";
    nrs = "nixos-rebuild switch --flake ~/nixos --impure";
    ncg = "nix-collect-garbage -d && sudo /run/current-system/bin/switch-to-configuration boot";

    s = "sudo ";
    v = "nvim";
    vx = "cd ~/nixos/ && nvim";
    vn = "source .venv/bin/activate";
    dn = "deactivate";

    ".." = "cd ..";
    open = "xdg-open";
    cargo = "cargo blaze ";
    camset = "sudo modprobe v4l2loopback";
    cam0 = ''
      scrcpy --v4l2-sink=/dev/video0 \
      --video-source=camera --no-audio \
      --camera-id=0 -m500 --no-window
    '';
    cam1 = ''
      scrcpy --v4l2-sink=/dev/video0 \
      --video-source=camera --no-audio \
      --camera-id=1 -m500 --no-window
    '';
  };

  extra = ''
    export PATH=$PATH:/home/icedtea/.local/bin
    export PATH=$PATH:/home/icedtea/.cargo/bin
    export PATH=$PATH:/home/icedtea/.bun/bin
    export PATH=$PATH:/home/icedtea/go/bin

    function ghc() {
      repo=$1; shift 1;
      git clone "https://github.com/$repo.git" $@;
    }
  '';
in
{
  programs.bash = {
    enable = true;
    shellAliases = aliases;
    bashrcExtra = extra;
  };

  programs.zsh = {
    enable = true;
    shellAliases = aliases;
    envExtra = extra;
  };
}
