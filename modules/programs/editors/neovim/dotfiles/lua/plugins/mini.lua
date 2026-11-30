return {
    "nvim-mini/mini.nvim",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function()
        require("mini.completion").setup({
            lsp_completion = { auto_setup = true },
        })

        require("mini.icons").setup()

        require("mini.notify").setup({
            content = {
                format = function(notif)
                    return notif.msg
                end,
            },
        })

        local MiniSnippets = require("mini.snippets")
        MiniSnippets.setup({
            snippets = {
                MiniSnippets.gen_loader.from_lang(),
            },
        })
        MiniSnippets.start_lsp_server({ match = false })
    end,
}
