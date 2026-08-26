return {
  "NeogitOrg/neogit",
  lazy = true,
  config = function()
    require("neogit").setup({
      integrations = {
        telescope = true,
        diffview = true,
      }
    })
  end,
  dependencies = {
    "sindrets/diffview.nvim",

  },
  cmd = "Neogit",
  keys = {
    { "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" }
  }
}
