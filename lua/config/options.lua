local opt = vim.opt

opt.number = true
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 2
opt.autoindent = true
opt.smartindent = true
opt.list = true
opt.listchars = {
  tab = '→ ',
  trail = '·',
  nbsp = '␠',
  space = '·'
}

opt.clipboard = 'unnamedplus'
opt.shell = 'powershell'
