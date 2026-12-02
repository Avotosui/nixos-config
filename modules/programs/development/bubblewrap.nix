{
  flake.modules.homeManager.programs-development-bubblewrap = {pkgs, ...}: {
    home.packages = with pkgs; [bubblewrap];
  };
}
