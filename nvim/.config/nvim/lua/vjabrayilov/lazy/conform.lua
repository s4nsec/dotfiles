return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                -- ruff_format does not sort imports; organize_imports runs first for that.
                python = { "ruff_organize_imports", "ruff_format" },
                rust = { "rustfmt" },
                markdown = { "prettier" },
                tex = { "tex-fmt" },
                plaintex = { "tex-fmt" },
                bib = { "tex-fmt" },
            },
            format_on_save = function(bufnr)
                if vim.bo[bufnr].filetype == "markdown" and vim.api.nvim_buf_line_count(bufnr) > 2000 then
                    return
                end
                return {
                    timeout_ms = 2000,
                    -- "never", not "fallback": fallback would also LSP-format every
                    -- filetype absent from formatters_by_ft (go, lua, c, ...).
                    lsp_format = "never",
                }
            end,
        })
    end
}
