local M = {}

M.auto = true

function M.is_auto()
  return M.auto
end

function M.label()
  return M.auto and "automatic" or "manual"
end

function M.set(enabled)
  local changed = M.auto ~= enabled
  M.auto = enabled

  if not enabled then
    local ok, cmp = pcall(require, "blink.cmp")
    if ok then
      cmp.hide()
    end
  end

  if changed then
    vim.notify("Completion: " .. M.label(), vim.log.levels.INFO)
  end
end

function M.enable()
  M.set(true)
end

function M.disable()
  M.set(false)
end

function M.toggle()
  M.set(not M.auto)
end

function M.status()
  vim.notify("Completion: " .. M.label(), vim.log.levels.INFO)
end

return M
