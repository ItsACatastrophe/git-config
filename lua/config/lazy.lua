-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
vim.g.mapleader = " "
vim.g.maplocalleader = ","


-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- For plugins/vim-indent-guides.lua
-- Wouldn't work in the lazy config block there for some reason
vim.g.indent_guides_enable_on_vim_startup = 1

-- Sets helm filetype
vim.filetype.add({
  pattern = {
    [".*/templates/.*%.yaml"] = "helm",
  },
})

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    -- import your plugins
    { import = "plugins" },
  },
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
  install = { colorscheme = { "habamax" } },
  -- automatically check for plugin updates
  checker = { enabled = false },
})

vim.cmd.colorscheme "catppuccin"
-- vim.api.nvim_set_keymap('', '<Space>', '<Nop>', { noremap = true, silent = true }) -- Trying to make space leader work in visual mode
vim.api.nvim_set_keymap('n', '<leader>ae', '<cmd>Tab /=<cr>', { noremap = true }) -- Allign equal signs in a paragraph (jank and not great)
vim.api.nvim_set_keymap('n', '<leader>fj', ':%!jq \'.\'<CR>', { noremap = true }) -- Formats JSON via jq

vim.api.nvim_set_keymap('n', '<Leader>yf', ':call setreg(\'+\', expand(\'%:.\') .. \':\' .. line(\'.\'))<CR>', { noremap = true })
-- vim.api.nvim_set_keymap("n", "<Leader>xo", ":e <C-r>+<CR>", { noremap = true, desc = "Go to location in clipboard" }) -- Not really my thing

-- Dap gives some default keys. Going to see how they feel for a bit. Dap also mentions you can bind arrow keys only while you're in a debug session. See readme.
vim.keymap.set('n', '<F5>', function() require('dap').continue() end)
vim.keymap.set('n', '<F10>', function() require('dap').step_over() end)
vim.keymap.set('n', '<F11>', function() require('dap').step_into() end)
vim.keymap.set('n', '<F12>', function() require('dap').step_out() end)
vim.keymap.set('n', '<Leader>b', function() require('dap').toggle_breakpoint() end)
vim.keymap.set('n', '<Leader>B', function() require('dap').set_breakpoint() end)
vim.keymap.set('n', '<Leader>lp', function() require('dap').set_breakpoint(nil, nil, vim.fn.input('Log point message: ')) end)
vim.keymap.set('n', '<Leader>dr', function() require('dap').repl.open() end)
vim.keymap.set('n', '<Leader>dl', function() require('dap').run_last() end)
vim.keymap.set({'n', 'v'}, '<Leader>dh', function()
  require('dap.ui.widgets').hover()
end)
vim.keymap.set({'n', 'v'}, '<Leader>dp', function()
  require('dap.ui.widgets').preview()
end)
vim.keymap.set('n', '<Leader>df', function()
  local widgets = require('dap.ui.widgets')
  widgets.centered_float(widgets.frames)
end)
vim.keymap.set('n', '<Leader>ds', function()
  local widgets = require('dap.ui.widgets')
  widgets.centered_float(widgets.scopes)
end)

-- Remove whitespace from selection
--vim.keymap.set('n', '<leader>rmw', ':luado', { noremap = true }) -- Allign equal signs in a paragraph (jank and not great)

vim.keymap.set('v', '<leader>rmw', [[:s/\s\+$//e<CR>]], { noremap = true, silent = true })
