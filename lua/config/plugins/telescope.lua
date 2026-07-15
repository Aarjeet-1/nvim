return {
  {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.8',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
    },
    config = function()
      require('telescope').setup {
        pickers = {
          find_files = {
            --      theme = "dropdown",
          }
        },
        extensions = {
          fzf = {}
        }

      }

      require('telescope').load_extension('fzf')
      --require"config.telescope.grep".setup()
    end


  },
}
