{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations."capri" = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      ./_configuration.nix
      ./_hardware-configuration

      enableFlakesCommands
      audio
      kanata
      gnome
      inheritSpecialArgs
      bootloader
      userLain
      networking

      inputs.hjem.nixosModules.default
    ];
  };
}
