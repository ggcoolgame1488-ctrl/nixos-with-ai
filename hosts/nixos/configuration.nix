{ config, pkgs, ... }:

{
  imports = [
    # Аппаратная конфигурация (автогенерируемая)
    ./hardware-configuration.nix
    
    # Системные модули
    ../../modules/core.nix
    ../../modules/desktop.nix
    ../../modules/hardware.nix
    ../../modules/user.nix
    
    # Пакеты системы
    ../../packages/system-packages.nix
    
    # Сервисы
    ../../services/tg-ws-proxy.nix
    ../../services/noctalia-processes.nix
    ../../services/greeter.nix
  ];

  # ВАЖНО: Версия должна совпадать с изначальной установкой системы
  system.stateVersion = "26.05";
}
