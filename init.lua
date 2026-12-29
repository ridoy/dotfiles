-- Must be set before any <leader> mappings
vim.g.mapleader = ' '

-- Terminal.app on macOS 15 has no 24-bit colour, which makes popup text invisible
vim.opt.termguicolors = false

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.errorbells = false
vim.opt.wrap = true

vim.opt.smartindent = true
vim.opt.autoindent = true

vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.shortmess:remove('S')

-- Must run before the FileType autocmds below, so they override the built-in filetype plugins
vim.cmd('filetype plugin indent on')
vim.cmd('syntax on')

local indent = vim.api.nvim_create_augroup('user_indent', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
  group = indent,
  callback = function(args)
    local width = args.match == 'rust' and 4 or 2
    vim.opt_local.tabstop = width
    vim.opt_local.shiftwidth = width
    vim.opt_local.softtabstop = width
    vim.opt_local.expandtab = true
  end,
})

-- Copy to the system clipboard
vim.keymap.set({ 'n', 'v' }, '<leader>y', '"+y')
vim.keymap.set('n', '<leader>Y', 'gg"+yG')

vim.g.coc_global_extensions = { 'coc-tsserver', 'coc-json', 'coc-pyright', 'coc-rust-analyzer', 'coc-go' }
vim.cmd('packadd coc.nvim')

vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.updatetime = 300
vim.opt.signcolumn = 'yes'
vim.opt.laststatus = 2

-- Show coc.nvim status, including extension installation progress
vim.opt.statusline:prepend('%{coc#status()}')

local keyset = vim.keymap.set
function _G.check_back_space()
  local col = vim.fn.col('.') - 1
  return col == 0 or vim.fn.getline('.'):sub(col, col):match('%s') ~= nil
end

-- Trigger completion with Tab and navigate the completion menu
local opts = { silent = true, noremap = true, expr = true, replace_keycodes = false }
keyset('i', '<TAB>', 'coc#pum#visible() ? coc#pum#next(1) : v:lua.check_back_space() ? "<TAB>" : coc#refresh()', opts)
keyset('i', '<S-TAB>', [[coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"]], opts)
keyset('i', '<CR>', [[coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"]], { silent = true, expr = true })

-- Diagnostics and code navigation
keyset('n', '[c', '<Plug>(coc-diagnostic-prev)', { silent = true })
keyset('n', ']c', '<Plug>(coc-diagnostic-next)', { silent = true })
keyset('n', 'gd', '<Plug>(coc-definition)', { silent = true })
keyset('n', 'gy', '<Plug>(coc-type-definition)', { silent = true })
keyset('n', 'gi', '<Plug>(coc-implementation)', { silent = true })
keyset('n', 'gr', '<Plug>(coc-references)', { silent = true })
keyset('n', '<leader>rn', '<Plug>(coc-rename)', { silent = true })
