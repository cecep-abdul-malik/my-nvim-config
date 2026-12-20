return {
  "L3MON4D3/LuaSnip",
  version = "v2.*",
  dependencies = { "rafamadriz/friendly-snippets" },
  config = function()
    local ls = require("luasnip")

    ls.config.set_config({
      history = true,                              -- bisa kembali ke tab stop lama
      updateevents = "TextChanged,TextChangedI",   -- update node dinamis saat mengetik
      enable_autosnippets = false,
    })

    -- koleksi komunitas (format VS Code)
    require("luasnip.loaders.from_vscode").lazy_load()

    -- snippet Lua milikmu
    require("luasnip.loaders.from_lua").lazy_load({
      paths = { vim.fn.stdpath("config") .. "/luasnippets" },
    })

    -- ganti pilihan choice_node
    vim.keymap.set({ "i", "s" }, "<C-l>", function()
      if ls.choice_active() then
        ls.change_choice(1)
      end
    end, { desc = "LuaSnip: ganti pilihan" })

    -- lompat antar tab stop
    vim.keymap.set({ "i", "s" }, "<C-k>", function()
      if ls.jumpable(1) then ls.jump(1) end
    end, { desc = "LuaSnip: tab stop berikutnya" })

    vim.keymap.set({ "i", "s" }, "<C-j>", function()
      if ls.jumpable(-1) then ls.jump(-1) end
    end, { desc = "LuaSnip: tab stop sebelumnya" })
  end,
}
