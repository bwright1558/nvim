vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
}, { confirm = false })

vim.lsp.enable(require("settings").lsp.servers)
