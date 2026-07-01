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
    { "<leader>u", group = "ui" },
    { "<leader>w", group = "window" },
})

-- Telescope
wk.add({
    { "<leader>ff", "<cmd>Telescope find_files<cr>",           desc = "Find Files" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>",            desc = "Live Grep" },
    { "<leader>fB", "<cmd>Telescope buffers<cr>",              desc = "Buffers" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>",            desc = "Help Tags" },
    { "<leader>fr", "<cmd>Telescope oldfiles<cr>",             desc = "Recent Files" },
    { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Document Symbols" },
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

-- Dashboard
wk.add({
    { "<leader>h", function() Snacks.dashboard.open() end, desc = "Dashboard" },
})

-- Misc normal mode
vim.keymap.set("n", "<leader>w", ":update<CR>",  { desc = "Save current buffer" })
vim.keymap.set("v", "<leader>s", ":sort<CR>",    { desc = "Sort highlighted section" })

-- Splits + nav
vim.keymap.set("n", "<leader>vv", "<cmd>vsplit<cr>", { desc = "Vertical Split" })
vim.keymap.set("n", "<leader>vh", "<cmd>split<cr>",  { desc = "Horizontal Split" })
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
