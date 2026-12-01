{...}: {
  flake.nixosModules."audio" = {...}: {
    imports = [
      ./_audio.nix
    ];
  };
}
