{ config, pkgs, ... }:

{
  services.zapret = {
    enable = true;
    qnum = 200;

    # Самые стабильные параметры на текущий момент (обходят троттлинг YouTube и блоки Discord)
    params = [
      "--dpi-desync=fake,disorder2"
      "--dpi-desync-ttl=1"
      "--dpi-desync-autottl=2"
    ];

    httpSupport = true;
    udpSupport = true;
    configureFirewall = true;
  };
}
