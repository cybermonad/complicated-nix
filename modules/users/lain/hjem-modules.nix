{moduleWithSystem, ...}: {
  flake.hjemModules."tmuxConf" = moduleWithSystem ({...}: {
    files.".config/tmux/tmux.conf".source =
      ./_dotfiles/.config/tmux/tmux.conf;
  });

  flake.hjemModules."yaziConf" = moduleWithSystem ({...}: {
    files.".config/yazi/yazi.toml".source =
      ./_dotfiles/.config/yazi/yazi.toml;
  });

  flake.hjemModules."yashConf" = moduleWithSystem ({...}: {
    files.".yashrc".source =
      ./_dotfiles/.yashrc;
  });
}
