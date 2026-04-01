return {
    {
        "saadparwaiz1/cmp_luasnip",
        dependencies = { "L3MON4D3/LuaSnip" },
        event = "InsertEnter",
    },
    {
        "L3MON4D3/LuaSnip",
        build = "make install_jsregexp",
        event = "InsertEnter",
        config = function()
            require("luasnip.loaders.from_vscode").lazy_load()
        end,
    },
}
