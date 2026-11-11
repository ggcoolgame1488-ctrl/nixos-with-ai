{ config, pkgs, ... }:

{
  services.zapret = {
    enable = true;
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
    
    # Отключаем автоматическую настройку фаервола модулем, так как она не работает с iptables-nft
    configureFirewall = false;
  };

  # Вручную добавляем правила в iptables-nft, чтобы трафик попадал в nfqws (очередь 200)
  networking.firewall = {
    enable = true;
    extraCommands = ''
      # Перенаправляем исходящий TCP трафик (HTTP/HTTPS) в очередь 200
      ip46tables -t mangle -I POSTROUTING -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass
      
      # Перенаправляем исходящий UDP трафик (QUIC, Discord) в очередь 200
      ip46tables -t mangle -I POSTROUTING -p udp -m multiport --dports 443,50000:65535 -j NFQUEUE --queue-num 200 --queue-bypass
    '';
  };
}
