local function configure_sainnhe_theme(prefix)
  vim.g[prefix .. '_better_performance'] = 1
  vim.g[prefix .. '_enable_italic'] = 0
  vim.g[prefix .. '_disable_italic_comment'] = 1
  vim.g[prefix .. '_transparent_background'] = 1
end

local last_bg

local function apply_theme_for_background()
  local bg = vim.o.background
  if bg == last_bg then return end
  last_bg = bg
  local target = bg == 'light' and 'edge' or 'sonokai'
  vim.cmd.colorscheme(target)
end

return {
  {
    'preservim/nerdtree',
    cmd = 'NERDTreeToggle',
    keys = {
      {
        '<Leader>n', ':NERDTreeToggle<CR>',
        mode = { 'n', 'x', 's', 'o' },
        remap = true,
        desc = 'Toggle NERDTree',
      },
    },
    init = function()
      vim.g.NERDTreeMinimalUI = 1
      vim.g.NERDTreeAutoDeleteBuffer = 1
    end,
    config = function()
      -- Close the tab when its only remaining window is the tab's NERDTree.
      local group = vim.api.nvim_create_augroup('NERDTree', { clear = true })
      vim.api.nvim_create_autocmd('BufEnter', {
        group = group,
        callback = function()
          local tree = vim.b.NERDTree
          -- NERDTree's isTabTree() checks this same field.
          if vim.fn.winnr('$') == 1 and tree and tree._type == 'tab' then
            vim.cmd.quit()
          end
        end,
      })
    end,
  },
  { 'tpope/vim-fugitive' },
  { 'junegunn/gv.vim', dependencies = { 'tpope/vim-fugitive' } },
  {
    'lewis6991/gitsigns.nvim',
    lazy = false,
    keys = require('dotvim.gitsigns'),
    opts = {},
  },
  {
    'junegunn/vim-easy-align',
    lazy = false,
    keys = {
      { 'ga', '<Plug>(EasyAlign)', mode = { 'n', 'x' }, remap = true, desc = 'EasyAlign' },
    },
  },
  {
    'junegunn/fzf',
  },
  {
    'junegunn/fzf.vim',
    lazy = false,
    dependencies = { 'junegunn/fzf' },
    keys = {
      { '<Leader>f', ':Files<CR>', remap = true, desc = 'Find files' },
      { '<Leader>F', ':Rg<CR>', remap = true, desc = 'Search text' },
    },
    init = function()
      vim.g.fzf_preview_window = { 'down,60%', 'ctrl-/' }
      vim.g.fzf_layout = { window = { width = 0.8, height = 0.9 } }
    end,
  },
  { 'mg979/vim-visual-multi' },
  { 'windwp/nvim-autopairs', opts = {} },
  {
    'sainnhe/edge',
    lazy = false,
    priority = 1000,
    init = function() configure_sainnhe_theme('edge') end,
  },
  {
    'sainnhe/sonokai',
    lazy = false,
    priority = 1000,
    dependencies = { 'sainnhe/edge' },
    init = function() configure_sainnhe_theme('sonokai') end,
    config = function()
      apply_theme_for_background()
      local group = vim.api.nvim_create_augroup('ThemeByBackground', { clear = true })
      vim.api.nvim_create_autocmd('VimEnter', {
        group = group,
        callback = apply_theme_for_background,
      })
      vim.api.nvim_create_autocmd('OptionSet', {
        group = group,
        pattern = 'background',
        callback = apply_theme_for_background,
      })
    end,
  },
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = require('dotvim.treesitter'),
  },
  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
  },
  {
    'nvim-treesitter/nvim-treesitter-context',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    opts = {},
  },
  { 'kylechui/nvim-surround', opts = {} },
  { 'neovim/nvim-lspconfig', config = require('dotvim.lsp') },
}
