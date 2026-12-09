return {
  'saghen/blink.cmp',
  version = '*',
  opts = {
    keymap = { preset = 'enter' },
    completion = {
      documentation = { auto_show = true }, -- Menampilkan dokumentasi otomatis
    },
    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
    },
  },
}

