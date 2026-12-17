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

if vim.fn.has("win32") == 1 then
  opt.shell = "pwsh"
  opt.shellcmdflag =
    "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "
    .. "[Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();"
    .. "$PSStyle.OutputRendering='plaintext';"
    .. "$ProgressPreference='SilentlyContinue';"
  opt.shellredir = '2>&1 | %%{ "$_" } | Out-File %s; exit $LastExitCode'
  opt.shellpipe  = '2>&1 | %%{ "$_" } | tee %s; exit $LastExitCode'
  opt.shellquote = ""
  opt.shellxquote = ""
end
