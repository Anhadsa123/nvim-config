if not vim.g.neovide then
  return
end

vim.g.neovide_opacity = 0.64
vim.g.neovide_normal_opacity = 0.64

local FONT_FAMILY = "CommitMono Nerd Font"
local DEFAULT_FONT_SIZE = 12
local MIN_FONT_SIZE = 8
local MAX_FONT_SIZE = 40

local function clamp(size)
  return math.max(MIN_FONT_SIZE, math.min(MAX_FONT_SIZE, math.floor(size)))
end

local function set_font_size(size)
  size = clamp(size)
  vim.g.neovide_font_size = size
  vim.opt.guifont = string.format("%s:h%d", FONT_FAMILY, size)
  print(string.format("Font size: %d", size))
end

set_font_size(DEFAULT_FONT_SIZE)
vim.g.neovide_refresh_rate = 144
vim.api.nvim_create_user_command("FontSize", function(opts)
  local size = tonumber(opts.args)
  if not size then
    vim.notify("FontSize requires a number", vim.log.levels.ERROR)
    return
  end
  set_font_size(size)
end, { nargs = 1 })

vim.api.nvim_create_user_command("FontUp", function()
  set_font_size(vim.g.neovide_font_size + 1)
end, {})

vim.api.nvim_create_user_command("FontDown", function()
  set_font_size(vim.g.neovide_font_size - 1)
end, {})

vim.api.nvim_create_user_command("FontReset", function()
  set_font_size(DEFAULT_FONT_SIZE)
end, {})

vim.api.nvim_create_user_command("FontLaptop", function()
  set_font_size(14)
end, {})

vim.api.nvim_create_user_command("FontMonitor", function()
  set_font_size(17)
end, {})

if vim.g.neovide then
    vim.opt.clipboard = "unnamedplus"

    -- Copy to system clipboard in Visual mode with Ctrl+C
    vim.keymap.set('v', '<C-c>', '"+y')

    -- Paste from system clipboard in Insert mode with Ctrl+V
    vim.keymap.set('i', '<C-v>', '<C-r>+')

    -- Paste from system clipboard in Command mode with Ctrl+V
    vim.keymap.set('c', '<C-v>', '<C-r>+')
end


