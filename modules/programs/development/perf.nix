{
  flake.modules.homeManager.programs-development-perf = {pkgs, ...}: {
    home.packages = with pkgs; [perf];
  };
}
