local servers = {
    "basedpyright",
    "bashls",
    "clangd",
    "cssls",
    "jsonls",
    "jdtls",
    "lua_ls",
    "neocmake",
    "nil_ls",
    "rust_analyzer",
    "superhtml",
    "taplo",
    "texlab",
    "tinymist",
    "vtsls",
    "yamlls",
}

return {
    "neovim/nvim-lspconfig",
    dependencies = { "nvim-mini/mini.nvim" },
    config = function()
        local capabilities = vim.tbl_deep_extend(
            "force",
            vim.lsp.protocol.make_client_capabilities(),
            require("mini.completion").get_lsp_capabilities()
        )
        vim.lsp.config("*", { capabilities = capabilities })

        vim.diagnostic.config({
            severity_sort = true,
            underline = { severity = { min = vim.diagnostic.severity.WARN } },
            virtual_text = false,
            virtual_lines = { current_line = true },
            float = {
                border = "rounded",
                source = true,
                header = "",
                prefix = "",
            },
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = "●",
                    [vim.diagnostic.severity.WARN]  = "●",
                    [vim.diagnostic.severity.INFO]  = "●",
                    [vim.diagnostic.severity.HINT]  = "●",
                },
            },
        })

        local group = vim.api.nvim_create_augroup("LspKeymaps", { clear = true })
        vim.api.nvim_create_autocmd("LspAttach", {
            group = group,
            callback = function(args)
                local client = vim.lsp.get_client_by_id(args.data.client_id)
                if client and client.name ~= "mini.snippets" then
                    require("lsp.keymaps").attach(args.buf)
                end
            end,
        })

        for _, name in ipairs(servers) do
            local config = vim.lsp.config[name]
            local cmd = config and config.cmd
            -- JDTLS builds its launch command in a function, but needs jdtls on PATH.
            if name == "jdtls" then
                cmd = { "jdtls" }
            end
            if type(cmd) == "function" or (type(cmd) == "table" and vim.fn.executable(cmd[1]) == 1) then
                vim.lsp.enable(name)
            end
        end
    end,
}
