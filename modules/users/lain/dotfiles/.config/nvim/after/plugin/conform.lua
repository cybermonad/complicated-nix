local format_opts = {
   lsp_format = "fallback",
   timeout_ms = 2000,
}

require("conform").setup({
   formatters = {
      stylua = {
         args = { "--indent-type", "Spaces", "--indent-width", "3", "-" },
      },
   },
   formatters_by_ft = {
      lua = { "stylua" },
      nix = { "injected", "alejandra" },
      javascript = { "prettier" },
      json = { "prettier" },
      jsonc = { "prettier" },
      html = { "prettier" },
      css = { "prettier" },
      sh = { "shfmt" },
      c = { "clang-format" },
   },
   format_on_save = format_opts,
})

vim.keymap.set({ "n" }, "<leader>f", function()
   require("conform").format(format_opts)
end, { desc = "Format buffer" })
