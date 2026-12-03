{
  moduleWithSystem,
  inputs,
  lib,
  ...
}: {
  flake.nixosModules."userLain" = let
    username = "lain";
    userHome = "/home/${username}";
    flakeDir = "${userHome}/Configuration";
    dotsDir = "${./_dotfiles}";
    xdgCfgDots = "${dotsDir}/.config/";
  in
    moduleWithSystem ({...}: {
      users.users."${username}" = {
        isNormalUser = true;
        initialPassword = "password";

        extraGroups = [
          "networkmanager"
          "wheel"
        ];
      };

      environment.variables = {
        FLAKE = lib.mkForce "${flakeDir}";
      };

      hjem.users."lain" = {
        impure = {
          enable = true;
          inherit dotsDir;
          dotsDirImpure = "${flakeDir}/modules/users/${username}/_dotfiles";
        };

        directory = "${userHome}";

        xdg.config.files = {
          "hypr/hyprland.lua".source = xdgCfgDots + "hypr/hyprland.lua";
          "ghostty/config.ghostty".source = xdgCfgDots + "ghostty/config.ghostty";
        };
      };

      hjem.extraModules = [inputs.hjem-impure.hjemModules.default];
    });
}
