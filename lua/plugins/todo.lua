vim.pack.add({ "https://github.com/folke/todo-comments.nvim" })

require("todo-comments").setup({
    merge_keyboards = false,
    keywords = {
        TODO = { color = "todo_red" },
    },
    colors = {
        todo_red = { "#ff0000" },
    },
    highlight = {
        before = "",
        keyword = "fg",
        after = "",
        pattern = [[.*<(KEYWORDS)>]],
        comments_only = true,
    },
})

-- local function set_todo_red()
--     vim.api.nvim_set_hl(0, "TodoFgTODO", {
--         fg = "#ff0000",
--         bg = "NONE",
--         bold = false,
--         ctermfg = "Red",
--     })
-- end
--
-- set_todo_red()
--
-- vim.api.nvim_create_autocmd("ColorScheme", {
--     callback = set_todo_red,
-- })
