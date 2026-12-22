return {
    "https://github.com/mason-org/mason.nvim",
    dependencies = {
        "https://github.com/mason-org/mason-lspconfig.nvim",
    },
    config = function()
        local mason = require("mason")
        local mason_lspconfig = require("mason-lspconfig")

        -- activate Mason and icons configuration
        mason.setup({
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗",
                },
            },
        })

        mason_lspconfig.setup({
            automatic_enable = true,
            -- Default lsp server list
            -- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md
            ensure_installed = {
                "clangd", -- c/c++
                "cssls",
                "elmls",
                "graphql",
                "html",
                "jdtls",
                "lua_ls",
                "pylsp",         -- python
                "ruff",
                "rust_analyzer", -- rust
                "svelte",
                "ts_ls",
                "tinymist",
                "verible", -- SystemVerilog
                "yamlls",
            },
        })
    end,
}
