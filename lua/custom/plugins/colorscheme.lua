-- Solarized colorscheme. Loaded after init.lua's tokyonight, so this wins.

vim.pack.add { 'https://github.com/maxmx03/solarized.nvim', 'https://github.com/f-person/auto-dark-mode.nvim' }

vim.o.background = 'dark'
vim.cmd.colorscheme 'solarized'

-- Follows the macOS appearance, so a toggle from outside (bh-theme) reaches running instances.
require('auto-dark-mode').setup { update_interval = 1000 }

-- Flip background locally first so the switch is instant; bh-theme moves macOS, ghostty, and claude to match.
local function bh_toggle_theme()
  local mode = vim.o.background == 'dark' and 'light' or 'dark'
  vim.o.background = mode
  vim.system { 'fish', '-c', 'bh-theme ' .. mode }
end
vim.keymap.set('n', '<leader>tc', bh_toggle_theme, { desc = '[T]oggle the [c]olorscheme background' })
vim.keymap.set({ 'n', 'i' }, '<F7>', bh_toggle_theme, { desc = 'Toggle dark/light everywhere' })
