local source = {}
local cache = {} -- cwd -> { time = os.time(), items = {...} }

function source.new(opts)
  return setmetatable({ opts = opts or {} }, { __index = source })
end

function source:enabled()
  return vim.bo.filetype == 'gitcommit'
end

function source:get_completions(ctx, callback)
  local cwd = vim.fn.getcwd()

  local function respond(items)
    callback({
      items = items,
      is_incomplete_forward = false,
      is_incomplete_backward = false,
    })
  end

  local c = cache[cwd]
  if c and os.time() - c.time < 60 then
    respond(c.items)
    return function() end
  end

  local proc = vim.system(
    { 'git', 'log', '--format=%B', '-n', '500' }, -- subjek + isi pesan
    { text = true, cwd = cwd },
    function(res)
      vim.schedule(function()
        local items, seen = {}, {}
        for word in (res.stdout or ''):gmatch('[%w_%-]+') do
          if #word >= 3 and not seen[word] then
            seen[word] = true
            items[#items + 1] = {
              label = word,
              kind = vim.lsp.protocol.CompletionItemKind.Text,
            }
          end
        end
        cache[cwd] = { time = os.time(), items = items }
        respond(items)
      end)
    end
  )

  return function() proc:kill(9) end
end

return source
