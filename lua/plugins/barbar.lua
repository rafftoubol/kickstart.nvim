return {
  'romgrk/barbar.nvim',
  event = 'VeryLazy', -- the tabline appears just after the first screen
  dependencies = {
    'lewis6991/gitsigns.nvim',
    'nvim-tree/nvim-web-devicons',
  },
  init = function()
    vim.g.barbar_auto_setup = false
  end,
  opts = {},
  config = function(_, opts)
    require('barbar').setup(opts)
    vim.keymap.set('n', '<leader>bn', '<Cmd>BufferNext<CR>', { silent = true, desc = 'Next buffer' })
    vim.keymap.set('n', '<leader>bp', '<Cmd>BufferPrevious<CR>', { silent = true, desc = 'Previous buffer' })
    vim.keymap.set('n', '<leader>bc', '<Cmd>BufferClose<CR>', { silent = true, desc = 'Close buffer' })
  end,
}
