{ inputs, config, ... }:

{
  imports = [
    inputs.spicetify-nix.homeManagerModules.default
    ./modules/foot.nix
    ./modules/firefox.nix
    ./modules/packages.nix
    ./modules/dotfiles.nix
    ./modules/fastfetch.nix
    ./modules/gtk.nix
    ./modules/tmux.nix
    ./modules/fish.nix
    ./modules/starship.nix
    ./modules/mimeapps.nix
    ./modules/formatter.nix
    ./modules/git.nix
    ./modules/ssh.nix
    ./modules/systemd.nix
    ./modules/services.nix
    ./modules/lazyvim.nix
    ./modules/noctalia.nix
    ./modules/niri.nix
    ./modules/yazi.nix
    ./modules/emacs.nix
    # ./modules/spicetify.nix
    # ./modules/helium.nix
    # ./modules/wordcraft.nix
    # ./modules/claude.nix
    # ./modules/deckcraft.nix
    # ./modules/gridcraft.nix
    # ./modules/chrome.nix
  ];

  home = {
    username = "irwan";
    homeDirectory = "/home/irwan";
    stateVersion = "27.05";

    file."Pictures/Wallpaper" = {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/wallpaper";
      recursive = true;
    };
  };

  programs.home-manager.enable = true;
}
