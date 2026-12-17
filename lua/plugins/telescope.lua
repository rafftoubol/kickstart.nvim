-- Fuzzy Finder (files, lsp, etc). Loads on first use: one of the keys below,
-- the :Telescope command, or the first vim.ui.select() prompt.

-- Calls a telescope.builtin picker by name, so the module loads only when used
local function pick(name, opts)
  return function()
    require('telescope.builtin')[name](opts)
  end
end

return {
  'nvim-telescope/telescope.nvim',
  cmd = 'Telescope',
  dependencies = {
    'nvim-lua/plenary.nvim',
    { -- If encountering errors, see telescope-fzf-native README for installation instructions
      'nvim-telescope/telescope-fzf-native.nvim',
      build = 'make',
      cond = function()
        return vim.fn.executable 'make' == 1
      end,
    },
    { 'nvim-telescope/telescope-ui-select.nvim' },
    { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
  },
  init = function()
    -- telescope-ui-select replaces vim.ui.select when Telescope loads. Until
    -- then, this stub loads Telescope on the first call and passes the call on.
    ---@diagnostic disable-next-line: duplicate-set-field
    local builtin_select = vim.ui.select
    local function stub(...)
      require('lazy').load { plugins = { 'telescope.nvim' } }
      -- If the extension did not replace the stub, use Neovim's own prompt
      local select = vim.ui.select == stub and builtin_select or vim.ui.select
      vim.ui.select = select
      return select(...)
    end
    vim.ui.select = stub
  end,
  keys = {
    { '<leader>sh', pick 'help_tags', desc = '[S]earch [H]elp' },
    { '<leader>sk', pick 'keymaps', desc = '[S]earch [K]eymaps' },
    { '<leader>sf', pick 'find_files', desc = '[S]earch [F]iles' },
    { '<leader>ss', pick 'builtin', desc = '[S]earch [S]elect Telescope' },
    { '<leader>sw', pick 'grep_string', desc = '[S]earch current [W]ord' },
    { '<leader>sg', pick 'live_grep', desc = '[S]earch by [G]rep' },
    { '<leader>sd', pick 'diagnostics', desc = '[S]earch [D]iagnostics' },
    { '<leader>sr', pick 'resume', desc = '[S]earch [R]esume' },
    { '<leader>s.', pick 'oldfiles', desc = '[S]earch Recent Files ("." for repeat)' },
    { '<leader><leader>', pick 'buffers', desc = '[ ] Find existing buffers' },
    {
      '<leader>/',
      function()
        require('telescope.builtin').current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
          winblend = 10,
          previewer = false,
        })
      end,
      desc = '[/] Fuzzily search in current buffer',
    },
    { '<leader>s/', pick('live_grep', { grep_open_files = true, prompt_title = 'Live Grep in Open Files' }), desc = '[S]earch [/] in Open Files' },
    {
      '<leader>sn',
      function()
        require('telescope.builtin').find_files { cwd = vim.fn.stdpath 'config' }
      end,
      desc = '[S]earch [N]eovim files',
    },
  },
  config = function()
    require('telescope').setup {
      extensions = {
        ['ui-select'] = {
          require('telescope.themes').get_dropdown(),
        },
      },
    }

    -- Enable Telescope extensions if they are installed
    pcall(require('telescope').load_extension, 'fzf')
    pcall(require('telescope').load_extension, 'ui-select')
  end,
}
