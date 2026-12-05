vim.schedule(function()
  vim.pack.add({
    "https://github.com/stevearc/conform.nvim",
  }, { confirm = false })

  require("conform").setup({
    format_on_save = function()
      -- By setting `lsp_format = "never"`, conform will only format the
      -- file type using the formatter specified in `formatters_by_ft`.
      return { timeout_ms = 30000, lsp_format = "never" }
    end,
    formatters_by_ft = require("settings").conform.formatters_by_ft,
  })
end)
