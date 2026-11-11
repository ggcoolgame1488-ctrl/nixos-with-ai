  # Принудительно используем надёжные DNS, чтобы провайдер не подменял адреса
  networking.nameservers = [ "1.1.1.1" "8.8.8.8" ];
  
  # (Опционально, но рекомендуется) Включаем systemd-resolved для лучшего кэширования
  services.resolved = {
    enable = true;
    fallbackDns = [ "1.1.1.1" "8.8.8.8" ];
  };
