return {
    "akinsho/bufferline.nvim",

    lazy = false,

    dependencies = {
        "nvim-tree/nvim-web-devicons"
    },

    keys = {
        {
            "gt",
            function()
                vim.cmd("BufferLineCycleNext")
            end,
            desc = "Go to next tab"
        },
        {
            "gT",
            function()
                vim.cmd("BufferLineCyclePrev")
            end,
            desc = "Go to previous tab"
        },
        {
            "<leader>nc",
            function()
                vim.cmd("tabnew")
            end,
            desc = "Create new tab"
        },
        {
            "<leader>nv",
            function()
                vim.cmd("vsplit")
            end,
            desc = "Split Vertical"
        },
        {
            "<leader>nh",
            function()
                vim.cmd("hsplit")
            end,
            desc = "Split Horizontal"
        },
    },

    config = function()
        local bufferline = require("bufferline")

        bufferline.setup({
            options = {
                hover = {
                    enabled = true,
                    delay = 200,
                    reveal = { "close" },
                },
                separator_style = "slant",
                mode = "tabs",
                diagnostics = "nvim_lsp",
                diagnostics_indicator = function(count, level, diagnostics_dict, context)
                    local icon = level:match("error") and " " or " "
                    return " " .. icon .. count
                end,
                style_preset = require("bufferline").style_preset.italic,
                offsets = {
                    {
                        filetype = "oil",
                        text = "File Explorer",
                        text_align = "center",
                    },
                },
            }
        })
    end,
}
