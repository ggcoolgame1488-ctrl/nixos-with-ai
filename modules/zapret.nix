{ config, pkgs, ... }:

let
  zapretBin = "${pkgs.zapret}/bin/nfqws";
  hostlist = "/opt/zapret/ipset/zapret-hosts-user.txt";
in
{
  environment.systemPackages = with pkgs; [ zapret ipset gawk ];

  networking.firewall = {
    enable = true;
    extraCommands = ''
      # Очищаем старые правила, чтобы избежать дублирования
      ip46tables -t mangle -D OUTPUT -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass 2>/dev/null || true
      ip46tables -t mangle -D POSTROUTING -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass 2>/dev/null || true
      
      # Добавляем правила для очереди 200
      ip46tables -t mangle -I OUTPUT -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass
      ip46tables -t mangle -I POSTROUTING -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass
    '';
  };

  systemd.services.zapret = {
    description = "Zapret DPI bypass (nfqws native, no external files)";
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];
    
    path = with pkgs; [ iptables nftables ipset ];
    
    serviceConfig = {
      # Используем только встроенные, безопасные параметры без внешних .bin файлов
      ExecStart = ''
        ${zapretBin} \
          --qnum=200 \
          --hostlist=${hostlist} \
          --dpi-desync=fake,disorder2 \
          --dpi-desync-ttl=1 \
          --dpi-desync-autottl=2
      '';
      Restart = "always";
      RestartSec = 3;
      User = "root";
    };
  };
}
