local languages = {
   "nix",
   "javascript",
   "bash",
   "json",
   "lua",
   "c",
}

require("nvim-treesitter").setup({
   install_dir = vim.fn.stdpath("data") .. "/site",
   ensure_installed = languages,
   highlight = {
      enable = true,
      additional_vim_regex_highlighting = false,
   },
   indent = { enable = true },
   incremental_selection = { enable = true },
})

require("nvim-treesitter").install(languages)

vim.api.nvim_create_autocmd("FileType", {
   pattern = { "<filetype>" },
   callback = function()
      vim.treesitter.start()
   end,
})

vim.api.nvim_create_autocmd("FileType", {
   pattern = { "*" },
   callback = function()
      vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo[0][0].foldmethod = "expr"
   end,
})
