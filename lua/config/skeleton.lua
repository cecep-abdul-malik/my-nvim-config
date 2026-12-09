-- HTML
vim.api.nvim_create_autocmd("BufNewFile", {
  pattern = "*.html",
  callback = function()
    local template = vim.fn.stdpath("config") .. "/skeletons/html.html"
    if vim.fn.filereadable(template) == 1 then
      vim.cmd("0r " .. template)
      vim.cmd("normal! gg")
    end
  end,
})
