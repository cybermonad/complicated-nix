{inputs, ...}: {
  imports = [
    inputs.auto-cpufreq.nixosModules.default
    ./auto-cpufreq.nix
  ];
}
