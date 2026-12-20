local LARGE_MD_LINES = 2000

return {
    'MeanderingProgrammer/render-markdown.nvim',
    ft = { 'markdown' },
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.nvim' }, -- if you use the mini.nvim suite
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
    keys = {
        {
            '<leader>um',
            function()
                local buf = vim.api.nvim_get_current_buf()
                if vim.bo[buf].filetype ~= 'markdown' then
                    return
                end
                local state = require('render-markdown.state')
                local rm = require('render-markdown')
                local cfg = state.get(buf)

                if cfg.enabled then
                    rm.buf_disable()
                    if vim.api.nvim_buf_line_count(buf) > LARGE_MD_LINES then
                        vim.treesitter.stop(buf)
                        vim.bo[buf].syntax = 'markdown'
                    end
                else
                    vim.bo[buf].syntax = ''
                    pcall(vim.treesitter.start, buf, 'markdown')
                    rm.buf_enable()
                end
            end,
            ft = 'markdown',
            desc = 'Toggle Markdown Render',
        },
    },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
        -- 'padded' (default) pads every cell to the widest one in its column,
        -- which explodes tables with long prose cells into thousands of columns.
        pipe_table = { cell = 'raw' },
        latex = { enabled = false },
        on = {
            attach = function(ctx)
                if vim.api.nvim_buf_line_count(ctx.buf) > LARGE_MD_LINES then
                    require('render-markdown.state').get(ctx.buf).enabled = false
                end
            end,
        },
    },
}
