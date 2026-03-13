local function new_key_display(desc, key, act)
    return {
        icon = "",
        desc = desc,
        key = key,
        key_format = "[%s]",
        key_hl = "Comment",
        action = act,
    }
end

local loaded_lazy = 0

local function lazy_stats()
    local stats = require("lazy").stats()
    return string.format("%d/%d in %.2fms", stats.loaded + loaded_lazy, stats.count, stats.startuptime)
end

local function redraw()
    print(lazy_stats())
    local dashboard = require("dashboard")
    dashboard.opts.config.footer = { "", lazy_stats() }
end

vim.api.nvim_create_autocmd("UIEnter", {
    callback = redraw,
})

return {
    {
        "nvimdev/dashboard-nvim",
        event = "VimEnter",
        opts = {
            theme = "doom",
            hide = {
                statusline = false,
            },
            config = {
                vertical_center = true,
                header = {
                    "NN   NN eeeeeee  ooooo  vv   vv iiiiii mm   mm",
                    "NNN  NN ee      oo   oo vv   vv   ii   mmm mmm",
                    "NNNN NN ee      oo   oo vv   vv   ii   mmmmmmm",
                    "NNNNNNN eeeeee  oo   oo vv   vv   ii   mmmmmmm",
                    "NN NNNN ee      oo   oo  vv vv    ii   mm m mm",
                    "NN  NNN ee      oo   oo   vvv     ii   mm   mm",
                    "NN   NN eeeeeee  ooooo     v    iiiiii mm   mm",
                    "",
                    "        ==============================        ",
                    "",
                },
                center = {
                    new_key_display("New File", "SPC f n", "ene | startinsert"),
                    new_key_display("Find File", "SPC f f", "Telescope find_files"),
                    new_key_display("Grep Text", "SPC f t", "Telescope live_grep"),
                    new_key_display("Neogit", "SPC g", "Neogit"),
                    new_key_display("Lazy", "SPC l", "Lazy"),
                    new_key_display("Quit", "q", "q"),
                },
                footer = {},
            },
        },
    },
}
