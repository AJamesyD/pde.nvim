vim.filetype.add({ extension = { jsonl = "jsonl" } })

vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").jsonl = {
      install_info = {
        url = "https://github.com/AJamesyD/tree-sitter-jsonl",
        branch = "mainline", -- NOTE: repo uses "mainline", not "main"
        queries = "queries/jsonl",
      },
    }
  end,
})

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "jsonl" } },
  },
  {
    "Wansmer/treesj",
    opts = function(_, opts)
      local tsj_utils = require("treesj.langs.utils")
      local json = require("treesj.langs.json")

      local overrides = {
        langs = {
          jsonl = tsj_utils.merge_preset(json, {}),
        },
      }

      opts = vim.tbl_deep_extend("force", opts, overrides)
      return opts
    end,
  },
}
