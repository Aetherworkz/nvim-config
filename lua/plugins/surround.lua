-- Default mini.surround mappings start with "s" (sa, sd, sr...), which
-- collides with flash.nvim's "s"/"S" jump keys -- especially with
-- timeoutlen = 50. Remapped onto a "gs" prefix instead.
require("mini.surround").setup({
    mappings = {
        add            = "gsa", -- Add surrounding
        delete         = "gsd", -- Delete surrounding
        replace        = "gsr", -- Replace surrounding
        find           = "gsf", -- Find surrounding (to the right)
        find_left      = "gsF", -- Find surrounding (to the left)
        highlight      = "gsh", -- Highlight surrounding
        update_n_lines = "gsn", -- Update `n_lines`
    },
})
