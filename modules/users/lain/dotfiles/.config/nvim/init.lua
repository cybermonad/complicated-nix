vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"

vim.o.cursorline = true
vim.o.scrolloff = 7

vim.o.expandtab = true
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.shiftwidth = 2

vim.o.autoindent = true
vim.o.wrap = true
vim.o.linebreak = true

vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.incsearch = true
vim.opt.fillchars = { eob = " " }

vim.o.swapfile = false

vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_python3_provider = 0

vim.pack.add({
   "https://github.com/nvim-telescope/telescope.nvim.git",
   "https://github.com/maxmx03/solarized.nvim.git",
   -- "https://github.com/vague-theme/vague.nvim.git",
   "https://github.com/neovim/nvim-lspconfig.git",
   -- "https://github.com/nvim-mini/mini.files.git",
   "https://github.com/nvim-lualine/lualine.nvim.git",
   "https://github.com/stevearc/conform.nvim.git",
   "https://github.com/stevearc/oil.nvim.git",
   "https://github.com/nvim-treesitter/nvim-treesitter.git",
   "https://github.com/nvim-tree/nvim-web-devicons.git",
   "https://github.com/sitiom/nvim-numbertoggle.git",
   "https://github.com/nvim-lua/plenary.nvim.git",
})

vim.o.termguicolors = true
vim.o.background = "dark"
vim.cmd.colorscheme("solarized")

vim.lsp.enable({ "lua_ls", "nixd", "clangd" })
-- lua/plugins/lsp.lua (or anywhere after lspconfig is loaded)
vim.lsp.config("clangd", {
   filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
})

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("n", "<leader>o", ":write<CR> :update<CR> :source<CR>")
vim.keymap.set("n", "<leader>w", ":write<CR>")
vim.keymap.set("n", "<leader>q", ":quit<CR>")

vim.keymap.set({ "n", "v" }, "<leader>p", '"+p')
vim.keymap.set({ "n", "v" }, "<leader>P", '"+P')
vim.keymap.set({ "n", "v" }, "<leader>c", '"+y')
vim.keymap.set("n", "<leader>C", '"+yy')
vim.keymap.set({ "n", "v" }, "<leader>x", '"+d')
vim.keymap.set("n", "<leader>X", '"+dd')

vim.keymap.set("i", "<C-Bs>", "<C-W>", { desc = "Delete word with Ctrl + Backspace" })

vim.o.foldcolumn = "1"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true
