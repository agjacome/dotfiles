vim.api.nvim_create_autocmd('BufWritePre', {
    group = vim.api.nvim_create_augroup('dotfiles', { clear = true }),
    pattern = '*.nix',
    callback = function(event)
        if #vim.lsp.get_clients({ bufnr = event.buf, method = 'textDocument/formatting' }) > 0 then
            vim.lsp.buf.format({ bufnr = event.buf })
        end
    end,
})
