{ config, pkgs, ... }:

{
  # Принудительно используем надёжные DNS, чтобы провайдер не подменял адреса
  networking.nameservers = [ "1.1.1.1" "8.8.8.8" ];
  
  # Включаем systemd-resolved для лучшего кэширования DNS
  services.resolved = {
    enable = true;
    fallbackDns = [ "1.1.1.1" "8.8.8.8" ];
  };
}
