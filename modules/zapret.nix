{ config, pkgs, ... }:

let
  zapretBin = "${pkgs.zapret}/bin/nfqws";
  fakeDir = "/opt/zapret/files/fake";
  hostlist = "/opt/zapret/ipset/zapret-hosts-user.txt";
in
{
  environment.systemPackages = with pkgs; [ zapret ipset gawk ];

  networking.firewall = {
    enable = true;
    extraCommands = ''
      # Очищаем старые правила, чтобы не дублировались
      ip46tables -t mangle -D OUTPUT -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass 2>/dev/null || true
      ip46tables -t mangle -D POSTROUTING -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass 2>/dev/null || true
      
      # Добавляем правила
      ip46tables -t mangle -I OUTPUT -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass
      ip46tables -t mangle -I POSTROUTING -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass
    '';
  };

  systemd.services.zapret = {
    description = "Zapret DPI bypass (nfqws native)";
    after = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];
    
    path = with pkgs; [ iptables nftables ipset ];
    
    serviceConfig = {
      ExecStart = ''
        ${zapretBin} \
          --qnum=200 \
          --hostlist=${hostlist} \
          --dpi-desync=fake,multisplit \
          --dpi-desync-ttl=3 \
          --dpi-desync-autottl=2 \
          --dpi-desync-split-pos=1 \
          --dpi-desync-fooling=ts \
          --dpi-desync-repeats=8 \
          --dpi-desync-split-seqovl=654 \
          --dpi-desync-fake-tls=${fakeDir}/tls_clienthello_www_google_com.bin \
          --dpi-desync-split-seqovl-pattern=${fakeDir}/tls_clienthello_max_ru.bin
      '';
      Restart = "always";
      RestartSec = 3;
      User = "root";
    };
  };
}
