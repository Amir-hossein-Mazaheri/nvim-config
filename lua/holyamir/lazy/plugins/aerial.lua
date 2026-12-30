return {
    "stevearc/aerial.nvim",

    event = { "BufReadPost", "BufNewFile" },

    keys = {
        {
            "<leader>o",
            "<cmd>AerialToggle!<CR>",
            desc = "Toggle Aerial",
        },
    },

    opts = {
        on_attach = function(bufnr)
            vim.keymap.set("n", "{", "<cmd>AerialPrev<CR>", {
                buffer = bufnr,
                desc = "Previous symbol",
            })

            vim.keymap.set("n", "}", "<cmd>AerialNext<CR>", {
                buffer = bufnr,
                desc = "Next symbol",
            })
        end,
    },
}
