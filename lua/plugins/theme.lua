-- return
-- {
--     "catppuccin/nvim",
--     name = "catppuccin",
--     priority = 1000,
--     config = function()
--         vim.cmd.colorscheme "catppuccin"
--     end
-- }

-- return {
--     "catppuccin/nvim",
--     name = "catppuccin",
--     priority = 1000,
--     config = function()
--         require("catppuccin").setup({
--             flavour = "mocha", -- Select the flavor
--             transparent_background = false, -- Disable transparency
--             color_overrides = {
--                 mocha = {
--                     -- base = "#0d1117", -- Set the base color
--                     base = "#000000", -- Set the base color
--                     mantle = "#000000", -- Set the mantle color
--                     crust = "#000000", -- Set the crust color
--                 },
--             },
--             custom_highlights = function(colors)
--                 return {
--                     Comment = { fg = "#027702", style = { "italic" } }, -- #fab387 (warm orange-gold)
--                     ["@comment"] = { link = "Comment" },
--                 }
--             end,
--         })
--         vim.cmd.colorscheme("catppuccin") -- Apply the colorscheme
--     end,
-- }
--
--
-- return {
--     "Mofiqul/vscode.nvim",
--     name = "vscode",
--     priority = 1000,
--     config = function()
--         require("catppuccin").setup({
--             flavour = "mocha", -- Select the flavor
--             transparent_background = false, -- Disable transparency
--             color_overrides = {
--                 mocha = {
--                     -- base = "#0d1117", -- Set the base color
--                     base = "#000000", -- Set the base color
--                     mantle = "#000000", -- Set the mantle color
--                     crust = "#000000", -- Set the crust color
--                 },
--             },
--         })
--         vim.cmd.colorscheme("catppuccin") -- Apply the colorscheme
--     end,
-- }

-- return { -- this one works
--     "lunarvim/darkplus.nvim",
--     name = "darkplus",
--     priority = 1000,
--     config = function()
--         vim.cmd.colorscheme("darkplus")
--         local bg_color = "#020202"
--         vim.api.nvim_set_hl(0, "Normal", { bg = bg_color })
--         vim.api.nvim_set_hl(0, "LineNr", { bg = bg_color, fg = "#5c6370" })
--         vim.api.nvim_set_hl(0, "SignColumn", { bg = bg_color })
--     end,
-- }

return {
    "tomasiser/vim-code-dark",
    name = "codedark",
    priority = 1000,
    config = function()
        vim.cmd.colorscheme("codedark")

        -- Using #050505 for a very deep, almost black look
        -- local bg_color = "#171717" -- vscode style
        local bg_color = "#020202"

        vim.api.nvim_set_hl(0, "Normal", { bg = bg_color })
        vim.api.nvim_set_hl(0, "LineNr", { bg = bg_color, fg = "#5c6370" })
        vim.api.nvim_set_hl(0, "SignColumn", { bg = bg_color })

        -- Optional: Match the end-of-buffer lines (the ~ characters)
        vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = bg_color })

        -- Make comments italic (keeps codedark's default #6A9955 green)
        vim.api.nvim_set_hl(0, "Comment", { fg = "#6A9955", italic = true })
        vim.api.nvim_set_hl(0, "@comment", { link = "Comment" })
    end,
}

-- return {
--     "projekt0n/github-nvim-theme",
--     name = "github-theme",
--     lazy = false,
--     priority = 1000,
--     config = function()
--         require("github-theme").setup({
--             options = {
--                 transparent = false,
--                 styles = {
--                     comments = "NONE",
--                 },
--             },
--             palettes = {
--                 github_dark_default = {
--                     bg1 = "#020202", -- Main editor background
--                     bg0 = "#020202", -- Sidebars / floats
--                 },
--             },
--             groups = {
--                 github_dark_default = {
--                     Normal = { bg = "#020202" },
--                     NormalNC = { bg = "#020202" },
--                     NormalFloat = { bg = "#020202" },
--                     EndOfBuffer = { bg = "#020202" },
--                     SignColumn = { bg = "#020202" },
--                 },
--             },
--         })
--
--         vim.cmd("colorscheme github_dark_default")
--     end,
-- }
