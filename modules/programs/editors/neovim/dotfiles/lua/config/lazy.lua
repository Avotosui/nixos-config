local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        lazyrepo,
        lazypath
    })

    if vim.v.shell_error ~= 0 then
        error("Failed to clone lazy.nvim:\n" .. out)
    end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    checker = { enabled = true, notify = false, frequency = 86400 },
    install = { colorscheme = { "tokyonight" } },
    rocks = { enabled = false },
    -- Home Manager exposes the Nix-built Tree-sitter parsers via packpath.
    performance = { reset_packpath = false },
    spec = { { import = "plugins" } },
})
