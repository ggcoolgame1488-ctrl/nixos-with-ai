{ config, pkgs, ... }:

{
  # Noctalia v5 template hook для синхронизации подсветки клавиатуры
  # с текущей палитрой обоев.
  #
  # Важно:
  # - цвета здесь НЕ фиксируются;
  # - фиксируется только шаблон и команда применения цвета;
  # - сам цвет генерирует Noctalia динамически.

  xdg.configFile."noctalia/kbdlight-sync.toml".text = ''
    [theme.templates.user.kbdlight_sync]
    input_path = "$XDG_CONFIG_HOME/noctalia/templates/kbdlight.txt"
    output_path = "$XDG_STATE_HOME/noctalia/kbdlight-sync.txt"
    post_hook = "kbdlight color '{{ colors.primary.default.hex }}'"
    hook_async = false
  '';

  xdg.configFile."noctalia/templates/kbdlight.txt".text = ''
    {{ colors.primary.default.hex }}
  '';
}
