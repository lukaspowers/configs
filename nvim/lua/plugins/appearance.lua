-- SETUP EDITOR APPEARANCE/VISUALS.

-- Plugin Setup.
return {
    -- Theme.
    {
        "navarasu/onedark.nvim",
        lazy = false,
        name = "onedark",
        priority = 1000,
        config = function()
            require("onedark").setup({
                -- Style Options: "dark", "darker", "cool", "deep", "warm", "warmer", "light"
                style = "dark",
            })

            vim.cmd.colorscheme "onedark"
            vim.opt.termguicolors = true
        end
    },
    -- Vertical Paragraph Lines.
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        ---@module "ibl"
        ---@type ibl.config
        opts = {
            indent = {
                char = '|'
            }
        },
    }
}
