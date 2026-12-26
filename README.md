# icedcoffeeee's nixos

![screenshot](https://raw.githubusercontent.com/icedcoffeeee/nixos/main/assets/images/screenshot.png)

## main stack
- [niri compositor](https://github.com/YaLTeR/niri)
- [noctalia quickshell](https://github.com/noctalia-dev/noctalia-shell)

## steal my config
1. flash the minimal version of nixos (no desktop).
1. login and run:
    ```sh
    curl https://raw.githubusercontent.com/icedcoffeeee/nixos/main/install.sh > install.sh
    chmod +x ./install.sh
    ./install.sh
    ```
1. when vim opens, change your user and add your hostname to `hosts` in `flake.nix` (the script already generated `hosts/<hostname>/hardware-configuration.nix`).
1. wait for build (20GB build)
1. reboot!

## gaming

add this command to steam game launch settings:
```
SDL_VIDEODRIVER=x11 gamescope --backend sdl -f -- %command%
```
