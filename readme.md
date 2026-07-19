Scabbages NixOS configurations.

```bash
git clone git@github.com:TheScabbage/nixos.git $HOME/nixos
cd $HOME/nixos/<MACHINE_NAME>

# Flake
sudo nixos-rebuild switch --flake .

# Standard config
sudo nixos-rebuild switch -I nixos-config=$HOME/nixos/MACHINE_NAME_HERE/configuration.nix
```
