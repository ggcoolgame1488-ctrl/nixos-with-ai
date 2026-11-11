{ config, pkgs, ... }:

{
  services.zapret = {
    enable = true;
    qnum = 200;

    # ВАРИАНТ 1: fake + split2 (самый популярный для YouTube)
    params = [
      "--dpi-desync=fake,split2"
      "--dpi-desync-ttl=3"
      "--dpi-desync-autottl=2"
      "--dpi-desync-split-pos=1"
    ];

    # Если В1 не работает, закомментируй его и раскомментируй В2 или В3:
    
    # ВАРИАНТ 2: fake + disorder + fooling (для Discord и Viber)
    # params = [
    #   "--dpi-desync=fake,disorder"
    #   "--dpi-desync-ttl=1"
    #   "--dpi-desync-autottl=2"
    #   "--dpi-desync-fooling=md5sig"
    # ];

    # ВАРИАНТ 3: syntflood (если ничего не помогает)
    # params = [
    #   "--dpi-desync=syndata"
    #   "--dpi-desync-ttl=3"
    #   "--dpi-desync-autottl=1"
    # ];

    httpSupport = true;
    udpSupport = false;
    configureFirewall = false;
  };

  networking.firewall = {
    enable = true;
    extraCommands = ''
      ip46tables -t mangle -I POSTROUTING -p tcp -m multiport --dports 80,443 -j NFQUEUE --queue-num 200 --queue-bypass
    '';
  };
}
