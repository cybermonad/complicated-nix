{...}: {
  services.xserver.videoDrivers = ["nvidia"];

  hardware = {
    nvidia = {
      powerManagement = {
        enable = false;
        finegrained = false;
      };

      modesetting.enable = true;
      open = false;
      nvidiaSettings = true;
      branch = "legacy_580";
    };

    graphics = {
      enable = true;
      enable32Bit = true;
    };
  };
}
