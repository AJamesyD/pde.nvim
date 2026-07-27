-- NOTE: monorepo; each grammar lives in its own subdirectory
vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    local parsers = require("nvim-treesitter.parsers")
    parsers.asciidoc = {
      install_info = {
        url = "https://github.com/cathaysia/tree-sitter-asciidoc",
        location = "tree-sitter-asciidoc",
        queries = "tree-sitter-asciidoc/queries",
      },
    }
    parsers.asciidoc_inline = {
      install_info = {
        url = "https://github.com/cathaysia/tree-sitter-asciidoc",
        location = "tree-sitter-asciidoc_inline",
        queries = "tree-sitter-asciidoc_inline/queries",
      },
    }
  end,
})

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "asciidoc", "asciidoc_inline" } },
  },
}
