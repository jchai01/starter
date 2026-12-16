-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.whichwrap:append("<,>,h,l,[,]")
-- xnoremap p P
-- x for only visual mode
-- reason: https://superuser.com/questions/321547/how-do-i-replace-paste-yanked-text-in-vim-without-yanking-the-deleted-lines
vim.keymap.set("x", "p", "P")

-- easier whole word delete while in insert mode
vim.keymap.set("i", "<C-Del>", "<Esc>lce")
vim.keymap.set("i", "<C-H>", "<C-W>") -- <C-H> is the same as ctrl-backspace, <C-BS>
vim.keymap.set("i", "jk", "<Esc>")
vim.keymap.set("n", "<leader>a", "gg0VG")
vim.g.snacks_animate = false
vim.opt.conceallevel = 0
