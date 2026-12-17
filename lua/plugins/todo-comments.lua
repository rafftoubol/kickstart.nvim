-- Highlight todo, notes, etc in comments
return {
  'folke/todo-comments.nvim',
  event = 'VeryLazy', -- highlights appear just after the first screen
  dependencies = { 'nvim-lua/plenary.nvim' },
  opts = { signs = false },
}
