-- SETUP LSP BUDDY FOR SHOWING CLASS/METHOD/MEMBER INFO IN A SIDE PANEL.
return {
    "lukaspowers/lsp_buddy.nvim",
    name = 'lsp_buddy',
    config = function()
        require('lsp_buddy').setup()

        vim.keymap.set('n', '<leader>i', '<cmd>LspBuddyToggle<CR>', { desc = 'Toggle LSP Buddy panel' })
    end
}
