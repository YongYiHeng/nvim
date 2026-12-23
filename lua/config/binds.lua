vim.g.mapleader = " "
vim.keymap.set("n", "<leader>e", vim.cmd.Ex)

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

vim.keymap.set("n", "<C-c>", "<Esc>")
vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("v", "<C-c>", "<Esc>")
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]])
vim.keymap.set("n", "<leader>vs", ":vsp<CR>")
vim.keymap.set("n", "<leader>nn", ":noh<CR>")
vim.keymap.set("v", "<leader>qq", "<Esc>zq/\\%V")

vim.keymap.set("n", "<leader>db", function()
    vim.system({"cmd.exe", "/c", "start", "", "raddbg.exe"})
end)

vim.keymap.set("n", "<leader>st", function()
	vim.cmd.vnew()
	vim.cmd.term()
	vim.cmd.wincmd("L")
end)

vim.keymap.set("n", "<leader>bb", function()
    vim.cmd("write")
    local results = vim.fn.glob(vim.fn.getcwd() .. "/**/build.bat", false, true)

    if #results > 0 then
        local build_file = results[1] -- use first found
        vim.cmd("botright 15split | terminal " .. build_file)
    else
        vim.notify("build.bat not found in " .. vim.fn.getcwd(), vim.log.levels.WARN)
    end
end, { desc = "Run build.bat" })
