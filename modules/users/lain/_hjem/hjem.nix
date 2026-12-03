{
  hjem.users."lain" = let
    userHome = "/home/lain";
  in {
    impure = {
      enable = true;
      dotsDir = "${../_dotfiles}";
      dotsDirImpure = "${userHome}/Configuration/modules/user/lain/_dotfiles";
    };

    directory = "/home/lain";
  };
}
