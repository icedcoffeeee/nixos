{
  lib,
  user,
  host,
  ...
}:
{
  services.openssh.enable = true;
  services.udisks2.enable = true;
  services.upower.enable = true;
  services.blueman.enable = true;
  services.tailscale.enable = true;

  services.displayManager.noctalia-greeter = {
    enable = true;
    greeter-args = "";
    settings = {
      user.default = user;
      # Fingerprint-only login at the greeter: start PAM (pam_fprintd in the
      # greetd stack) as soon as the password step appears, so a scan alone
      # logs in without pressing Enter / submitting the (empty) password
      # first. Password stays as fallback if the scan fails or times out.
      auth.auto_start_pam = true;
      auth.allow_empty_password = true;

      output.scale = 1;
      cursor.theme = "Posy_Cursor_Black";
      cursor.size = 25;
      keyboard.layout = "us";
    };
  };

  services.pipewire.enable = true;
  services.pipewire.alsa.enable = true;
  services.pipewire.pulse.enable = true;
  services.pipewire.wireplumber.extraConfig."11-bluetooth-policy" = {
    "wireplumber.settings" = {
      "bluetooth.autoswitch-to-headset-profile" = false;
    };
  };

  services.logind.settings.Login = {
    HandlePowerKey = "suspend";
    HandlePowerKeyLongPress = "poweroff";
  }
  // lib.optionalAttrs (host == "helium") {
    HandleLidSwitch = "ignore"; # close but still running
  };

  services.flatpak = {
    enable = true;
    runWithoutGui = false;
    remotes = {
      "flathub" = "https://dl.flathub.org/repo/flathub.flatpakrepo";
    };
    packages = [
      "flathub:app/org.vinegarhq.Sober//stable"
    ];
  };
}
