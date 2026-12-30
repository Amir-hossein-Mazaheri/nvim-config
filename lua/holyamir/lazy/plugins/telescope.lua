return {
    "nvim-telescope/telescope.nvim",
    version = "*",

    dependencies = {
        "nvim-lua/plenary.nvim",

        "nvim-telescope/telescope-file-browser.nvim",

        {
            "folke/trouble.nvim",
            version = "*",
            opts = {
                win = {
                    position = "left",
                    size = 40,
                },
            },
        },
    },

    keys = {
        {
            "<leader>pf",
            function()
                require("telescope.builtin").find_files()
            end,
            desc = "Find files",
        },

        {
            "<C-p>",
            function()
                require("telescope.builtin").git_files()
            end,
            desc = "Find Git files",
        },

        {
            "<leader>ps",
            function()
                require("telescope.builtin").grep_string({
                    search = vim.fn.input("Grep > "),
                })
            end,
            desc = "Search string",
        },

        {
            "<leader>sf",
            function()
                require("telescope.builtin").live_grep()
            end,
            desc = "Live grep",
        },

        {
            "<leader>fb",
            function()
                require("telescope").extensions.file_browser.file_browser()
            end,
            desc = "File browser",
        },
    },

    config = function()
        local telescope = require("telescope")
        local actions = require("telescope.actions")
        local trouble = require("trouble")

        telescope.setup({
            pickers = {
                live_grep = {
                    attach_mappings = function(_, map)
                        map("i", "<C-q>", function(prompt_bufnr)
                            actions.send_to_qflist(prompt_bufnr)

                            trouble.open({
                                mode = "qflist",
                            })
                        end)

                        return true
                    end,
                },
            },
        })

        telescope.load_extension("file_browser")
    end,
}
