return {
    "ldelossa/litee-calltree.nvim",
    dependencies = { "ldelossa/litee.nvim" },
    -- Load before the keys are pressed: lazy's key stub is an expr mapping, and
    -- litee creates its help buffer on require, which fails under textlock (E565).
    event = "LspAttach",
    opts = {
        on_open = "panel",
        map_resize_keys = false,
    },
    keys = {
        {
            "<leader>li",
            vim.lsp.buf.incoming_calls,
            desc = "Incoming call tree",
        },
        {
            "<leader>lo",
            vim.lsp.buf.outgoing_calls,
            desc = "Outgoing call tree",
        },
    },
    config = function(_, opts)
        -- litee-calltree.nvim still wraps its call-hierarchy handlers in the
        -- deprecated vim.lsp.with(handler, {}). Temporarily shim it during setup
        -- so LspAttach does not emit a deprecation warning in Neovim 0.12+.
        local orig_with = vim.lsp.with
        vim.lsp.with = function(handler, override_config)
            return function(err, result, ctx, config)
                return handler(err, result, ctx, vim.tbl_deep_extend("force", config or {}, override_config or {}))
            end
        end
        local ok, err = pcall(require("litee.calltree").setup, opts)
        vim.lsp.with = orig_with
        if not ok then
            error(err)
        end
    end,
}
