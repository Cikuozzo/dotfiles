# nix.nix

{ ... }:

{
  nix.settings = {
    # Abilita i comandi `nix ...` e i flake
    experimental-features = [ "nix-command" "flakes" ];

    # Deduplica i file identici nello store (hard link) a ogni build
    auto-optimise-store = true;
  };

  # Garbage collector automatico: ogni settimana elimina le generazioni
  # più vecchie di 14 giorni e libera lo spazio in /nix/store
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
    persistent = true; # se il PC era spento, recupera la pulizia al riavvio
  };
}
