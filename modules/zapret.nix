{ config, pkgs, ... }:

{
  services.zapret = {
    enable = true;
    qnum = 200;

    # Проверенные мягкие параметры
    params = [
      "--dpi-desync=fake,disorder"
      "--dpi-desync-ttl=1"
      "--dpi-desync-autottl=2"
    ];

    httpSupport = true;
    udpSupport = false;  # Отключаем UDP, чтобы не ломать QUIC
    configureFirewall = false;
  };

  networking.firewall = {
    enable = true;
    extraCommands = ''
      # Только исходящий TCP трафик на стандартные порты
      ip46tables -t mangle -I POSTROUTING -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass
    '';
  };
}
