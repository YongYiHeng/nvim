--lsp
vim.lsp.enable({ "lua_ls", "clangd", "pyright"})
vim.diagnostic.config({ virtual_text = true })

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local opts = { buffer = ev.buf, silent = true }
        opts.desc = "Smart rename"
	    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- smart rename
    end,
})
