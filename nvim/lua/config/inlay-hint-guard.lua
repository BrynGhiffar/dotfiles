-- Workaround for a long-standing Neovim bug (neovim/neovim#39772,
-- neovim/neovim#36318): when an inlay hint response races with a buffer
-- edit, the built-in inlay hint decoration provider passes a stale column
-- to nvim_buf_set_extmark, which throws
--   Invalid 'col': out of range  (vim/lsp/inlay_hint.lua, on_win)
-- and inlay hints stop working for the session.
--
-- This wraps the LSP capability decoration provider (namespace
-- 'nvim.lsp.capability') in pcall, so a broken redraw is skipped and the
-- next redraw retries, instead of the error escaping. Harmless on versions
-- without the bug; remove this file once Neovim bounds-checks the column.
local api = vim.api

local M = {
  guarded = {}, ---@type table<integer, boolean>
  warned = false,
}

local function guard(fn)
  if type(fn) ~= 'function' then
    return fn
  end
  return function(...)
    local ok, res = pcall(fn, ...)
    if not ok then
      if not M.warned then
        M.warned = true
        vim.notify(
          ('inlay hints: skipped a broken redraw (known Neovim bug, neovim#39772): %s')
            :format(tostring(res):match('[^\n]+') or res),
          vim.log.levels.WARN
        )
      end
      return nil
    end
    return res
  end
end

-- exported for tests
M.guard = guard

local raw_set_provider = api.nvim_set_decoration_provider

api.nvim_set_decoration_provider = function(ns, opts)
  if opts and not M.guarded[ns] then
    for name, id in pairs(api.nvim_get_namespaces()) do
      if id == ns and name == 'nvim.lsp.capability' then
        M.guarded[ns] = true
        for _, key in ipairs({ 'on_start', 'on_win', 'on_line', 'on_end' }) do
          opts[key] = guard(opts[key])
        end
        break
      end
    end
  end
  return raw_set_provider(ns, opts)
end

return M
