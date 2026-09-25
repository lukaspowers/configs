-- vormir.nvim: floating-window recent-file history overlay.
-- Published version of the plugin formerly loaded from a local dev build
-- (module/commands renamed focus -> vormir upstream; keymaps kept as-is).
return {
    "lukaspowers/vormir.nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    config = function()
        require("vormir").setup({})
        vim.keymap.set("n", "<leader>w", "<cmd>VormirToggle<cr>", { desc = "Toggle Vormir overlay" })
        vim.keymap.set("n", "<leader><Right>", "<cmd>VormirNext<cr>", { desc = "Vormir: next in history" })
        vim.keymap.set("n", "<leader><Left>", "<cmd>VormirPrev<cr>", { desc = "Vormir: previous in history" })

        for digit = 0, 9 do
            vim.keymap.set("n", "<leader>" .. digit, function()
                require("vormir").goto_favorite(digit)
            end, { desc = "Vormir: go to favorite " .. digit })
        end
    end,
}
