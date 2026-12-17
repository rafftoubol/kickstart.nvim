return {
  'nvim-neo-tree/neo-tree.nvim',
  branch = 'v3.x',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
    'nvim-tree/nvim-web-devicons', -- optional, but recommended
  },
  keys = {
    { '<leader>l', '<cmd>Neotree toggle<cr>', desc = 'Toggle Neo-tree' },
  },
  -- NOTE: `lazy = false` here would force neo-tree to load at startup, defeating
  -- the point of the `keys` trigger above. Leave it unset so `keys` controls loading.
  opts = {
    enable_git_status = true,
    window = {
      position = 'right',
    },
  },
}
