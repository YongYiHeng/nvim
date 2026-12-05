vim.pack.add({"https://github.com/stevearc/conform.nvim"})

require("conform").setup({
    formatters_by_ft = {
        c = { "clang_format" },
        cpp = { "clang_format" },
    },

    format_on_save = {
        timeout_ms = 1000,
    },
})

vim.keymap.set({ "n", "v" }, "<leader>jj", function()
    require("conform").format({
        async = true,
        timeout_ms = 1000,
    })
end, { desc = "Format code" })
