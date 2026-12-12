{
  flake.modules.homeManager.programs-desktops-noctaliahyprland = {
    programs.noctalia.settings.shell.screenshot = {
      annotate = true;
      skip_annotate_on_copy_save = true;

      confirm_region = true;
      freeze_screen = true;
      region_modifier = "super";
      remember_last_region = true;

      directory = "/tmp";
      save_to_file = false;
    };
  };
}
