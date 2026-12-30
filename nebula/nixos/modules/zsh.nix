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
      ls = "eza --icons --group-directories-first";
      ll = "eza -lah --icons --group-directories-first --git";
      lt = "eza --tree --level=2 --icons";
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

  # cd "intelligente"
  programs.zoxide.enable = true;

  environment.systemPackages = [ pkgs.eza ];

  # Zsh come shell predefinita dell'utente
  users.users.rocco.shell = pkgs.zsh;
}
