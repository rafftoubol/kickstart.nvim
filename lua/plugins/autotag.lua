-- Auto-close and auto-rename JSX/HTML tags (like VS Code / Zed)
--   typing `<View>`  -> inserts `</View>` after the cursor
--   renaming `<View>` -> updates the matching closing tag
return {
  'windwp/nvim-ts-autotag',
  -- Only load for languages that have tags
  ft = { 'html', 'xml', 'javascript', 'typescript', 'javascriptreact', 'typescriptreact', 'vue', 'svelte', 'astro', 'php', 'markdown' },
  opts = {
    opts = {
      enable_close = true, -- auto-close tags
      enable_rename = true, -- auto-rename the paired tag
      enable_close_on_slash = false, -- don't auto-close when typing `</`
    },
  },
}
