return {
    "WhoIsSethDaniel/mason-tool-installer.nvim",

    dependencies = {
        "mason-org/mason.nvim",
    },

    opts = {
        ensure_installed = {
            "alex",
            "autopep8",
            "cpptools",
            "cspell",
            "sqlfmt",
        },

        auto_update = false,
        run_on_start = true,
    },
}
