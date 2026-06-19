-- This is where I set custom stuff
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")

vim.cmd("set number")
vim.cmd("set relativenumber")

vim.cmd("set wrap")
vim.cmd("set linebreak")
vim.cmd("set nolist")

local map = vim.keymap.set

-- unbinds arrow keys, I can't be trusted!
-- I'm a big kid now. I can be trusted!
-- map("n", "<Up>", ":echoe 'You didnt say the magic word!'<CR>")
-- map("n", "<Down>", ":echoe 'You didnt say the magic word!'<CR>")
-- map("n", "<Left>", ":echoe 'You didnt say the magic word!'<CR>")
-- map("n", "<Right>", ":echoe 'You didnt say the magic word!'<CR>")
-- map("i", "<Up>", "<C-o>:echoe 'You didnt say the magic word!'<CR>")
-- map("i", "<Down>", "<C-o>:echoe 'You didnt say the magic word!'<CR>")
-- map("i", "<Left>", "<C-o>:echoe 'You didnt say the magic word!'<CR>")
-- map("i", "<Right>", "<C-o>:echoe 'You didnt say the magic word!'<CR>")
-- map("v", "<Up>", ":<C-u>echoe 'You didnt say the magic word!'<CR>")
-- map("v", "<Down>", ":<C-u>echoe 'You didnt say the magic word!'<CR>")
-- map("v", "<Left>", ":<C-u>echoe 'You didnt say the magic word!'<CR>")
-- map("v", "<Right>", ":<C-u>echoe 'You didnt say the magic word!'<CR>")

-- Map escape because its kind of hard to press
map("i", "jk", [[<C-\><C-n>]])
--map("v", "jk", [[<C-\><C-n>]]) -- Can't decide if I like this.

-- This describes the config structure for plugins: 
-- https://lazy.folke.io/usage/structuring
require("config.lazy")
