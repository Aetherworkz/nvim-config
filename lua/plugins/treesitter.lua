require("nvim-treesitter").setup()

-- Add/remove languages here as you actually use them
local ensure_installed = {
    "c", "lua", "vim", "vimdoc", "query",
    "rust", "python", "bash",
    "json", "yaml", "markdown", "markdown_inline",
}

require("nvim-treesitter").install(ensure_installed)

-- The `main` branch of nvim-treesitter no longer auto-enables highlighting/
-- indent for you: start it per-buffer when a parser is available.
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("Treesitter", { clear = true }),
    callback = function(args)
        -- Skip scratch/plugin-internal buffers (pickers, dashboards, snacks'
        -- own layout-measurement buffers, etc.) -- they aren't real files
        -- and may carry synthetic filetypes with no parser at all.
        if vim.bo[args.buf].buftype ~= "" then
            return
        end

        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang then
            return
        end

        -- Don't trust language.add()'s return value alone -- some synthetic
        -- filetypes "succeed" there but still fail inside start(). pcall it.
        if not pcall(vim.treesitter.start, args.buf, lang) then
            return
        end

        vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})
