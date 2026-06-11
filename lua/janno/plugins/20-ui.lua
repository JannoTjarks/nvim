local map = require("janno.utils").map

vim.pack.add({ "https://github.com/nvim-tree/nvim-web-devicons" })

vim.pack.add({
    "https://github.com/AndreM222/copilot-lualine",
    "https://github.com/nvim-lualine/lualine.nvim",
})

require("lualine").setup({
    options = {
        icons_enabled = true,
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        disabled_filetypes = {},
        always_divide_middle = true,
    },
    sections = {
        lualine_a = {
            "mode",
        },
        lualine_b = {
            "branch",
            "diff",
            {
                sources = {
                    "diagnostics",
                    "nvim_diagnostic",
                },
                symbols = {
                    error = " ",
                    warn = " ",
                    info = " ",
                    hint = " ",
                },
            },
        },
        lualine_c = {
            "filename",
            "lsp_progress",
        },
        lualine_x = {
            "copilot",
            "filetype",
        },
        lualine_y = {
            "searchcount",
            "progress",
        },
        lualine_z = {
            "location",
        },
    },
    inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = {
            "filename",
        },
        lualine_x = {
            "location",
        },
        lualine_y = {},
        lualine_z = {},
    },
    tabline = {},
    extensions = {},
})

vim.pack.add({ "https://github.com/lukas-reineke/indent-blankline.nvim" })

require("ibl").setup({
    scope = { enabled = false },
})

vim.pack.add({ "https://github.com/folke/which-key.nvim" })

require("which-key").setup({
    plugins = {
        spelling = {
            enabled = false,
        },
    },
})

vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })

require("gitsigns").setup({
    current_line_blame = true,

    on_attach = function(_)
        map("n", "]g", function()
            vim.schedule(function()
                require("gitsigns").next_hunk()
            end)
            return "<Ignore>"
        end, {
            expr = true,
            desc = "Goto previous git hunk",
        })
        map("n", "[g", function()
            vim.schedule(function()
                require("gitsigns").prev_hunk()
            end)
            return "<Ignore>"
        end, {
            expr = true,
            desc = "Goto next git hunk",
        })
    end,
})
