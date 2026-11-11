{ config, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # --- Базовые утилиты ---
    vim
    wget
    curl
    git
    micro
    efibootmgr

    # --- Терминал и оболочка ---
    fish
    starship
    kitty
    alacritty
    eza
    bat
    btop
    fastfetch
    unimatrix

    # --- Сеть и безопасность ---
    openssh
    sshpass
    sing-box
    libsecret
    libcap
    nftables
    iproute2
    procps

    # --- Файловые системы ---
    ntfs3g
    exfatprogs

    # --- Мультимедиа ---
    ffmpeg
    wl-clipboard
    xwayland-satellite

    # --- Запись экрана ---
    grim
    slurp
    hyprpicker
    bc
    jq
    xdg-utils
    wl-screenrec
    gpu-screen-recorder
    mpv
    swappy
    imagemagick
    zbar

    # --- OCR и перевод ---
    (tesseract.override {
      enableLanguages = [ "eng" "rus" ];
    })
    translate-shell

    # --- Системные утилиты ---
    noctalia
    steam-run
    libsecret

    # --- Системные библиотеки ---
    glib
    gsettings-desktop-schemas

    # --- Python окружение ---
    (python3.withPackages (ps: with ps; [
      pydantic
      aiofiles
      aiohttp
      aiohttp-socks
    ]))
  ];

  # --- Шрифты ---
  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
    noto-fonts-color-emoji
  ];
}
