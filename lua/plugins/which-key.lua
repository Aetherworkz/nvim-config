local wk = require("which-key")

wk.setup({
    plugins = { spelling = true },
    icons   = { breadcrumb = "»", separator = "➜", group = "+" },
    win     = { border = "rounded" },
})

-- Groups
wk.add({
    { "<leader>b", group = "buffers" },
    { "<leader>f", group = "find" },
    { "<leader>g", group = "git" },
    { "<leader>l", group = "lsp" },
    { "<leader>w", group = "window" },
    { "gs",        group = "surround" },
})

-- Finding stuff
wk.add({
    { "<leader>ff", function() Snacks.picker.files() end,       desc = "Find Files" },
    { "<leader>fg", function() Snacks.picker.grep() end,        desc = "Live Grep" },
    { "<leader>fl", function() Snacks.picker.lines() end,       desc = "Search Lines in Buffer" },
    { "<leader>fB", function() Snacks.picker.buffers() end,     desc = "Buffers" },
    { "<leader>fh", function() Snacks.picker.help() end,        desc = "Help Pages" },
    { "<leader>fr", function() Snacks.picker.recent() end,      desc = "Recent Files" },
    { "<leader>fs", function() Snacks.picker.lsp_symbols() end, desc = "Document Symbols" },
    { "<leader>ft", function() Snacks.terminal.toggle() end,    desc = "Terminal" },
})

-- LSP
wk.add({
    { "<leader>ld", vim.lsp.buf.definition,   desc = "Definition" },
    { "<leader>lr", vim.lsp.buf.references,   desc = "References" },
    { "<leader>la", vim.lsp.buf.code_action,  desc = "Code Action" },
    { "<leader>lR", vim.lsp.buf.rename,       desc = "Rename" },
    { "<leader>lh", vim.lsp.buf.hover,        desc = "Hover" },
    { "<leader>le", vim.diagnostic.open_float, desc = "Line Diagnostics" },
    { "<leader>ls", vim.diagnostic.setloclist, desc = "Diagnostics List" },
    { "<leader>lc", "<cmd>lclose<cr>",        desc = "Close Diagnostics List" },
    { "<leader>l[", function() vim.diagnostic.jump({ count = -1, float = true }) end, desc = "Prev Diagnostic" },
    { "<leader>l]", function() vim.diagnostic.jump({ count =  1, float = true }) end, desc = "Next Diagnostic" },
})

-- Window / splits
wk.add({
    { "<leader>ws", "<cmd>vsplit<cr>", desc = "Split Vertical" },
    { "<leader>wh", "<cmd>split<cr>",  desc = "Split Horizontal" },
})

-- Dashboard
wk.add({
    { "<leader>h", function() Snacks.dashboard.open() end, desc = "Dashboard" },
})

-- Misc normal mode
-- NOTE: autowriteall + the BufLeave/FocusLost autocmd in init.lua already save
-- for you most of the time. This is just a manual "force it now" escape hatch.
vim.keymap.set("n", "<leader>W", ":update<CR>",  { desc = "Save current buffer" })
vim.keymap.set("v", "<leader>s", ":sort<CR>",    { desc = "Sort highlighted section" })

-- Toggle terminal from anywhere, including while typing inside it
-- (leader-based mappings can't fire from terminal-insert mode, since
-- keystrokes there go straight to the shell)
vim.keymap.set({ "n", "t" }, "<C-t>", function() Snacks.terminal.toggle() end, { desc = "Toggle Terminal" })

-- Nav between splits
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

-- Lazygit my beloved
local Snacks = require("snacks")
vim.keymap.set("n", "<leader>gl", function() Snacks.lazygit.log() end, { desc = "Lazygit Log" })
vim.keymap.set("n", "<leader>gg", function() Snacks.lazygit()     end, { desc = "Lazygit" })

-- Buffers / pickification
vim.keymap.set("n", "<leader>bb", function() Snacks.picker.buffers()   end, { desc = "Buffers" })
vim.keymap.set("n", "<leader>bm", function() Snacks.picker.marks()     end, { desc = "Marks" })
vim.keymap.set("n", "<leader>br", function() Snacks.picker.registers() end, { desc = "Registers" })
vim.keymap.set("n", "<leader>.",  function() Snacks.scratch()          end, { desc = "Scratch Buffer" })
