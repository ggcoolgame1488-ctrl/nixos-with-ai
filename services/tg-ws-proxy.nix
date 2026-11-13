{ config, pkgs, ... }:

let
  pythonEnv = pkgs.python3.withPackages (ps: with ps; [
    websockets
    requests
    cryptography
    httpx
    h2
    pyaes
    colorlog
  ]);
in
{
  systemd.services.tg-ws-proxy = {
    description = "Telegram WebSocket Proxy";
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];

    environment.PYTHONPATH = "/opt/tg-ws-proxy";

    serviceConfig = {
      ExecStart = "${pythonEnv}/bin/python /opt/tg-ws-proxy/proxy/tg_ws_proxy.py --port 1080";
      Restart = "always";
      RestartSec = 3;
      User = "ilusha";
      WorkingDirectory = "/opt/tg-ws-proxy";
    };
  };
}
