-- Define leader key as space key
vim.g.mapleader = " "

local keymap = vim.keymap.set

-- Clear the search highlight
keymap("n", "<leader>nh", ":nohl<CR>", { desc = "Clear the search highlight" })

-- fast vertical movement: CTRL + arrow => move 4 lines
keymap("n", "<C-Up>", "4k", { desc = "Fast move up" })
keymap("n", "<C-Down>", "4j", { desc = "Fast move down" })
keymap("i", "<C-Up>", "<ESC>4k", { desc = "Fast move up in insert mode" })
keymap("i", "<C-Down>", "<ESC>4j", { desc = "Fast move down in insert mode" })

-------------------------------- Text movement --------------------------------

-- I moves the selected text up in visual mode (entered with v)
keymap("v", "<S-i>", ":m .-2<CR>==", { desc = "Move selected text up in visual mode" })
-- K moves the selected text down in visual mode (entered with v)
keymap("v", "<S-k>", ":m .+1<CR>==", { desc = "Move selected text down in visual mode" })

-- I moves the selected text up in visual line mode (entered with V)
keymap("x", "<S-i>", ":move '<-2<CR>gv-gv", { desc = "Move selected text up in visual line mode" })
-- K moves the selected text down in visual line mode (entered with V)
keymap("x", "<S-k>", ":move '>+1<CR>gv-gv", { desc = "Move selected text down in visual line mode" })

------------------------------ Window navigation ------------------------------

-- Switch window with Ctrl + direction instead of Ctrl-w + direction
keymap("n", "<C-h>", "<C-w>h", { desc = "Move cursor to the left window" })
keymap("n", "<C-j>", "<C-w>j", { desc = "Move cursor to the window below" })
keymap("n", "<C-k>", "<C-w>k", { desc = "Move cursor to the window above" })
keymap("n", "<C-l>", "<C-w>l", { desc = "Move cursor to the right window" })

-- Buffer navigation
keymap("n", "<S-l>", ":bnext<CR>", { desc = "Go to next buffer" })
keymap("n", "<S-h>", ":bprevious<CR>", { desc = "Go to previous buffer" })

------------------------------------ Save -------------------------------------
keymap("n", "<C-s>", ":w<CR>", { desc = "Save file" })
-- save under a new name
keymap("n", "<C-S-s>", ":saveas ", { desc = "Save file under a new name" })

-------------------------------- Update File ----------------------------------

keymap("n", "<F5>", ":e<CR>G", { desc = "Reload file and go to its end" })

------------------------------- Session Manager -------------------------------
----- load the session for the current directory
keymap("n", "<leader>ls", function()
    require("persistence").load()
end, { desc = "Load the session for the current directory" })

-- select a session to load
keymap("n", "<leader>lS", function()
    require("persistence").select()
end, { desc = "Select a session to load" })

-- load the last session
keymap("n", "<leader>ll", function()
    require("persistence").load({ last = true })
end, { desc = "Load the last session" })

-- stop Persistence => session won't be saved on exit
keymap("n", "<leader>ld", function()
    require("persistence").stop()
end, { desc = "Stop Persistence => session won't be saved on exit" })

------------------------------- File Explorer ---------------------------------

keymap("n", "<leader>e", ":Neotree<CR>", { desc = "Open the file explorer" })
