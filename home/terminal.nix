{ host, ... }:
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

    ns = "nom-shell";
    nd = "nom develop";
    ncg = "nix-collect-garbage -d && sudo /run/current-system/bin/switch-to-configuration boot |& nom";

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

    function nrs() {
      local target=''${1:-${host}};
      if [ $# -gt 0 ]; then shift; fi
      nixos-rebuild switch --flake ~/nixos#$target "$@" |& nom;
    }

    function ghc() {
      repo=$1; shift 1;
      git clone "https://github.com/$repo.git" $@;
    }


    proxy-on() {
      local url="http://192.168.49.1:8228"
      export http_proxy="$url" https_proxy="$url"
      export HTTP_PROXY="$url" HTTPS_PROXY="$url"
      export no_proxy="127.0.0.1,localhost,::1,192.168.49.1"
      export NO_PROXY="127.0.0.1,localhost,::1,192.168.49.1"

      sudo systemctl set-environment http_proxy="$url" https_proxy="$url" HTTP_PROXY="$url" HTTPS_PROXY="$url"
      sudo systemctl restart nix-daemon
      echo "Proxy ON (Shell + nix-daemon): $url"
    }

    proxy-off() {
      unset http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY no_proxy NO_PROXY

      sudo systemctl unset-environment http_proxy https_proxy HTTP_PROXY HTTPS_PROXY
      sudo systemctl restart nix-daemon
      echo "Proxy OFF (Shell + nix-daemon)"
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
    envExtra = extra ++ ''
      bindkey -M viins '^R' history-incremental-search-backward
      bindkey -M vicmd '^R' history-incremental-search-backward
    '';
  };
}
