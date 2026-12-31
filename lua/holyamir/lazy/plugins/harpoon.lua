return {
    "ThePrimeagen/harpoon",

    branch = "harpoon2",

    keys = {
        {
            "<leader>a",
            function()
                require("harpoon"):list():add()
            end,
            desc = "Add file to the end of harpoon list"
        },
        {
            "<leader>A",
            function()
                require("harpoon"):list():prepend()
            end,
            desc = "Add file to the beggining of harpoon list"
        },
        {
            "<C-e>",
            function()
                local harpoon = require("harpoon")
                harpoon.ui:toggle_quick_menu(harpoon:list())
            end,
            desc = "List Harpoon Files"
        },
        {
            "<C-h>",
            function()
                require("harpoon"):list():select(1)
            end,
            desc = "Show the first item in the harpoon list"
        },
        {
            "<C-t>",
            function()
                require("harpoon"):list():select(2)
            end,
            desc = "Show the second item in the harpoon list"
        },
        {
            "<C-n>",
            function()
                require("harpoon"):list():select(3)
            end,
            desc = "Show the third item in the harpoon list"
        },
        {
            "<C-s>",
            function()
                require("harpoon"):list():select(3)
            end,
            desc = "Show the fourth item in the harpoon list"
        },
    },

    opts = {},
}
