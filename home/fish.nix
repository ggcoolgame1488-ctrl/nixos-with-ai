{ config, pkgs, ... }:

{
  programs.fish = {
    enable = true;

    # Инициализация Starship при старте интерактивной оболочки
    interactiveShellInit = ''
      starship init fish | source
    '';

    # Отключаем приветствие fish (чтобы не мешало fastfetch)
    functions = {
      fish_greeting = ""
        fastfetch
      ''; 
    };

    # Плагины fish (можно добавлять по необходимости)
    plugins = [
      # {
      #   name = "autopair";
      #   src = pkgs.fish-plugins.autopair;
      # }
    ];
  };
}
