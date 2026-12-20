return {
    "mfussenegger/nvim-dap",
    dependencies = {
        {
            "igorlfs/nvim-dap-view",
            opts = {
                auto_toggle = true,
                windows = {
                    position = "below",
                    size = 0.25,
                },
            },
        },
        {
            "theHamsta/nvim-dap-virtual-text",
            opts = {},
        },
        {
            "jay-babu/mason-nvim-dap.nvim",
            dependencies = { "mason-org/mason.nvim" },
            opts = {
                ensure_installed = { "codelldb" },
                automatic_installation = false,
            },
        },
    },
    keys = {
        { "<leader>Db", function() require("dap").toggle_breakpoint() end, desc = "DAP Toggle Breakpoint" },
        {
            "<leader>DB",
            function()
                require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
            end,
            desc = "DAP Conditional Breakpoint",
        },
        { "<leader>Dc", function() require("dap").continue() end, desc = "DAP Continue" },
        { "<F5>", function() require("dap").continue() end, desc = "DAP Continue" },
        { "<leader>Do", function() require("dap").step_over() end, desc = "DAP Step Over" },
        { "<F10>", function() require("dap").step_over() end, desc = "DAP Step Over" },
        { "<leader>Di", function() require("dap").step_into() end, desc = "DAP Step Into" },
        { "<F11>", function() require("dap").step_into() end, desc = "DAP Step Into" },
        { "<leader>DO", function() require("dap").step_out() end, desc = "DAP Step Out" },
        { "<F12>", function() require("dap").step_out() end, desc = "DAP Step Out" },
        { "<leader>Dl", function() require("dap").run_last() end, desc = "DAP Run Last" },
        { "<leader>Dt", function() require("dap").terminate() end, desc = "DAP Terminate" },
        { "<leader>Dv", "<cmd>DapViewToggle<cr>", desc = "DAP Toggle View" },
    },
}
