-- SETUP LANGUAGE SERVERS FOR DIFFERENT LANGUAGES.
-- Server defaults (cmd, filetypes, root markers) come from nvim-lspconfig's
-- lsp/*.lua files; only the overrides we care about are set here.

-- Keymaps and highlighting for any buffer an LSP attaches to. Done with an
-- LspAttach autocmd rather than `on_attach`, so lspconfig's own per-server
-- on_attach (e.g. :LspClangdSwitchSourceHeader) keeps working.
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
    callback = function(args)
        local bufnr = args.buf
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        local opts = { buffer = bufnr }

        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)

        -- Highlight reoccurring words in the same file.
        if client and client:supports_method("textDocument/documentHighlight") then
            local group = vim.api.nvim_create_augroup("LspDocumentHighlight", { clear = false })
            vim.api.nvim_clear_autocmds({ buffer = bufnr, group = group })

            vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
                group = group,
                buffer = bufnr,
                callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd("CursorMoved", {
                group = group,
                buffer = bufnr,
                callback = vim.lsp.buf.clear_references,
            })
        end
    end,
})

-- Show error message window when hovering over an error.
vim.api.nvim_create_autocmd("CursorHold", {
    group = vim.api.nvim_create_augroup("UserDiagnosticFloat", { clear = true }),
    callback = function()
        vim.diagnostic.open_float(nil, { focus = false })
    end,
})

return {
    "neovim/nvim-lspconfig",
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
        -- Shared by every server: advertise nvim-cmp's completion capabilities.
        vim.lsp.config('*', {
            capabilities = require('cmp_nvim_lsp').default_capabilities(),
        })

        vim.lsp.config('lua_ls', {
            settings = {
                Lua = {
                    workspace = {
                        checkThirdParty = false,
                    },
                    telemetry = {
                        enable = false,
                    },
                },
            },
        })

        vim.lsp.config('pyright', {
            settings = {
                python = {
                    analysis = {
                        autoSearchPaths = true,
                        diagnosticMode = "openFilesOnly",
                        useLibraryCodeForTypes = true
                    }
                }
            },
        })

        vim.lsp.config('clangd', {
            cmd = {
                'clangd',
                '--background-index',
                '--clang-tidy',
                '--completion-style=detailed'
            },
        })

        vim.lsp.config('sourcekit', {
            filetypes = { 'swift' },
            root_markers = { 'buildServer.json', 'Package.swift', '.git' },
        })

        -- Only enable servers whose binary is installed, so a machine missing
        -- one doesn't log "is not executable" errors.
        for _, server in ipairs({ 'lua_ls', 'clangd', 'pyright', 'ts_ls', 'gopls', 'sourcekit' }) do
            local cmd = vim.lsp.config[server].cmd
            if type(cmd) == 'function' or vim.fn.executable(cmd[1]) == 1 then
                vim.lsp.enable(server)
            end
        end
    end
}
