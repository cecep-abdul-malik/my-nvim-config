vim.lsp.config("*", {
  capabilities = require("nvim-file-operations.config").default_capabilities(),
})


vim.lsp.config("gdscript", {
  cmd = vim.lsp.rpc.connect("127.0.0.1", 6005),
})

vim.lsp.enable("gopls")

vim.lsp.config("powershell_es", {
  bundle_path = vim.fn.stdpath("data") .. "/mason/packages/powershell-editor-services",
})
vim.lsp.enable("powershell_es")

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
vim.lsp.enable('lua_ls')


vim.keymap.set('n', 'F', vim.lsp.buf.format)


local ft_to_server = {
  racket = "racket_langserver",
  gdscript = "gdscript",
}

vim.api.nvim_create_user_command("LspStart", function()
  local server = ft_to_server[vim.bo.filetype]
  if not server then
    vim.notify('Tidak ada mapping LSP untuk filetype ini', vim.log.levels.WARN)
    return
  end
  vim.lsp.enable(server)
  vim.cmd('doautocmd FileType')
end, {})

vim.api.nvim_create_user_command("LspStop", function()
  for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
    vim.lsp.enable(client.name, false)
  end
end, {})


--[[ -- Mengatur perilaku menu pop-up completion
vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }

-- Mengaktifkan LSP auto-completion saat server terhubung ke buffer
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
  end,
})
]]
