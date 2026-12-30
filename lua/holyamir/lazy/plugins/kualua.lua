return {
    "mistweaverco/kulala.nvim",

    ft = { "http", "rest" },

    keys = {
        {
            "<leader>rr",
            function() require("kulala").run() end,
            mode = { "n", "v" },
            desc = "Run current request",
        },
        {
            "<leader>re",
            function() require("kulala").set_selected_env() end,
            desc = "Set environment",
        },
        {
            "<leader>rs",
            function() require("kulala").show_stats() end,
            desc = "Show stats/info",
        },
        {
            "<leader>rt",
            function() require("kulala").toggle_view() end,
            desc = "Toggle request/response",
        },
        {
            "<leader>rc",
            function() require("kulala").copy() end,
            desc = "Copy request as curl",
        },
        {
            "<leader>rl",
            function() require("kulala").replay() end,
            desc = "Replay last request",
        },
    },

    opts = {
        default_view = "body",
        default_env = ".env.dev",
        debug = false,
    },
}
