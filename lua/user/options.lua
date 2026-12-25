vim.o.backup = false
vim.o.clipboard = "unnamedplus"
vim.opt.completeopt = { "menu", "menuone", "noinsert" }
vim.o.hlsearch = true
vim.o.showmode = false
vim.o.showtabline = 1
vim.o.smartcase = true

-- nvim-ufo related
vim.o.fillchars = [[eob: ,fold: ,foldopen:,foldsep: ,foldclose:]]
-- vim.opt.foldenable = true
-- vim.opt.foldcolumn = "1" -- '0' is not bad
-- vim.opt.foldlevel = 99 -- Using ufo provider need a large value, feel free to decrease the value
-- vim.opt.foldlevelstart = 99
-- nvim-ufo related

vim.o.mouse = "a"
vim.o.smartindent = true
vim.o.ignorecase = true
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.swapfile = false
vim.o.termguicolors = true
vim.opt.guicursor = {
	-- Normal, Visual, Command modes → block cursor with blink
	"n-v-c:block-Cursor/lCursor-blinkwait0-blinkon0-blinkoff0",
	-- Insert, Command-line insert, Visual-ex → vertical bar with blink
	"i-ci-ve:ver25-Cursor/lCursor-blinkwait0-blinkon0-blinkoff0",
	-- Replace, Command-line replace → horizontal bar with blink
	"r-cr:hor20-Cursor/lCursor-blinkwait0-blinkon0-blinkoff0",
	-- Operator-pending → wide horizontal with blink
	"o:hor50-Cursor/lCursor-blinkwait0-blinkon0-blinkoff0",
	"t:block-Cursor/lCursor-blinkwait0-blinkon0-blinkoff0",
}
vim.o.undofile = true
vim.o.updatetime = 250
vim.o.writebackup = false
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.incsearch = true
-- vim.o.colorcolumn = "81"
vim.o.cursorline = false
vim.o.cursorlineopt = "number"
vim.o.number = true
vim.o.numberwidth = 2
vim.opt.shortmess:append("sI")
-- vim.o.signcolumn = "yes"
vim.o.signcolumn = "auto:1-2"
vim.o.timeoutlen = 400
vim.o.wrap = false
vim.o.linebreak = true
vim.o.laststatus = 3 -- https://github.com/neovim/neovim/pull/17266, customization docs
-- vim.opt.fillchars = "eob: "
-- vim.opt.scrolloff = 5
vim.o.sessionoptions = "curdir,folds,globals,help,tabpages,terminal,winsize"
vim.opt.whichwrap:append("<>[]hl")

-- TODO: remove the user command as well if you remove this
vim.o.tabline = "%!v:lua.require('user.utility_functions').my_tab_line()"
