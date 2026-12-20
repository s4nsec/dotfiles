return {
    "mrcjkb/rustaceanvim",
    version = "^9", -- Recommended for Neovim 0.12+
    lazy = false,   -- This plugin is already lazy
    init = function()
        vim.g.rustaceanvim = {
            server = {
                on_attach = function(_, bufnr)
                    local function map(lhs, rhs, desc)
                        vim.keymap.set("n", lhs, rhs, { silent = true, buffer = bufnr, desc = desc })
                    end

                    map("K", function() vim.cmd.RustLsp({ "hover", "actions" }) end, "Rust hover actions")
                    map("<leader>ra", function() vim.cmd.RustLsp("codeAction") end, "Rust code action (grouped)")
                    map("<leader>re", function() vim.cmd.RustLsp("explainError") end, "Rust explain error")
                    map("<leader>rd", function() vim.cmd.RustLsp("renderDiagnostic") end, "Rust render diagnostic")
                    map("<leader>rm", function() vim.cmd.RustLsp("expandMacro") end, "Rust expand macro")
                    map("<leader>rc", function() vim.cmd.RustLsp("openCargo") end, "Rust open Cargo.toml")
                    map("<leader>ro", function() vim.cmd.RustLsp("openDocs") end, "Rust open docs.rs")
                    map("<leader>rp", function() vim.cmd.RustLsp("parentModule") end, "Rust parent module")
                    map("<leader>rr", function() vim.cmd.RustLsp("runnables") end, "Rust runnables")
                    map("<leader>rD", function() vim.cmd.RustLsp("debuggables") end, "Rust debuggables")
                    map("<leader>rj", function() vim.cmd.RustLsp("joinLines") end, "Rust join lines")
                end,
                default_settings = {
                    ["rust-analyzer"] = {
                        cargo = {
                            allFeatures = true,
                        },
                        check = {
                            command = "clippy",
                        },
                        procMacro = {
                            enable = true,
                        },
                    },
                },
            },
        }
    end,
}
