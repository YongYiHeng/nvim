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
-- vim.keymap.set("n", "<C-h>", "<C-w>h")
-- vim.keymap.set("n", "<C-j>", "<C-w>j")
-- vim.keymap.set("n", "<C-k>", "<C-w>k")
-- vim.keymap.set("n", "<C-l>", "<C-w>l")
vim.keymap.set("n", "<leader>vs", ":vsp<CR>")

vim.keymap.set("n", "<leader>db", function()
    vim.system({"raddbg"}, { detach = true })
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
