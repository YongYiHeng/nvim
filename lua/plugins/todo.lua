vim.pack.add({ "https://github.com/folke/todo-comments.nvim" })

require("todo-comments").setup({
    merge_keyboards = false,
    keywords = {
        TODO = { color = "todo_red" },
        NOTE = { color = "note_green" },
    },
    colors = {
        todo_red = { "#ff0000" },
        note_green = { "#00ff00" },
    },
    highlight = {
        before = "",
        keyword = "fg",
        after = "",
        pattern = [[.*<(KEYWORDS)>]],
        comments_only = true,
    },
})
