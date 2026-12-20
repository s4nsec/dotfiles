return {
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        dependencies = { "nvim-treesitter/nvim-treesitter" },
        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = {
                    lookahead = true,
                },
                move = {
                    set_jumps = true,
                },
            })

            local select = require("nvim-treesitter-textobjects.select")
            local move = require("nvim-treesitter-textobjects.move")

            local select_maps = {
                ["af"] = { "@function.outer", "Select outer function" },
                ["if"] = { "@function.inner", "Select inner function" },
                ["ac"] = { "@class.outer", "Select outer class/struct/impl" },
                ["ic"] = { "@class.inner", "Select inner class/struct/impl" },
                ["aa"] = { "@parameter.outer", "Select outer parameter" },
                ["ia"] = { "@parameter.inner", "Select inner parameter" },
                ["al"] = { "@loop.outer", "Select outer loop" },
                ["il"] = { "@loop.inner", "Select inner loop" },
            }
            for lhs, spec in pairs(select_maps) do
                vim.keymap.set({ "x", "o" }, lhs, function()
                    select.select_textobject(spec[1], "textobjects")
                end, { desc = spec[2] })
            end

            vim.keymap.set({ "n", "x", "o" }, "]f", function()
                move.goto_next_start("@function.outer", "textobjects")
            end, { desc = "Next function start" })
            vim.keymap.set({ "n", "x", "o" }, "[f", function()
                move.goto_previous_start("@function.outer", "textobjects")
            end, { desc = "Prev function start" })
            vim.keymap.set({ "n", "x", "o" }, "]F", function()
                move.goto_next_end("@function.outer", "textobjects")
            end, { desc = "Next function end" })
            vim.keymap.set({ "n", "x", "o" }, "[F", function()
                move.goto_previous_end("@function.outer", "textobjects")
            end, { desc = "Prev function end" })
            vim.keymap.set({ "n", "x", "o" }, "]c", function()
                move.goto_next_start("@class.outer", "textobjects")
            end, { desc = "Next class/struct/impl start" })
            vim.keymap.set({ "n", "x", "o" }, "[c", function()
                move.goto_previous_start("@class.outer", "textobjects")
            end, { desc = "Prev class/struct/impl start" })
            vim.keymap.set({ "n", "x", "o" }, "]a", function()
                move.goto_next_start("@parameter.inner", "textobjects")
            end, { desc = "Next parameter" })
            vim.keymap.set({ "n", "x", "o" }, "[a", function()
                move.goto_previous_start("@parameter.inner", "textobjects")
            end, { desc = "Prev parameter" })
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter-context",
        dependencies = { "nvim-treesitter/nvim-treesitter" },
        opts = {
            max_lines = 3,
            multiline_threshold = 1,
        },
    },
}
