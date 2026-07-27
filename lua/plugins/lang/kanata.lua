-- NOTE: queries are owned locally (queries/kanata/) due to upstream regex bug
--   (postsolar/tree-sitter-kanata#1). Don't set `queries` in install_info.
vim.filetype.add({ extension = { kbd = "kanata" } })

vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").kanata = {
      install_info = {
        url = "https://github.com/postsolar/tree-sitter-kanata",
      },
    }
  end,
})

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "kanata" } },
  },
}
