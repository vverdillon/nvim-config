local opt = vim.opt -- shortcut for brevity

-- line numbers
opt.relativenumber = true -- show relative line numbers
opt.number = true         -- show the absolute number of the current line when relativenumber is on
vim.opt.softtabstop = 4
-- tabs & indentation
opt.tabstop = 4       -- 4 spaces for tabs
opt.shiftwidth = 4    -- 4 spaces for indent width

opt.expandtab = true  -- convert tabs to spaces (don't feed the troll please ;) )
opt.autoindent = true -- keep the current indentation on the next line

-- search
opt.ignorecase = true -- ignore case when searching
opt.smartcase = true  -- unless the search contains uppercase letters, then it becomes case sensitive
opt.hlsearch = true   -- highlight all matches of the current search

-- cursor line
opt.cursorline = true -- highlight the current line

---------------------------------- appearance ---------------------------------

-- termguicolors is required for modern colorschemes to work
opt.termguicolors = true
opt.background = "dark" -- dark or light depending on your preference
opt.signcolumn = "yes"  -- show an extra column on the left for signs (prevents text from shifting)

-- backspace
opt.backspace = "indent,eol,start" -- allow backspace over indentation, end of line and start of insert

-- clipboard
opt.clipboard = "unnamedplus" -- use the system clipboard by default

-- window splits
opt.splitright = true     -- vertical splits open on the right
opt.splitbelow = true     -- horizontal splits open below

opt.swapfile = false      -- disable the annoying swap file

opt.undofile = true       -- persistent undo (even after closing and reopening a file)

opt.iskeyword:append("-") -- treat words with - as a single word

-- show special characters
opt.list = true
opt.listchars:append({ nbsp = "␣", trail = "•", precedes = "«", extends = "»", tab = "> " })

-- Auto save when leaving insert mode or losing focus
-- `noautocmd` skips BufWritePre, so auto save never triggers formatting:
-- formatting only happens on an explicit save (:w / <C-s>)
vim.api.nvim_create_autocmd({ "InsertLeave", "FocusLost" }, {
    pattern = "*",
    command = "silent! noautocmd wall",
})
