{ pkgs, ... }:

let
  pythonEnv = pkgs.python314.withPackages (ps: [
    ps.flask
  ]);
  scriptDir = "/raid/data/python_things/fizjoteraz";
  script = "${scriptDir}/server.py";
in
{
  systemd.services.fizjoteraz-project = {
    description = "Fizjoteraz project";
    wantedBy = [ "multi-user.target" ];

    path = [
      pythonEnv
      pkgs.coreutils
    ];

    after = [
      "network-online.target"
      "raid-data.mount"
    ];
    wants = [ "network-online.target" ];
    requires = [ "raid-data.mount" ];

    restartTriggers = [ pythonEnv ];

    serviceConfig = {
      Type = "exec";
      User = "kali4";
      WorkingDirectory = scriptDir;
      ExecStart = "${pythonEnv}/bin/python3 ${script}";
      Environment = "PYTHONUNBUFFERED=1";
      Restart = "on-failure";
      RestartSec = 30;
    };
  };
}
