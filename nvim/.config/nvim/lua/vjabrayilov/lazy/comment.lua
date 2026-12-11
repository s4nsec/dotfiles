return {
    'numToStr/Comment.nvim',
    name = "Comment",
    lazy = false,
    config = function()
        local ft = require('Comment.ft')
        local orig_calculate = ft.calculate
        rawset(ft, 'calculate', function(ctx)
            local ok, parser = pcall(vim.treesitter.get_parser, vim.api.nvim_get_current_buf())
            if not ok or not parser then
                return ft.get(vim.bo.filetype, ctx.ctype)
            end
            return orig_calculate(ctx)
        end)

        ft.set('plaintex', '%%s')
        ft.set('tex', '%%s')
        ft.set('latex', '%%s')

        require('Comment').setup()
    end
}
