local servers = {
    "eslint",
    "rust_analyzer",
    "ts_ls",
    "lua_ls",
    "dockerls",
    "html",
    "cssls",
    "docker_compose_language_service",
    "biome",
    "prismals",
    "jsonls",
    "nginx_language_server",
    "unocss",
    "yamlls",
    "tailwindcss",
    "pyright",
    "gopls",
    "sqls",
    "bashls",
    "emmet_ls",
}

return {
    -- For managing LSP servers
    {
        "mason-org/mason.nvim",
        opts = {},
    },

    {
        "neovim/nvim-lspconfig",

        dependencies = {
            "mason-org/mason.nvim",
            "mason-org/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },

        config = function()
            -- Completion capabilities
            local capabilities =
                require("cmp_nvim_lsp").default_capabilities()

            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            -- Lua
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" },
                        },
                        workspace = {
                            checkThirdParty = false,
                        },
                    },
                },
            })

            -- Emmet
            vim.lsp.config("emmet_ls", {
                filetypes = {
                    "html",
                    "css",
                    "javascriptreact",
                    "typescriptreact",
                    "svelte",
                    "vue",
                    "astro",
                    "php",
                    "rust",
                },
                init_options = {
                    html = {
                        options = {
                            ["bem.enabled"] = true,
                            ["output.selfClosingStyle"] = "xhtml",
                            ["output.attributeQuotes"] = "double",
                        },
                    },
                    jsx = {
                        options = {
                            ["output.selfClosingStyle"] = "xhtml",
                        },
                    },
                    ["emmet.triggerExpansionOnTab"] = true,
                },
            })

            -- Rust
            vim.lsp.config("rust_analyzer", {
                settings = {
                    ["rust-analyzer"] = {
                        cargo = {
                            features = "all",
                        },
                        procMacro = {
                            ignored = {
                                leptos_macro = {
                                    "server",
                                    "component",
                                },
                            },
                        },
                    },
                },
            })

            -- Install and manage language servers.
            -- Disable automatic activation because we explicitly
            -- activate them below.
            require("mason-lspconfig").setup({
                ensure_installed = servers,
                automatic_enable = false,
            })

            vim.lsp.enable(servers)

            -- Buffer-local LSP keybindings
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup(
                    "UserLspConfig",
                    { clear = true }
                ),

                callback = function(args)
                    local opts = {
                        buffer = args.buf,
                        silent = true,
                    }

                    local map = function(mode, lhs, rhs, desc)
                        vim.keymap.set(mode, lhs, rhs, {
                            buffer = args.buf,
                            silent = true,
                            desc = desc,
                        })
                    end

                    map("n", "gd",
                        vim.lsp.buf.definition,
                        "Go to definition")

                    map("n", "K",
                        vim.lsp.buf.hover,
                        "Hover documentation")

                    map("n", "<leader>vws",
                        vim.lsp.buf.workspace_symbol,
                        "Workspace symbols")

                    map("n", "<leader>vd",
                        vim.diagnostic.open_float,
                        "Line diagnostics")

                    map("n", "[d", function()
                        vim.diagnostic.jump({
                            count = -1,
                            float = true,
                        })
                    end, "Previous diagnostic")

                    map("n", "]d", function()
                        vim.diagnostic.jump({
                            count = 1,
                            float = true,
                        })
                    end, "Next diagnostic")

                    map({ "n", "v" }, "<leader>vca",
                        vim.lsp.buf.code_action,
                        "Code action")

                    map("n", "<leader>vcr",
                        vim.lsp.buf.references,
                        "References")

                    map("n", "<leader>vrn",
                        vim.lsp.buf.rename,
                        "Rename symbol")

                    map("i", "<C-h>",
                        vim.lsp.buf.signature_help,
                        "Signature help")

                    map("n", "gdn", function()
                        vim.lsp.buf.definition({
                            on_list = function(result)
                                if #result.items == 0 then
                                    return
                                end

                                vim.cmd.tabnew()
                                vim.fn.setqflist(
                                    {},
                                    " ",
                                    result
                                )
                                vim.cmd.cfirst()
                            end,
                        })
                    end, "Definition in new tab")
                end,
            })

            vim.diagnostic.config({
                virtual_text = {
                    prefix = "●",
                    spacing = 4,
                    source = "if_many",
                },
                signs = true,
                underline = true,
                update_in_insert = false,
                severity_sort = true,
                float = {
                    border = "rounded",
                    source = "if_many",
                },
            })
        end,
    },
}
