vim.lsp.config("*", {
  capabilities = require("nvim-file-operations.config").default_capabilities(),
})
vim.lsp.config("gdscript", {
  cmd = vim.lsp.rpc.connect("127.0.0.1", 6005),
})
vim.lsp.config("powershell_es", {
  bundle_path = vim.fn.stdpath("data") .. "/mason/packages/powershell-editor-services",
})
vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      diagnostics = { globals = { 'vim' } },
      workspace = {
        checkThirdParty = false,
        library = vim.api.nvim_get_runtime_file('', true),
      },
      telemetry = { enable = false },
    },
  },
})
vim.lsp.config('dartls', {})


vim.keymap.set('n', 'F', vim.lsp.buf.format)
