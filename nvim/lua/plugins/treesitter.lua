-- CONFIGURE TREESITTER FOR DIFFERENT PROGRAMMING LANGUAGES.
return {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function()
        require('nvim-treesitter').install({
            'lua', 'c', 'vim', 'vimdoc', 'typescript', 'tsx', 'python', 'go'
        })

        vim.api.nvim_create_autocmd('FileType', {
            callback = function()
                -- Only switch to treesitter indent when a parser exists for
                -- this filetype; otherwise keep the filetype's own indentexpr.
                if pcall(vim.treesitter.start) then
                    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })

    end
}
