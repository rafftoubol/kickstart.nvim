return {
  'supermaven-inc/supermaven-nvim',
  event = 'InsertEnter', -- inline AI completion isn't needed until you start typing
  config = function()
    require('supermaven-nvim').setup {}
  end,
}
