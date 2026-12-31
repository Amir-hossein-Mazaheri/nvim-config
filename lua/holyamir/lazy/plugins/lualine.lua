return {
    "nvim-lualine/lualine.nvim",

    lazy = false,

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    opts = {
        options = {
            icons_enabled = true,
            theme = "everforest",

            section_separators = {
                left = "",
                right = "",
            },

            component_separators = {
                left = "",
                right = "",
            },

            disabled_filetypes = {
                statusline = {
                    "Avante",
                    "AvanteInput",
                    "avante",
                    "neo-tree",
                    "NvimTree",
                    "TelescopePrompt",
                    "alpha",
                    "dashboard",
                },

                winbar = {
                    "Avante",
                    "AvanteInput",
                    "avante",
                    "neo-tree",
                    "NvimTree",
                    "TelescopePrompt",
                    "alpha",
                    "dashboard",
                },
            },
        },

        sections = {
            lualine_a = { "mode" },

            lualine_b = { "branch" },

            lualine_c = {
                {
                    "filename",
                    file_status = true,
                    path = 1,
                },
            },

            lualine_x = {
                {
                    "diagnostics",

                    sources = { "nvim_diagnostic" },

                    symbols = {
                        error = " ",
                        warn = " ",
                        info = " ",
                        hint = " ",
                    },
                },

                "encoding",
                "filetype",
            },

            lualine_y = { "progress" },

            lualine_z = { "location" },
        },

        inactive_sections = {
            lualine_a = {},
            lualine_b = {},

            lualine_c = {
                {
                    "filename",
                    file_status = true,
                    path = 1,
                },
            },

            lualine_x = { "location" },

            lualine_y = {},
            lualine_z = {},
        },

        tabline = {},

        extensions = { "fugitive" },
    },
}
