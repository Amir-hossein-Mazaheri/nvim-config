function ColorMyTerminal(color)
    color = color or "everforest"

    vim.cmd.colorscheme(color)

    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    -- vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
    -- vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
    -- vim.api.nvim_set_hl(0, "Folded", { bg = "none" })
    -- vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
end

return {
    -- Making experience nicer and smoother
    {
        "HakonHarnes/img-clip.nvim",
        opts = {},
    },
    -- Themes
    {
        "stevearc/dressing.nvim",
        opts = {},
    },
    {
        "folke/snacks.nvim",
        opts = {},
    },
    {
        "sainnhe/everforest",
        name = "everforest",
        config = function()
            ColorMyTerminal()
        end,
    },
    {
        "rebelot/kanagawa.nvim",
        name = "kanagawa",
        opts = {},
    },
    {
        "nordtheme/vim",
    },
}
