{ config, pkgs, ... }:

{
  # Disabilita PulseAudio in favore di PipeWire
  services.pulseaudio.enable = false;

  # RealtimeKit per priorità audio a bassa latenza
  security.rtkit.enable = true;

  # PipeWire + compatibilità ALSA (anche 32-bit) e PulseAudio
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # Decommenta se ti serve supporto JACK:
    # jack.enable = true;
  };

  # EasyEffects ha bisogno di dconf per salvare le impostazioni
  programs.dconf.enable = true;

  environment.systemPackages = with pkgs; [
    easyeffects
  ];

  # Avvio automatico di EasyEffects in background al login
  systemd.user.services.easyeffects = {
    description = "EasyEffects";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "pipewire.service" "wireplumber.service" ];
    serviceConfig = {
      ExecStart = "${pkgs.easyeffects}/bin/easyeffects --gapplication-service";
      Restart = "on-failure";
    };
  };
}
