{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    zapret
    ipset
    gawk
  ];

  # Создаем симлинки, чтобы скрипты из /etc/nixos/zapret-installer работали как /opt/zapret.installer
  systemd.tmpfiles.rules = [
    "L+ /opt/zapret.installer - - - - /etc/nixos/zapret-installer"
    "L+ /opt/zapret.installer/files/nfqws - - - - ${pkgs.zapret}/bin/nfqws"
    "L+ /opt/zapret.installer/files/tpws - - - - ${pkgs.zapret}/bin/tpws"
  ];

  # Делаем файлы конфига доступными в /etc/zapret (обрати внимание на ../)
  environment.etc."zapret".source = ../zapret-installer/files;

  systemd.services.zapret = {
    description = "Zapret DPI bypass service (from old working config)";
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];

    path = with pkgs; [
      zapret iptables nftables ipset gawk coreutils gnugrep iproute2 procps bash which
    ];

    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      WorkingDirectory = "/opt/zapret.installer/files";
      ExecStart = "${pkgs.bash}/bin/bash /opt/zapret.installer/files/service.sh start";
      ExecStop = "${pkgs.bash}/bin/bash /opt/zapret.installer/files/service.sh stop";
    };
  };
}
