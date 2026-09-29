local icons = require("icons")

vim.opt.fileencoding = "utf-8"

-- Set highlight on search
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- Case-insensitive searching UNLESS \C or capital in search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Show line numbers
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.numberwidth = 3
vim.opt.cursorline = true
-- vim.api.nvim_win_set_option(0, "cursorline", true) -- does!

-- Enable mouse mode
vim.opt.mouse = 'a'

-- Sync clipboard between OS and Neovim.
vim.opt.clipboard = 'unnamedplus'

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = vim.fn.expand("~/.vim/undodir")

vim.g.undotree_SplitWidth = 40
vim.g.undotree_WindowLayout = 3 -- set on right side

-- Tagbar settings
vim.g.tagbar_sort = 0
vim.g.tagbar_show_tag_linenumbers = 2
vim.g.tagbar_show_tag_count = 1
vim.g.tagbar_iconchars = { icons.ui.TriangleShortArrowRight, icons.ui.TriangleShortArrowDown }
vim.g.tagbar_wrap = 1
vim.g.tagbar_silent = 1

-- Keep signcolumn on by default
vim.opt.signcolumn = 'yes'

vim.opt.textwidth = 100

-- Decrease update time
vim.opt.updatetime = 50
vim.opt.timeoutlen = 300

-- Set completeopt to have a better completion experience
vim.opt.completeopt = 'menuone,noselect'

vim.opt.termguicolors = true
vim.opt.colorcolumn = "100"
vim.opt.conceallevel = 0
vim.opt.wrap = false

-- vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
--   pattern = { "*.md" },
--   callback = function()
--     vim.opt.conceallevel = 1
--   end
-- })

-- Padding to screen before scroll
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- Set height of popup box
vim.opt.pumheight = 15

vim.opt.ignorecase = true

-- Hide things like --INSERT--
vim.opt.showmode = false

-- Change placement of splits
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Only one status line
vim.opt.laststatus = 3

-- Convert tabs to spaces
vim.opt.expandtab = true

vim.opt.tabstop = 2      -- Number of spaces that a <Tab> in the file counts for
vim.opt.softtabstop = 2  -- Number of spaces to use for a <Tab>
vim.opt.shiftwidth = 2   -- Number of spaces to use for each step of (auto)indent

vim.opt.foldcolumn = '0' -- '0' is not bad
vim.opt.foldlevel = 99   -- Using ufo provider need a large value, feel free to decrease the value
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
vim.opt.fillchars = [[eob: ,fold: ,foldopen:,foldsep: ,foldclose:]]

-- [[ Highlight on yank ]]
local highlight_group = vim.api.nvim_create_augroup('YankHighlight', { clear = true })
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.highlight.on_yank()
  end,
  group = highlight_group,
  pattern = '*',
})

-- Function to disable LSP and syntax for chonky buffers
local function disable_for_large_buffers()
  local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(0))
  if ok and stats and stats.size > 500 * 1024 then -- 500KB
    vim.cmd("syntax off")
    vim.diagnostic.enable(false)
    for _, client in pairs(vim.lsp.get_active_clients({ bufnr = 0 })) do
      vim.lsp.stop_client(client.id)
    end
  end
end

-- Auto trigger on buffer read
vim.api.nvim_create_autocmd({ "BufReadPre", "FileReadPre", "BufEnter" }, {
  callback = disable_for_large_buffers,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.textwidth = 100
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
  end,
})

-- vim.keymap.set('n', 'zR', require('ufo').openAllFolds)
-- vim.keymap.set('n', 'zM', require('ufo').closeAllFolds)
