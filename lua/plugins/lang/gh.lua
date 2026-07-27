vim.filetype.add({
  pattern = {
    [".*/.github/workflows/.*%.ya?ml"] = "yaml.ghaction",
    [".*/.github/actions/.*/action%.ya?ml"] = "yaml.ghaction",
  },
})

vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").ghactions = {
      install_info = {
        url = "https://github.com/rmuir/tree-sitter-ghactions",
        queries = "queries",
      },
    }
  end,
})

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "ghactions" } },
  },
  {
    "mfussenegger/nvim-lint",
    opts = { linters_by_ft = { ghaction = { "actionlint" } } },
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "actionlint" } },
  },
}
