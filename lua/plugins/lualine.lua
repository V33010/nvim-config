return {
    "nvim-lualine/lualine.nvim",
    config = function()
        require("lualine").setup({
            options = {
                theme = "auto",
            },
            sections = {
                lualine_x = {
                    {
                        function()
                            return " " .. os.date("%I:%M %p")
                        end,
                    },
                    "encoding",
                    "fileformat",
                    "filetype",
                },
            },
        })
    end,
}
-- return {
--     "nvim-lualine/lualine.nvim",
--     config = function()
--         require("lualine").setup({
--             options = {
--                 theme = "auto",
--             },
--         })
--     end,
-- }
