{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations."navi" = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      ./_configuration.nix
      ./_nvidia-drivers-580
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
