return {
    {
        "nvim-treesitter/nvim-treesitter",

        branch = "main",

        build = ":TSUpdate",

        lazy = false,

        init = function()
            local parsers = {
                "c",
                "cpp",
                "lua",
                "vim",
                "vimdoc",
                "query",
                "javascript",
                "typescript",
                "tsx",
                "rust",
                "go",
                "java",
                "html",
                "css",
                "http",
                "sql",
            }

            local group = vim.api.nvim_create_augroup(
                "ThePrimeagenTreesitter",
                { clear = true }
            )

            -- Enable Tree-sitter highlighting.
            vim.api.nvim_create_autocmd(
                { "BufEnter", "FileType" },
                {
                    group = group,
                    callback = function(event)
                        if vim.bo[event.buf].buftype ~= "" then
                            return
                        end

                        pcall(vim.treesitter.start, event.buf)
                    end,
                }
            )

            -- Install missing parsers after startup.
            vim.api.nvim_create_autocmd("User", {
                group = group,
                pattern = "VeryLazy",
                once = true,
                callback = function()
                    require("nvim-treesitter").install(parsers)
                end,
            })
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter-textobjects",

        branch = "main",

        lazy = false,

        dependencies = {
            "nvim-treesitter/nvim-treesitter",
        },

        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = {
                    lookahead = true,
                },
            })

            local select = require(
                "nvim-treesitter-textobjects.select"
            )

            vim.keymap.set({ "x", "o" }, "af", function()
                select.select_textobject(
                    "@function.outer",
                    "textobjects"
                )
            end, { desc = "Around function" })

            vim.keymap.set({ "x", "o" }, "if", function()
                select.select_textobject(
                    "@function.inner",
                    "textobjects"
                )
            end, { desc = "Inside function" })
        end,
    },
}
