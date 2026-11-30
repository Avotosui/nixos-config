{
  flake.modules.homeManager.programs-editors-neovim = {
    config,
    lib,
    pkgs,
    ...
  }: {
    programs.neovim = {
      enable = true;
      sideloadInitLua = true;

      plugins = with pkgs.vimPlugins; [
        nvim-treesitter.withAllGrammars
      ];

      extraPackages = with pkgs;
        [
          gcc
          git
          gnumake
          ripgrep
        ]
        ++ lib.optional (!config.programs.yazi.enable) yazi;
    };

    xdg.configFile."nvim" = {
      recursive = true;
      source = ./dotfiles;
    };
  };
}
