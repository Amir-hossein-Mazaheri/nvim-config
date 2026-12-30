return {
    "nvim-mini/mini.map",
    version = false,
    lazy = false,

    init = function()
        vim.g.minimap_enabled = true

        vim.api.nvim_create_autocmd("BufEnter", {
            group = vim.api.nvim_create_augroup("MiniMapAutoOpen", {
                clear = true,
            }),

            callback = function(args)
                if not vim.g.minimap_enabled then
                    return
                end

                if vim.bo[args.buf].buftype ~= "" then
                    return
                end

                if vim.api.nvim_buf_get_name(args.buf) == "" then
                    return
                end

                vim.schedule(function()
                    if vim.api.nvim_get_current_buf() == args.buf
                        and vim.g.minimap_enabled
                    then
                        require("mini.map").open()
                    end
                end)
            end,
        })
    end,

    keys = {
        {
            "<leader>um",
            function()
                local map = require("mini.map")

                vim.g.minimap_enabled = not vim.g.minimap_enabled

                if vim.g.minimap_enabled then
                    map.open()
                else
                    map.close()
                end
            end,
            desc = "Toggle minimap",
        },
        {
            "<leader>uM",
            function()
                require("mini.map").toggle_focus()
            end,
            desc = "Focus minimap",
        },
    },

    opts = function()
        local map = require("mini.map")

        return {
            integrations = {
                map.gen_integration.diagnostic(),
                map.gen_integration.builtin_search(),
            },

            window = {
                side = "right",
                width = 12,
                winblend = 0,
                show_integration_count = false,
            },
        }
    end,
}
