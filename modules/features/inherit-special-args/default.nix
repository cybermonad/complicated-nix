{
  withSystem,
  getSystem,
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules."inheritSpecialArgs" = {config, ...}: {
    _module.args = {
      inherit
        withSystem
        getSystem
        moduleWithSystem
        inputs
        ;
    };

    nixpkgs.pkgs = withSystem config.nixpkgs.hostPlatform.system (
      {pkgs, ...}: pkgs
    );
  };
}
