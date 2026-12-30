return {
    "MeanderingProgrammer/render-markdown.nvim",

    ft = { "markdown", "Avante" },

    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons",
    },

    keys = {
        {
            "<leader>um",
            "<cmd>RenderMarkdown toggle<CR>",
            desc = "Toggle Markdown rendering",
        },
    },

    opts = {
        file_types = { "markdown", "Avante" },
    },
}
