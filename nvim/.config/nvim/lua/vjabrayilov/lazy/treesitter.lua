return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local ts = require("nvim-treesitter")
        ts.setup()

        local parsers = {
            "bash", "bibtex", "c", "javascript", "jsdoc", "latex", "lua", "markdown",
            "markdown_inline", "python", "rust", "templ", "toml", "typescript", "vimdoc",
        }
        ts.install(parsers)

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("vjabrayilov_treesitter", { clear = true }),
            callback = function(args)
                local lang = vim.treesitter.language.get_lang(args.match)
                if not lang then
                    return
                end

                if pcall(vim.treesitter.start, args.buf, lang) then
                    if vim.treesitter.query.get(lang, "indents") then
                        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end
            end,
        })
    end
}
