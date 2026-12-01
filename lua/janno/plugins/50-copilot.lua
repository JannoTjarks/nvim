local hooks = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "CopilotChat.nvim" and (kind == "install" or kind == "update") then
        vim.system({ "make tiktoken" }, { cwd = ev.data.path }):wait()
    end
end
vim.api.nvim_create_autocmd("PackChanged", { callback = hooks })

vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    -- "https://github.com/zbirenbaum/copilot.lua",
    "https://github.com/CopilotC-Nvim/CopilotChat.nvim",
})
-- require("copilot").setup({})
require("CopilotChat").setup(
    {
        prompts = {
            ChangeRequest = {
                system_prompt =
                'You are very good at describing changes in the sense of ITIL. For this you are seperating all informations structured into several fields: **Short description**, **Description**, **Justification**, **Implemenation Plan**, **Risk  and impact analysis**, **Backout plan** and **Test plan**. Impact analysis in the sense of **negative** Impact, if a issue happens within the Implemenation of the change. The short description MUST be a one-liner, which is short and concise. Feel free to request more informations if needed',
                description = 'Provide text for a change request in the sense of ITIL',
            },
        }
    }
)
