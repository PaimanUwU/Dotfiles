return {
  {
    "nvim-java/nvim-java",
    cmd = "JavaStart",
    config = function()
      require("java").setup()
      require("lspconfig").jdtls.setup({
        flags = { debounce_text_changes = 1000 },
        root_dir = require("lspconfig.util").root_pattern("pom.xml", ".git"),
        on_attach = function(client)
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end,
      })
    end,
  },
}
