return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        html = {
          on_attach = function(client)
            client.server_capabilities.documentFormattingProvider = false
            client.server_capabilities.documentRangeFormattingProvider = false
          end,
        },
        cssls = {
          on_attach = function(client)
            client.server_capabilities.documentFormattingProvider = false
            client.server_capabilities.documentRangeFormattingProvider = false
          end,
        },
        gopls = {},
        jdtls = {
          flags = { debounce_text_changes = 1000 },
          root_dir = function(fname)
            local util = require("lspconfig.util")
            return util.root_pattern("pom.xml", ".git")(fname)
          end,
          on_attach = function(client)
            client.server_capabilities.documentFormattingProvider = false
            client.server_capabilities.documentRangeFormattingProvider = false
          end,
        },
      },
    },
  },
}
