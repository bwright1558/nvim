vim.api.nvim_create_autocmd({ "InsertEnter", "CmdlineEnter" }, {
  once = true,
  group = vim.api.nvim_create_augroup("user_plugins_blink_cmp", { clear = true }),
  callback = function()
    vim.pack.add({
      { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
      "https://github.com/rafamadriz/friendly-snippets",
    }, { confirm = false })

    require("blink.cmp").setup({
      completion = {
        menu = {
          draw = {
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
              { "kind" },
              { "source_name" },
            },
          },
        },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      signature = {
        enabled = true,
      },
    })
  end,
})
