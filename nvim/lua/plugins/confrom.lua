return {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = { "ConformInfo" },

    keys = {
        {
            "<leader>f",
            function()
                require("conform").format({ async = true })
            end,
            mode = { "n", "v" },
            desc = "Format code",
        },
    },

    opts = {
        formatters_by_ft = {
            rust = { "rustfmt" },
            zig = { "zigfmt" },
        },

        default_format_opts = {
            lsp_format = "fallback",
        },

        format_on_save = {
            timeout_ms = 1000,
        },
    },
}
