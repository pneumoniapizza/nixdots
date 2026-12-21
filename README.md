# nixdots

My NixOS + Home Manager config, as a flake.

![nixos](./assets/nixos.png)

## Setup

| | |
|---|---|
| Host | `zeus` (Intel iGPU + NVIDIA, PRIME offload) |
| Channel | nixos-unstable |
| Compositor | niri |
| Bar | waybar (floating, top) |
| Launcher | fuzzel (app launcher, clipboard, power menu, wallpaper picker) |
| Notifications | dunst |
| OSD / lock | swayosd, swaylock + swayidle |
| Colors | pastel, generated from the wallpaper by matugen (`home/desktop/matugen`) |
| Font | Maple Mono NF (`home/fonts`) |
| Terminal | kitty |
| Shell/CLI | fish, starship, atuin, fzf, zoxide, yazi, tmux |
| Editor | Neovim (`vim.pack`, config symlinked live from this repo) |
| VCS | git, jujutsu |

## Layout

```
flake.nix        inputs + nixosConfigurations.zeus + homeConfigurations.daksh
hosts/zeus/      machine config and hardware-configuration.nix
modules/         NixOS modules (boot, graphics, gaming, services, ...)
home/            Home Manager config
  desktop/       niri, waybar, fuzzel, dunst, swayosd, swaylock, GTK/Qt, matugen (config.toml + templates), browsers (stock, no custom CSS), wallpaper
  editors/       neovim (active), emacs, helix (disabled)
  terminal/      fish, foot, kitty, tmux, yazi
assets/          screenshots
```

## Colors

```sh
matugen image ~/Pictures/wallpapers/x.png -m dark -t scheme-tonal-spot
```

`Mod+W` (wallpaper-picker) runs this for you. Edit `home/desktop/matugen/templates/*`
to change what an app gets.

## Usage

The repo is expected at `~/dotfiles`; that path is set once in `flake.nix`
(`dotfiles`) and reused by `nh` and the live-edit symlinks.

```sh
nh os switch        # rebuild the system
nh home switch      # rebuild Home Manager
nix fmt             # format everything with alejandra
nix develop         # shell with nixd, alejandra, statix, deadnix
```

Fresh install: put `hardware-configuration.nix` for the new machine under
`hosts/<name>/`, add a `nixosConfigurations.<name>` entry, then
`sudo nixos-rebuild switch --flake .#<name>`.

## Disko

```sh
sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount ./disko.nix
```
