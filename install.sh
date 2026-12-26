#!/usr/bin/env nix-shell
#!nix-shell -p vim git --run "bash ./install.sh"

set -e

git clone https://github.com/icedcoffeeee/nixos
cd nixos

host=${HOST:-$(hostname)}
mkdir -p hosts/$host
if [ ! -f hosts/$host/hardware-configuration.nix ]; then
  sudo nixos-generate-config --show-hardware-config > hosts/$host/hardware-configuration.nix
fi

vim flake.nix # add $host to hosts / change user if needed
git add flake.nix hosts/$host/hardware-configuration.nix # flakes only see tracked files
sudo nixos-rebuild switch --flake .#$host
