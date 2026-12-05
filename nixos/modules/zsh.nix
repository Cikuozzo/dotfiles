# zsh.nix

{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    # Suggerimenti e colorazione dei comandi
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    # Cronologia
    histSize = 10000;

    shellAliases = {
      ll = "ls -lah";
    };

    ohMyZsh = {
      enable = true;
      theme = "re5et";
      plugins = [
        "git"
        "sudo"
        "history"
        "colored-man-pages"
      ];
    };
  };

  # Zsh come shell predefinita dell'utente
  users.users.rocco.shell = pkgs.zsh;
}
