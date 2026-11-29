{ pkgs, ... }:

let
  check-downloads = pkgs.writeShellApplication {
    name = "check-downloads";
    runtimeInputs = [
      pkgs.libnotify
      pkgs.coreutils
      pkgs.findutils
    ];
    text = ''
      dir="''${1:-$HOME/Downloads}"
      count=$(find "$dir" -mindepth 1 -maxdepth 1 | wc -l)

      if [ "$count" -gt 0 ]; then
        notify-send -u normal "Downloads not empty" "$count item(s) in $dir"
      fi
    '';
  };
in
{
  environment.systemPackages = [ check-downloads ];

  systemd.user.services.check-downloads = {
    description = "Notify if Downloads folder is not empty";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${check-downloads}/bin/check-downloads";
    };
  };

  systemd.user.timers.check-downloads = {
    description = "Periodic Downloads folder check";
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnBootSec = "5min";
      OnUnitActiveSec = "1h";
    };
  };
}
