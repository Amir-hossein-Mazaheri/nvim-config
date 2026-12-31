return {
    "stevearc/oil.nvim",

    opts = function()
        local detail = false
        return { -- keep the default keymaps, including g. to toggle hidden
            use_default_keymaps = true,

            view_options = {
                -- show dotfiles when opening Oil
                show_hidden = true,

                -- define hidden: anything that starts with a dot, but not "." or ".."
                is_hidden_file = function(name, _)
                    return vim.startswith(name, ".")
                        and name ~= "."
                        and name ~= ".."
                end,

                -- nothing is always hidden
                is_always_hidden = function(_, _)
                    return false
                end,
            },

            keymaps = {
                ["gd"] = {
                    desc = "Toggle file detail view",
                    callback = function()
                        detail = not detail
                        if detail then
                            require("oil").set_columns({ "icon", "permissions", "size", "mtime" })
                        else
                            require("oil").set_columns({ "icon" })
                        end
                    end,
                },
            },
        }
    end,
}
