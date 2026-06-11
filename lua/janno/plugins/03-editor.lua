local map = require("janno.utils").map

vim.pack.add({ "https://github.com/christoomey/vim-tmux-navigator" })

map("n", "<c-h>", "<cmd>TmuxNavigateLeft<cr>", {
    desc = "Navigate to the next pane left",
})
map("n", "<c-j>", "<cmd>TmuxNavigateDown<cr>", {
    desc = "Navigate to the next pane down",
})
map("n", "<c-k>", "<cmd>TmuxNavigateUp<cr>", {
    desc = "Navigate to the next pane above",
})
map("n", "<c-l>", "<cmd>TmuxNavigateRight<cr>", {
    desc = "Navigate to the next pane rigth",
})
map("n", "<c-\\>", "<cmd>TmuxNavigatePrevious<cr>", {
    desc = "Navigate to the previous pane",
})

vim.pack.add({ "https://github.com/stevearc/oil.nvim" })

require("oil").setup()
map("n", "-", "<Cmd>Oil<CR>", { desc = "Open parent directory" })

vim.pack.add({ "https://github.com/MagicDuck/grug-far.nvim" })
require("grug-far").setup({})
