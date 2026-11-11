{ config, pkgs, ... }:

{
  services.zapret = {
    enable = true;
    qnum = 200;

    # Конфиг от Flowseal для YouTube/Discord 2025
    params = [
      "--dpi-desync=fake,multisplit"
      "--dpi-desync-ttl=3"
      "--dpi-desync-autottl=2"
      "--dpi-desync-split-pos=method+2,midsld"
      "--dpi-desync-split-http-req=method+2,midsld"
      "--dpi-desync-split-tls=sniext+1,midsld"
    ];

    httpSupport = true;
    udpSupport = false;
    configureFirewall = false;
  };

  boot.kernelModules = [ "nfnetlink_queue" ];

  networking.firewall = {
    enable = true;
    extraCommands = ''
      ip46tables -t mangle -I OUTPUT -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass
      ip46tables -t mangle -I POSTROUTING -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass
    '';
  };
}
