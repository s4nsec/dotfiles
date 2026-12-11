return {
    "lervag/vimtex",
    lazy = false,
    init = function()
        vim.cmd("filetype plugin indent on")
        vim.g.vimtex_syntax_enabled = 0
        vim.g.vimtex_compiler_method = vim.fn.executable("latexmk") == 1 and "latexmk" or "tectonic"
        vim.g.vimtex_quickfix_open_on_warning = 0

        if vim.fn.has("mac") == 1 then
            vim.g.vimtex_view_method = "skim"
            vim.g.vimtex_view_skim_sync = 1
            vim.g.vimtex_view_skim_activate = 1
        end
    end,
}
