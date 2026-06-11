local hooks = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "telescope-fzf-native.nvim" and (kind == "install" or kind == "update") then
        vim.system({ "make" }, { cwd = ev.data.path }):wait()
    end
end
vim.api.nvim_create_autocmd("PackChanged", { callback = hooks })

vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/BurntSushi/ripgrep",
    {
        src = "https://github.com/nvim-telescope/telescope.nvim",
        version = vim.version.range("0.2.x"),
    },
    "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
    "https://github.com/ANGkeith/telescope-terraform-doc.nvim",
})

require("telescope").setup({})
require("telescope").load_extension("fzf")
require("telescope").load_extension("terraform_doc")

local map = require("janno.utils").map
local builtin = require("telescope.builtin")

map("n", "<leader>ff", builtin.find_files, { desc = "Lists files, respects .gitignore" })
map("n", "<leader>fl", builtin.git_files, {
    desc = "Fuzzy search through the output of git ls-files command, respects .gitignore",
})
map("n", "<leader>fg", builtin.live_grep, {
    desc = "Search for a string and get results live as you type, respects .gitignore.",
})
map("n", "<leader>fw", builtin.grep_string, {
    desc = "Searches for the string under your cursor in your current working directory",
})
map("n", "<leader>fb", builtin.buffers, { desc = "Lists open buffers in current neovim instance" })
map(
    "n",
    "<leader>fq",
    builtin.quickfix,
    { desc = "Lists items in the quickfix list, jumps to location on <cr>" }
)
map("n", "<leader>fh", builtin.help_tags, { desc = "Lists available help tags" })
map(
    "n",
    "<leader>fD",
    builtin.diagnostics,
    { desc = "Lists Diagnostics for all open buffers or a specific buffer" }
)
map("n", "<leader>fd", builtin.lsp_definitions, {
    desc = "Goto the definition of the word under the cursor, if there's only one, otherwise show all options in Telescope",
})
map("n", "<leader>fr", builtin.lsp_references, {
    desc = "Lists LSP references for word under the cursor, jumps to reference on `<cr>`",
})
map("n", "<leader>fGs", builtin.git_status, {
    desc = "Lists git status for current directory",
})
map("n", "<leader>fGb", builtin.git_branches, {
    desc = "List branches for current directory, with output from `git log --oneline` shown in the preview window",
})
map("n", "<leader>fGc", builtin.git_commits, {
    desc = "Lists commits for current directory with diff preview",
})

map("n", "<leader>fta", "<cmd>Telescope terraform_doc full_name=hashicorp/azurerm<cr>", {
    desc = "Lists commits for current directory with diff preview",
})
map("n", "<leader>fte", "<cmd>Telescope terraform_doc full_name=hashicorp/azuread<cr>", {
    desc = "Lists commits for current directory with diff preview",
})
