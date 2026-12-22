return {
    "https://github.com/neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        -- Feeds LSP results into the nvim-cmp completion plugin
        "https://github.com/hrsh7th/cmp-nvim-lsp",
        -- Adds code actions such as smart file renaming, etc.
        { "https://github.com/antosha417/nvim-lsp-file-operations", config = true },
        -- Useful when editing Lua files of the neovim config
        -- Notably avoids the "Undefined global `vim`" warning
        { "https://github.com/folke/lazydev.nvim",                  opts = {} },
    },
    keys = {
        {
            "<leader>ca",
            vim.lsp.buf.code_action,
            desc = "Code Action",
            mode = { "n", "v" },
        },
        { "gR",         "<cmd>Telescope lsp_references<CR>",       desc = "Show LSP references",       mode = "n" },
        { "gD",         vim.lsp.buf.declaration,                   desc = "Go to declaration",         mode = "n" },
        { "gd",         "<cmd>Telescope lsp_definitions<CR>",      desc = "Show LSP definitions",      mode = "n" },
        { "gi",         "<cmd>Telescope lsp_implementations<CR>",  desc = "Show LSP implementations",  mode = "n" },
        { "gt",         "<cmd>Telescope lsp_type_definitions<CR>", desc = "Show LSP type definitions", mode = "n" },
        { "gs",         vim.lsp.buf.signature_help,                desc = "Show LSP signature help",   mode = "n" },
        { "<leader>rn", vim.lsp.buf.rename,                        desc = "Smart rename",              mode = "n" },
        { "<leader>D",  "<cmd>Telescope diagnostics bufnr=0<CR>",  desc = "Show buffer diagnostics",   mode = "n" },
        { "<leader>d",  vim.diagnostic.open_float,                 desc = "Show line diagnostics",     mode = "n" },
        {
            "<Tab>",
            vim.lsp.buf.hover,
            desc = "Show documentation for what is under cursor",
            mode = "n",
        },
        {
            "<leader>F",
            function()
                -- same formatter as on save (conform), LSP only as fallback
                require("conform").format({ async = true, lsp_format = "fallback" })
            end,
            desc = "Format buffer",
            mode = { "n", "x" },
        },
    },
    config = function()
        vim.diagnostic.config({
            -- Enable diagnostics and customize how they are displayed
            -- inline text on other lines, full message below the cursor line
            virtual_text = { current_line = false },
            virtual_lines = { current_line = true },
            underline = true,    -- red underline
            update_in_insert = true,
            severity_sort = true,

            -- Customize error signs
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = "✘",
                    [vim.diagnostic.severity.WARN] = "▲",
                    [vim.diagnostic.severity.INFO] = "⚑",
                    [vim.diagnostic.severity.HINT] = "?",
                },
            },
        })

        -- Enable inlay hints (small type annotations, etc.)
        vim.lsp.inlay_hint.enable(true)

        -- Python
        vim.lsp.config("pylsp", {
            settings = {
                pylsp = {
                    plugins = {
                        -- formatter options: disabled, python is formatted by ruff (conform)
                        black = { enabled = false },
                        autopep8 = { enabled = false },
                        yapf = { enabled = false },
                        -- linter options
                        pyflakes = { enabled = false },
                        pycodestyle = {
                            enabled = true,
                            ignore = { "E501", "E111", "E114" },
                        },
                        -- auto-completion options
                        jedi_completion = { fuzzy = true },
                        rope_completion = { enabled = true },
                        rope_autoimport = {
                            enabled = true,
                        },
                    },
                },
            },
        })

        vim.lsp.config("ruff", {
            init_options = {
                settings = {
                    -- Also enable import sorting rules (isort, "I")
                    lint = {
                        extendSelect = { "I" },
                    },
                },
            },
        })

        -- Rust
        vim.lsp.config("rust_analyzer", {
            settings = {
                ["rust-analyzer"] = {
                    -- Enable clippy on save
                    checkOnSave = {
                        command = "clippy",
                    },
                },
            },
        })

        -- SystemVerilog (verible)
        vim.lsp.config("verible", {
            settings = {
                verible = {
                    -- Configuration options for verible
                },
            },
        })

        -- Java: project's Eclipse formatter profile
        vim.lsp.config("jdtls", {
            settings = {
                java = {
                    format = {
                        settings = {
                            url = vim.fn.getcwd() .. "/config/eclipse-formatter.xml",
                            profile = "GL28",
                        },
                    },
                },
            },
        })

        -- C/C++
        vim.lsp.config("clangd", {
            cmd = { "clangd", "--query-driver=/usr/bin/c++,/usr/bin/g++,/usr/bin/gcc" },
        })
    end,
}
