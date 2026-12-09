local M = {}

local cache_path = vim.fn.expand("~/.annot.json")
local ns = vim.api.nvim_create_namespace("annot")

-- Load seluruh cache dari disk
function M.load_cache()
  local f = io.open(cache_path, "r")
  if not f then return {} end
  local raw = f:read("*a")
  f:close()
  return vim.json.decode(raw) or {}
end

-- Simpan seluruh cache ke disk
function M.save_cache(cache)
  local f = io.open(cache_path, "w")
  if not f then return end
  f:write(vim.json.encode(cache))
  f:close()
end

-- Path relatif ke $HOME
function M.relative_path(abs)
  local home = vim.fn.expand("~")
  return abs:gsub("^" .. home .. "/", "")
end

function M.absolute_path(rel)
  return vim.fn.expand("~") .. "/" .. rel
end

vim.api.nvim_set_hl(0, "AnnotLabel", {
  bg = "#ddfd68",   -- atau warna apapun yang kontras di colorscheme kamu
  fg = "#000000",
  bold = true,
})

function M.render(bufnr, file_key, cache)
  vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)
  local entries = cache[file_key] or {}
  for _, entry in ipairs(entries) do
    vim.api.nvim_buf_set_extmark(bufnr, ns, entry.line, 0, {
      virt_lines = {
        { { entry.text, "AnnotLabel" or entry.hl } }
      },
      virt_lines_above = true,
    })
  end
end

function M.add(bufnr)
  local line = vim.api.nvim_win_get_cursor(0)[1] - 1  -- 0-indexed
  local abs = vim.api.nvim_buf_get_name(bufnr)
  local key = M.relative_path(abs)

  vim.ui.input({ prompt = "Anotasi: " }, function(text)
    if not text or text == "" then return end

    local cache = M.load_cache()
    cache[key] = cache[key] or {}
    table.insert(cache[key], { line = line, text = text, hl = "DiagnosticInfo" })
    M.save_cache(cache)
    M.render(bufnr, key, cache)
  end)
end

vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function()
    local bufnr = vim.api.nvim_get_current_buf()
    local abs = vim.api.nvim_buf_get_name(bufnr)
    if abs == "" then return end
    local key = M.relative_path(abs)
    local cache = M.load_cache()
    M.render(bufnr, key, cache)
  end
})

vim.api.nvim_create_user_command("AnnotAdd", function()
  M.add(vim.api.nvim_get_current_buf())
end, {})

function M.del(bufnr)
  local line = vim.api.nvim_win_get_cursor(0)[1] - 1  -- 0-indexed
  local abs = vim.api.nvim_buf_get_name(bufnr)
  local key = M.relative_path(abs)

  local cache = M.load_cache()
  local entries = cache[key]
  if not entries or #entries == 0 then
    vim.notify("Tidak ada anotasi di file ini.", vim.log.levels.WARN)
    return
  end

  -- Cari entry yang cocok dengan baris kursor
  local found = false
  local new_entries = {}
  for _, entry in ipairs(entries) do
    if entry.line == line then
      found = true
      -- skip (hapus)
    else
      table.insert(new_entries, entry)
    end
  end

  if not found then
    vim.notify("Tidak ada anotasi di baris ini.", vim.log.levels.WARN)
    return
  end

  if #new_entries == 0 then
    cache[key] = nil
  else
    cache[key] = new_entries
  end

  M.save_cache(cache)
  M.render(bufnr, key, cache)
end

vim.api.nvim_create_user_command("AnnotDel", function()
  M.del(vim.api.nvim_get_current_buf())
end, {})


return M
