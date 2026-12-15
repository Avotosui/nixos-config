{
  flake.modules.homeManager.programs-gaming-heroic = {pkgs, ...}: {
    home.packages = with pkgs; [heroic];
  };
}
