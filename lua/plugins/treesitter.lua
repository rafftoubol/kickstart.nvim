-- Highlight, edit, and navigate code
return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  build = ':TSUpdate',
  event = { 'BufReadPre', 'BufNewFile' },
  -- [[ Configure Treesitter ]] See `:help nvim-treesitter`
  config = function()
    -- Ensure core parsers are installed
    require('nvim-treesitter').install {
      'bash',
      'c',
      'diff',
      'html',
      'lua',
      'luadoc',
      'markdown',
      'markdown_inline',
      'query',
      'vim',
      'vimdoc',
      'javascript',
      'typescript',
      'tsx',
      'css',
      'json',
    }
    -- Cache the installed list so opening a buffer doesn't kick off an install
    -- check for parsers that are already there.
    local installed = {}
    for _, l in ipairs(require('nvim-treesitter').get_installed()) do
      installed[l] = true
    end
    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        -- Skip plugin-internal UI buffers (fidget, neo-tree, mason, etc.) which
        -- set a filetype but aren't backed by a real file/language, and would
        -- otherwise trigger a "skipping unsupported language" warning.
        if vim.bo[args.buf].buftype ~= '' then
          return
        end

        local ft = vim.bo[args.buf].filetype
        -- Auto-install parser for the current filetype
        local lang = vim.treesitter.language.get_lang(ft)
        if lang and not installed[lang] then
          installed[lang] = true -- only try once per session
          pcall(require('nvim-treesitter').install, { lang })
        end
        -- Enable treesitter highlighting (provided by Neovim in 0.12+)
        pcall(vim.treesitter.start, args.buf)
        -- Enable treesitter indentation (ruby uses vim's regex instead)
        if ft ~= 'ruby' then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
  -- There are additional nvim-treesitter modules that you can use to interact
  -- with nvim-treesitter. You should go explore a few and see what interests you:
  --
  --    - Incremental selection: Included, see `:help nvim-treesitter-incremental-selection-mod`
  --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
  --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
}
