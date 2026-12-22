return {
    "https://github.com/hrsh7th/nvim-cmp",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = {
        "https://github.com/hrsh7th/cmp-buffer",  -- source to complete already present in the buffer
        "https://github.com/hrsh7th/cmp-path",    -- source to complete file paths
        "https://github.com/hrsh7th/cmp-cmdline", -- source for vim cmd line
        {
            "https://github.com/L3MON4D3/LuaSnip",
            version = "*",
            build = "make install_jsregexp",
        },
        "https://github.com/saadparwaiz1/cmp_luasnip",     -- add LUaSnip for autcompletion
        "https://github.com/rafamadriz/friendly-snippets", -- friendly snippets
        "https://github.com/hrsh7th/cmp-emoji",            -- emoji completion
        "https://github.com/onsails/lspkind.nvim",         -- vs-code pictogrammes
    },
    config = function()
        local cmp = require("cmp")

        local luasnip = require("luasnip")

        local lspkind = require("lspkind")

        -- load snippets (e.g. friendly-snippets)
        require("luasnip.loaders.from_vscode").lazy_load()

        cmp.setup({
            completion = {
                completeopt = "menu,menuone,preview,noselect",
            },
            snippet = { -- use lusnip as snippets engine
                expand = function(args)
                    luasnip.lsp_expand(args.body)
                end,
            },

            mapping = {
                ["<C-k>"] = cmp.mapping.select_prev_item(),
                ["<C-j>"] = cmp.mapping.select_next_item(),
                ["<C-b>"] = cmp.mapping.scroll_docs(-1),
                ["<C-f>"] = cmp.mapping.scroll_docs(1),
                ["<C-Space>"] = cmp.mapping.complete(),
                ["<C-e>"] = cmp.mapping.abort(),
                ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Accept the current selection. Set to `false` to only confirm explicitly selected items
            },

            -- autocompletion sources
            sources = cmp.config.sources({
                { name = "nvim_lsp" }, -- lsp
                { name = "nvim_lua" },
                { name = "luasnip" },  -- snippets
                { name = "buffer" },   -- text of the current buffer
                { name = "path" },     -- file system paths
                { name = "emoji" },    -- emojis
            }),

            formatting = {
                -- Default behavior
                expandable_indicator = true,
                -- Fields displayed by default
                fields = { "abbr", "kind", "menu" },
                format = lspkind.cmp_format({
                    mode = "symbol_text",
                    -- prefix each entry with its type
                    menu = {
                        nvim_lsp = "[LSP]",
                        buffer = "[Buffer]",
                        luasnip = "[LuaSnip]",
                        nvim_lua = "[Lua]",
                        path = "[Path]",
                        emoji = "[Emoji]",
                    },
                }),
            },
        })

        -- `/` completion
        cmp.setup.cmdline("/", {
            mapping = cmp.mapping.preset.cmdline(),
            sources = {
                { name = "buffer" },
            },
        })

        -- `:` completion
        cmp.setup.cmdline(":", {
            mapping = cmp.mapping.preset.cmdline(),
            sources = cmp.config.sources({
                { name = "path" },
            }, {
                {
                    name = "cmdline",
                    option = {
                        ignore_cmds = { "Man", "!" },
                    },
                },
            }),
        })
    end,
}
