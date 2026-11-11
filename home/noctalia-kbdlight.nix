{ config, pkgs, ... }:

{
  xdg.configFile."noctalia/kbdlight-sync.toml".text = ''
    [theme.templates.user.kbdlight_sync]
    input_path = "$XDG_CONFIG_HOME/noctalia/templates/kbdlight.txt"
    output_path = "$XDG_STATE_HOME/noctalia/kbdlight-sync.txt"
    post_hook = "echo '{{ colors.primary.default.hex }}' > /tmp/kbd-color.txt"
    hook_async = false
  '';

  xdg.configFile."noctalia/templates/kbdlight.txt".text = ''
    {{ colors.primary.default.hex }}
  '';
}
