-- NOTE TO SELF: Perhaps migrate away from this. Kinda defeats some of what vim can be? We shall see.
local mc  = require("multicursor-nvim")
local set = vim.keymap.set

mc.setup()

-- Add / skip cursor above or below
set({ "n", "x" }, "<up>",   function() mc.lineAddCursor(-1)  end)
set({ "n", "x" }, "<down>", function() mc.lineAddCursor(1)   end)
set({ "n", "x" }, "<leader><up>",   function() mc.lineSkipCursor(-1) end)
set({ "n", "x" }, "<leader><down>", function() mc.lineSkipCursor(1)  end)

-- Add / skip by word match
set({ "n", "x" }, "<leader>n", function() mc.matchAddCursor(1)  end)
set({ "n", "x" }, "<leader>s", function() mc.matchSkipCursor(1) end)
set({ "n", "x" }, "<leader>N", function() mc.matchAddCursor(-1) end)
set({ "n", "x" }, "<leader>S", function() mc.matchSkipCursor(-1) end)

-- Mouse stuff while I figure ts out
set("n", "<C-LeftMouse>",   mc.handleMouse)
set("n", "<C-LeftDrag>",    mc.handleMouseDrag)
set("n", "<C-LeftRelease>", mc.handleMouseRelease)

set({ "n", "x" }, "<C-q>", mc.toggleCursor)

-- Layer active only when multiple cursors exist
mc.addKeymapLayer(function(layerSet)
    layerSet({ "n", "x" }, "<left>",     mc.prevCursor)
    layerSet({ "n", "x" }, "<right>",    mc.nextCursor)
    layerSet({ "n", "x" }, "<leader>x",  mc.deleteCursor)
    layerSet("n", "<esc>", function()
        if not mc.cursorsEnabled() then
            mc.enableCursors()
        else
            mc.clearCursors()
        end
    end)
end)

-- Highlight config
local hl = vim.api.nvim_set_hl
hl(0, "MultiCursorCursor",         { reverse = true })
hl(0, "MultiCursorVisual",         { link = "Visual" })
hl(0, "MultiCursorSign",           { link = "SignColumn" })
hl(0, "MultiCursorMatchPreview",   { link = "Search" })
hl(0, "MultiCursorDisabledCursor", { reverse = true })
hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
hl(0, "MultiCursorDisabledSign",   { link = "SignColumn" })
