vim.opt.termguicolors = true
vim.opt.background = "dark"

vim.cmd.colorscheme("retrobox")
vim.cmd.syntax("on")

-- require("colorizer").setup()

local opts = { noremap = true, silent = true }

---[[
local ccc = require("ccc")
ccc.setup({
  highlighter = {
    auto_enable = true,
    lsp = false
  },
  inputs = {
    ccc.input.rgb,
    ccc.input.okhsl,
    ccc.input.okhsv,
  },
  outputs = {
    ccc.output.hex,
    ccc.output.hex_short,
    ccc.output.css_rgb,
    ccc.output.css_hsl,
    ccc.output.css_oklch,
  },
})
vim.keymap.set({"n", "i"}, "<C-c>", "<cmd>CccPick<cr>", opts)
--]]
