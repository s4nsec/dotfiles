return {
    "saecki/crates.nvim",
    event = { "BufRead Cargo.toml" },
    config = function()
        local crates = require("crates")
        crates.setup({
            lsp = {
                enabled = true,
                on_attach = function(_, bufnr)
                    local opts = { silent = true, buffer = bufnr }
                    vim.keymap.set("n", "<leader>rv", crates.show_versions_popup, vim.tbl_extend("force", opts, { desc = "Crate versions" }))
                    vim.keymap.set("n", "<leader>rf", crates.show_features_popup, vim.tbl_extend("force", opts, { desc = "Crate features" }))
                    vim.keymap.set("n", "<leader>ru", crates.update_crate, vim.tbl_extend("force", opts, { desc = "Update crate" }))
                    vim.keymap.set("n", "<leader>rU", crates.upgrade_all_crates, vim.tbl_extend("force", opts, { desc = "Upgrade all crates" }))
                    vim.keymap.set("n", "<leader>ro", crates.open_documentation, vim.tbl_extend("force", opts, { desc = "Open crate docs.rs" }))
                end,
                actions = true,
                completion = true,
                hover = true,
            },
        })
    end,
}
