function toggle_term()
    vim.cmd("ToggleTerm")
end

vim.keymap.set("t", "<A-t>", toggle_term, { desc = "Close Terminal" })

return {
    {
        "akinsho/toggleterm.nvim",
        lazy = true,
        cmd = { "ToggleTerm" },
        keys = {
            {
                "<A-t>",
                toggle_term,
                desc = "Open Terminal",
            },
        },
        opts = {
            direction = "horizontal",
        },
    },
}
