{ config, pkgs, ... }:

{
  services.zapret = {
    enable = false;  # Временно отключаем
    qnum = 200;

    params = [
      "--dpi-desync=fake,split2"
      "--dpi-desync-ttl=3"
      "--dpi-desync-autottl=5"
      "--dpi-desync-split-pos=1"
      "--wssize=1:6"
    ];

    httpSupport = true;
    udpSupport = true;
    udpPorts = [ "443" ];
    configureFirewall = false;
  };

  # Убираем правила фаервола
  networking.firewall = {
    enable = true;
  };
}
