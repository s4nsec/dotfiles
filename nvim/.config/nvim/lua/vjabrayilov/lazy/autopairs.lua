return {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    dependencies = { "hrsh7th/nvim-cmp" },
    config = function()
        local npairs = require("nvim-autopairs")
        npairs.setup({
            check_ts = true,
        })

        -- Avoid auto-closing single quotes in Rust so lifetimes ('a, 'static) stay clean.
        local ok, quote_rules = pcall(npairs.get_rules, "'")
        if ok and quote_rules then
            for _, rule in ipairs(quote_rules) do
                rule.not_filetypes = rule.not_filetypes or {}
                table.insert(rule.not_filetypes, "rust")
            end
        end

        local cmp_autopairs = require("nvim-autopairs.completion.cmp")
        local cmp = require("cmp")
        cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
}
