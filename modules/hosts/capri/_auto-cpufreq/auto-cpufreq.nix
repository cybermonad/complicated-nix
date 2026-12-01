{
  programs.auto-cpufreq.enable = true;

  programs.auto-cpufreq.settings = {
    battery = {
      governor = "balanced";
      turbo = "auto";

      enable_thresholds = true;
      start_threshold = 75;
      stop_threshold = 80;
    };

    charger = {
      governor = "performance";
      turbo = "auto";
    };
  };
}
