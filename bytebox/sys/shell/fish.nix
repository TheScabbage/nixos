{ config, pkgs, ... }:
{
  programs.fish.enable = true;

  # Shell aliases
  programs.fish.shellAliases = {
    l = "eza -alh";
    lg = "lazygit";
    cfg = "pushd . && cd $HOME/.config/nixos/bytebox/ && nvim ./configuration.nix && popd";
    #nbs = "sudo nixos-rebuild switch -I nixos-config=$HOME/.config/nixos/bytebox/configuration.nix";
    nbs = "pushd . && cd $HOME/.config/nixos/bytebox/ && sudo nixos-rebuild switch --flake . && popd";
    nuf = "pushd . && cd $HOME/.config/nixos/bytebox/ && nix flake update && popd";
    ndg = "sudo nix-collect-garbage --delete-older-than 7d";
    try = "nix-shell -p ";
    search = "nix search nixpkgs ";
    v   = "nvim";
    vw  = "neovide . &";
    sd  = "pwd > ~/.local/share/jumpdir";
    jd  = "cd $(cat ~/.local/share/jumpdir)";
    clone = "git clone --recursive ";
    glf = "git ls-files | fzf --preview 'git log --oneline -- {}' | xargs -I{} git log -p -- {}";
    oc  = "find . | entr -r ";
    ns  = "nix-shell ";
    nsp = "nix-shell --pure ";
    vid = "neovide";
    udot = "pushd ~/dotfiles && stow . && popd && echo \"Dotfiles updated.\" || echo \"Failed to update dotfiles.\"";
    fcd = "cd $(fzf --walker=dir,follow,hidden)";
    cr  = "clear";
    ct  = "pushd .; set claude_dir /tmp/claude_(date +%s); mkdir $claude_dir; cd $claude_dir; claude; popd;";
    sc  = "~/projects/slopcode/zig-out/bin/slopcode";
    st  = "pushd .; set slop_dir /tmp/slopcode_(date +%s); mkdir $slop_dir; cd $slop_dir; ~/projects/slopcode/zig-out/bin/slopcode; popd;";
    mtm = "~/.config/tmux/startup.sh";
    tma = "tmux attach";
    ndkb = "~/Android/Sdk/ndk/ndk-build";
    xo = "xdg-open ";
    tr = "trash";
    u = "cd ..";
    "..." = "cd ../..";
    "...." = "cd ../../..";
    "....." = "cd ../../../..";
    b = "cd -";
    yz = "yazi";
    mkzigexe = "~/.config/fish/create_zig_exe.sh";
    cal = "calcurse";
    jot = "~/projects/jot/zig-out/bin/jot";
    fg = "git ls-files | fzf --preview 'git log --oneline -- {}' | xargs -I{} git log -p -- {}";
  };
}
