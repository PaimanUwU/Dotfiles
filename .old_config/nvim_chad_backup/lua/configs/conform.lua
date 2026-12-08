local options = {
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
  },

  -- Customizing Prettier to understand JSP files
  formatters = {
    prettier = {
      -- Overrides the default command arguments
      args = function(self, ctx)
        -- If the current file is a JSP file, force the HTML parser
        if vim.bo[ctx.buf].filetype == "jsp" then
          return { "--stdin-filepath", "$FILENAME", "--parser", "html" }
        end
        -- Otherwise, just use Prettier's standard arguments
        return { "--stdin-filepath", "$FILENAME" }
      end,
    },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 1000,
    lsp_format = "fallback",
  },
}

return options
