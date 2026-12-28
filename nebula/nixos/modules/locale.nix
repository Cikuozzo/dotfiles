# locale.nix

{ ... }:

{
  # Fuso orario
  time.timeZone = "Europe/Rome";

  # Lingua del sistema
  i18n.defaultLocale = "it_IT.UTF-8";

  # Formati regionali (indirizzi, valuta, numeri, date, carta, ecc.)
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "it_IT.UTF-8";
    LC_IDENTIFICATION = "it_IT.UTF-8";
    LC_MEASUREMENT = "it_IT.UTF-8";
    LC_MONETARY = "it_IT.UTF-8";
    LC_NAME = "it_IT.UTF-8";
    LC_NUMERIC = "it_IT.UTF-8";
    LC_PAPER = "it_IT.UTF-8";
    LC_TELEPHONE = "it_IT.UTF-8";
    LC_TIME = "it_IT.UTF-8";
  };

  # Layout della tastiera nella console (TTY)
  console.keyMap = "us-acentos";

  # Layout in login e sessione grafica: US internazionale con tasti muti
  environment.sessionVariables = {
    XKB_DEFAULT_LAYOUT = "us";
    XKB_DEFAULT_VARIANT = "intl";
  };
}
