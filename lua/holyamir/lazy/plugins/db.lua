return {
    "tpope/vim-dadbod",

    dependencies = {
        'kristijanhusak/vim-dadbod-ui',
        'kristijanhusak/vim-dadbod-completion',
    },

    keys = {
        {
            "<leader>db",
            "<cmd>DBUI<CR>",
            desc = "Open Db ui",
        }
    },

    opts = {},
}
