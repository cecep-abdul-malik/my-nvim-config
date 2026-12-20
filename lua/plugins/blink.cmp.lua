return {
  'saghen/blink.cmp',
  version = '*',
  opts = {
    snippets = { preset = "luasnip" },
    keymap = { preset = 'enter' },
    completion = {
      documentation = { auto_show = true }, -- Menampilkan dokumentasi otomatis
    },
    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
      per_filetype = {
        gitcommit = { 'git_history', 'buffer' },
      },
      providers = {
        git_history = {
          name = 'GitHistory',
          module = 'my.blink_git_history',
          score_offset = 5,
        },
      },
    },
  },
}
