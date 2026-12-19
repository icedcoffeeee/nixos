{ pkgs, ... }:
{
  systemd.user.services.niri-flake-polkit.enable = true;

  # fprintd across suspend: neither leaving it nor killing it alone works
  # with Noctalia's lockscreen fingerprint handling:
  #
  # - Leave it running: the USB sensor (06cb:00f9) vanishes/resets in sleep
  #   while a verification is in progress. On resume Noctalia re-arms and
  #   gets AlreadyInUse (verification wedged in fprintd), finger scans do
  #   nothing, and submitting a password blocks the lockscreen UI for 25s
  #   in a synchronous D-Bus Release that times out against the wedged
  #   daemon (seen 2026-12-19 19:54, "wl_display_dispatch_pending took
  #   25003.3ms").
  # - Kill it before sleep only: Noctalia keeps a device proxy and calls
  #   VerifyStart on resume before the fresh fprintd has exported the
  #   device, failing with UnknownMethod (Device/0 does not exist), which
  #   Noctalia does not retry (seen 2026-12-19 14:30/15:36).
  #
  # So: stop fprintd before sleep (clean daemon, no wedged verification),
  # then on resume restart it and wait until the device is enumerated.
  # systemd-sleep post hooks run before logind broadcasts
  # PrepareForSleep(false), which is what triggers Noctalia's re-arm; by
  # then VerifyStart against the fresh daemon fails with ClaimDevice
  # (not claimed), which Noctalia does retry by recreating its proxy and
  # reclaiming the device.
  environment.etc."systemd/system-sleep/fprintd" = {
    source = pkgs.writeShellScript "fprintd-sleep-hook" ''
      systemctl=${pkgs.systemd}/bin/systemctl
      busctl=${pkgs.systemd}/bin/busctl
      sleep_bin=${pkgs.coreutils}/bin/sleep

      case "$1" in
        pre)
          $systemctl stop fprintd.service || true
          ;;
        post)
          $systemctl start fprintd.service || true
          tries=0
          while [ $tries -lt 50 ]; do
            if $busctl --system call --timeout=2 \
                 net.reactivated.Fprint \
                 /net/reactivated/Fprint/Manager \
                 net.reactivated.Fprint.Manager \
                 GetDefaultDevice >/dev/null 2>&1; then
              break
            fi
            tries=$((tries + 1))
            $sleep_bin 0.2
          done
          ;;
      esac
    '';
  };
}
