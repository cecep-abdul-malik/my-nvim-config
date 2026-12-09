-- Draw
vim.api.nvim_create_user_command('Draw', function(opts)
  vim.cmd('w')
  if opts.args ~= '' then
    vim.cmd(opts.args)
  end
  vim.cmd('!pkill -SIGUSR1 feh')
end, { nargs = '*' })
