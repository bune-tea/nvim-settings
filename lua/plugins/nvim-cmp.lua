-- LSPのUI設定
return {
    "hrsh7th/nvim-cmp",
    dependencies = {
        "hrsh7th/cmp-nvim-lsp", -- LSPソース
        "hrsh7th/cmp-buffer",   -- バッファ内の単語
        "hrsh7th/cmp-path",     -- ファイルパス
        "L3MON4D3/LuaSnip",     -- スニペットエンジン (必須)
        build = "make install_jsregexp",
        "saadparwaiz1/cmp_luasnip", -- スニペットソース
    },
    config = function()
        local cmp = require("cmp")
        local luasnip = require("luasnip")

        cmp.setup({
            snippet = {
                expand = function(args)
                    luasnip.lsp_expand(args.body)
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ["<C-p>"] = cmp.mapping.select_prev_item(), -- 候補を上に移動
                ["<C-n>"] = cmp.mapping.select_next_item(), -- 候補を下に移動
                ["<C-y>"] = cmp.mapping.confirm({ select = false }), -- Enterで確定
                ["<C-e>"] = cmp.mapping.abort(), -- 補完をキャンセルして閉じる
                ["<CR>"] = cmp.mapping(function(fallback)
                    fallback() -- 補完メニューが出ていても常に通常の改行を行う
                end, { "i", "s" }),
                ["<C-Space>"] = cmp.mapping.complete(),     -- 補完メニューを出す
            }),
            sources = cmp.config.sources({
                { name = "nvim_lsp" }, -- LSPからの候補
                { name = "luasnip" },  -- スニペット
            }, {
                { name = "buffer" },   -- バッファ内の単語
                { name = "path" },     -- パス
            }),
        })
    end,
}
