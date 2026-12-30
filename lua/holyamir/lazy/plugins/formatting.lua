return {
    -- Very needed...
    {
        "windwp/nvim-autopairs",

        event = "InsertEnter",

        opts = {},
    },
    -- The previous one doesn't work in jsx
    {
        "windwp/nvim-ts-autotag",

        event = { "BufReadPost", "BufNewFile" },

        opts = {
            enable_close = true,
            enable_rename = true,
            enable_close_on_slash = false,

            per_filetype = {
                html = {
                    enable_close = false,
                },
            },
        },
    },
    -- Both for changing surrounding of a text
    {
        "tpope/vim-surround",

        lazy = false,
    },
    {
        "tpope/vim-repeat",

        lazy = false,
    },
    -- Local formatter without lsp
    {
        "stevearc/conform.nvim",

        event = { "BufWritePre" },

        cmd = { "ConformInfo" },

        keys = {
            {
                "<leader>f",
                function()
                    require("conform").format({
                        async = true,
                        lsp_format = "fallback",
                    })
                end,
                mode = { "n", "v" },
                desc = "Format buffer",
            },
        },

        opts = {
            format_on_save = {
                timeout_ms = 3000,
                lsp_format = "fallback",
            },

            formatters_by_ft = {
                css = { "prettier" },
                less = { "prettier" },
                scss = { "prettier" },
                graphql = { "prettier" },
                html = { "prettier" },
                javascript = { "prettier" },
                javascriptreact = { "prettier" },
                json = { "prettier" },
                markdown = { "prettier" },
                scss = { "prettier" },
                typescript = { "prettier" },
                typescriptreact = { "prettier" },
                yaml = { "prettier" },
                lua = { "stylua" },
                c = { "clang-format" },
                cpp = { "clang-format" },
                go = { "gofmt" },
            },

            formatters = {
                ["clang-format"] = {
                    prepend_args = { "-style-file", "-fallback-style=LLVM" },
                }
            },
        },
    },
}
