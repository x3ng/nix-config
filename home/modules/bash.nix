{ config, ... }:
{
  # Keep Bash available as a fallback; integrations live in their own modules.
  #
  # NixOS 的 /etc/profile 会用 set-environment 重建 PATH/EDITOR 等变量，而交互式
  # 非登录 shell（比如 COSMIC 终端里新开的 bash）不会再读 ~/.profile，于是
  # home.sessionPath / home.sessionVariables 会被覆盖丢失。这里在 .bashrc 里补
  # 一次；hm-session-vars.sh 自带 __HM_SESS_VARS_SOURCED guard，重复执行不会叠加 PATH。
  programs.bash = {
    enable = true;
    bashrcExtra = ''
      . "${config.home.profileDirectory}/etc/profile.d/hm-session-vars.sh"
    '';
  };
}
