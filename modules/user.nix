{ config, pkgs, ... }:

{
  # --- Пользователь ---
  users.users."ilusha" = {
    isNormalUser = true;
    description = "Ilusha";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
  };

  # Все настройки пользователя (fish, алиасы, пакеты) теперь в Home Manager
}
