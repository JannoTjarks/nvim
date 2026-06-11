local map = require("janno.utils").map

vim.pack.add({
    { src = "https://github.com/Vigemus/iron.nvim", version = "master" },
})

require("iron.core").setup({
    config = {
        scratch_repl = true,
        repl_definition = {
            sh = {
                command = { "bash" },
            },
            bash = {
                command = { "bash" },
            },
            ps1 = {
                command = { "pwsh" },
            },
            python = {
                command = { "python3" },
            },
            lua = {
                command = { "luajit" },
            },
        },
        repl_open_cmd = "botright 20 split",
    },
})

map("n", "<leader>rs", "<Cmd>IronRepl<CR>", {
    desc = "Open a REPL for current filetype",
})
map("n", "<leader>rr", "<Cmd>IronRestart<CR>", {
    desc = "Restart the current REPL",
})
map("n", "<leader>sf", "<Cmd>lua require('iron.core').send_file()<CR>", {
    desc = "Sends the whole file to the repl",
})
map("n", "<leader>sl", "<Cmd>lua require('iron.core').send_line()<CR>", {
    desc = "Sends line below the cursor to the repl",
})
map("v", "<leader>sv", "<Cmd>lua require('iron.core').visual_send()<CR>", {
    desc = "Sends the visual selection to the repl",
})

vim.pack.add({ "https://github.com/wakatime/vim-wakatime" })
require("wakatime").setup({
    status_bar_enabled = false,
})

vim.pack.add({
    { src = "https://github.com/obsidian-nvim/obsidian.nvim", version = vim.version.range("*") },
})

require("obsidian").setup({
    legacy_commands = false, -- this will be removed in 4.0.0
    workspaces = {
        {
            name = "personal",
            path = "~/Documents/vaults/janno-personal-notes",
        },
        {
            name = "enercon",
            path = "~/Documents/vaults/janno-enercon-notes",
        },
    },
    ui = {
        enable = false,
    },
    templates = {
        folder = "99 - Templates/",
    },
    daily_notes = {
        folder = "01 - Daily Notes/",
        default_tags = { "daily-notes" },
        template = "daily-notes-template.md",
        workdays_only = true,
    },
})
