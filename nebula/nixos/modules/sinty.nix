{ inputs, ... }:

{
  imports = [ inputs.singularity-desktop.nixosModules.default ];

  programs.singularity-desktop = {
    enable = false;            # al secondo rebuild metti true
    core-apps.enable = false;  # solo il file manager, niente altre app
    # greeter non abilitato: resta il tuo login manager
  };
}
