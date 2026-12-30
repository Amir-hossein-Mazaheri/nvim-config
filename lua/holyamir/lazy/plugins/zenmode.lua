return {
    "folke/zen-mode.nvim",

    keys = {
        {
            "<leader>zz",
            function()
                require("zen-mode").setup {
                    window = {
                        width = 90,
                        options = { }
                    },
                }
                require("zen-mode").toggle()
                vim.wo.wrap = false
                vim.wo.number = true
                vim.wo.rnu = true
                ColorMyTerminal()
            end,
            desc = "Go to zenmode",
        },
        {
            "<leader>zZ",
            function()
                require("zen-mode").setup {
                    window = {
                        width = 80,
                        options = { }
                    },
                }
                require("zen-mode").toggle()
                vim.wo.wrap = false
                vim.wo.number = false
                vim.wo.rnu = false
                vim.opt.colorcolumn = "0"
                ColorMyTerminal()
            end,
            desc = "Exit to zenmode",
        },
    },

    opts = {},
}
