return {
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = require("themes.tokyonight"),
        config = function(_, opts)
            require("tokyonight").setup(opts)
            vim.cmd.colorscheme("tokyonight")
        end,
    },
    {
        "rebelot/kanagawa.nvim",
        lazy = true,
        opts = require("themes.kanagawa"),
    },
}
