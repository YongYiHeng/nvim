vim.pack.add({"https://github.com/stevearc/conform.nvim"})

require("conform").setup({
    formatters_by_ft = {
        c = { "clang_format" },
        cpp = { "clang_format" },
    },
})

vim.keymap.set({ "v" }, "<leader>jj", function()
    require("conform").format({
        async = true,
        timeout_ms = 1000,
    })
end, { desc = "Format code" })
