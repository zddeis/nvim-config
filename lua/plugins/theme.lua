return {
  {
    "roerohan/orng.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("orng").setup({
        variant = "dark",
        transparent = true,
        italic_comment = false,
      })
      vim.cmd("colorscheme orng")
    end,
  },
}
