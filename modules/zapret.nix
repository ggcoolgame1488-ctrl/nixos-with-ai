{ config, pkgs, ... }:

{
  services.zapret = {
    enable = true;
    qnum = 200;

    params = [
      "--dpi-desync=fake,disorder2"
      "--dpi-desync-ttl=1"
      "--dpi-desync-autottl=2"
    ];

    httpSupport = true;
    udpSupport = true;
    # Порты для Discord (WebRTC) и YouTube (QUIC)
    udpPorts = [ "443" "50000:65535" ]; 
    configureFirewall = true;
  };
}
