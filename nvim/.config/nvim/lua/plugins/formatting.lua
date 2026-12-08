return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        java = { "google-java-format" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        xml = { "xmlformatter", "xmllint" },
        jsp = { "prettier" },
        rust = { "rustfmt" },
        toml = { "taplo" },
      },
      formatters = {
        prettier = {
          args = function(self, ctx)
            if vim.bo[ctx.buf].filetype == "jsp" then
              return { "--stdin-filepath", "$FILENAME", "--parser", "html" }
            end
            return { "--stdin-filepath", "$FILENAME" }
          end,
        },
      },
      format_on_save = {
        timeout_ms = 1000,
        lsp_format = "fallback",
      },
    },
  },
}
