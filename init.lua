vim.opt.number         = true
vim.opt.relativenumber = true
vim.opt.clipboard      = "unnamedplus"
vim.opt.termguicolors  = true
vim.opt.signcolumn     = "yes"
vim.opt.updatetime     = 250

vim.opt.completeopt    = { "menu", "menuone", "noselect", "popup" }
vim.o.autocomplete     = true

vim.o.timeout    = true
vim.o.timeoutlen = 50

vim.opt.tabstop     = 4
vim.opt.shiftwidth  = 4
vim.opt.expandtab   = true

-- Keep this one off
vim.opt.smartindent = false

vim.g.mapleader      = " "
vim.g.maplocalleader = " "

vim.opt.mouse      = "a"
vim.opt.ignorecase = true
vim.opt.smartcase  = true
vim.opt.hlsearch   = false
vim.opt.incsearch  = true
vim.opt.scrolloff  = 8

vim.pack.add({
    { src = "https://github.com/rebelot/kanagawa.nvim" },
    { src = "https://github.com/eldritch-theme/eldritch.nvim" },
    { src = "https://github.com/folke/snacks.nvim" },
    { src = "https://github.com/nvim-tree/nvim-web-devicons" },
    { src = "https://github.com/folke/which-key.nvim" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/windwp/nvim-autopairs" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
    { src = "https://github.com/folke/flash.nvim" },
    { src = "https://github.com/echasnovski/mini.surround" },
})

require("keymaps")
require("theme")

require("plugins.themes")
require("plugins.snacks")
require("plugins.which-key")
require("plugins.lsp")
require("plugins.treesitter")
require("plugins.flash")
require("plugins.surround")
require("nvim-autopairs").setup({})

vim.api.nvim_create_autocmd("UIEnter", {
    once = true,
    callback = function() require("theme").apply() end,
})

-- Ye ol' autosave
vim.o.autowriteall = true

vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
    group = vim.api.nvim_create_augroup("AutoSave", { clear = true }),
    callback = function() vim.cmd("silent! update") end,
})
