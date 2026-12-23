vim.pack.add({ "https://github.com/kryptamine/gruber-darker-renaissance" })
vim.pack.add({ "https://github.com/blazkowolf/gruber-darker.nvim" })

require("gruber-darker").setup({
    bold = false,

    italic = {
        strings = false,
        comments = false,
        operators = false,
        folds = false,
    },

    invert = {
        signs = false,
        tabline = false,
        visual = false,
    },
    transparent = false
})

vim.cmd.colorscheme("gruber-darker")
