-- LSP servers we want auto-installed and enabled. init.lua sets mason-lspconfig
-- up with automatic_enable = false, so we call setup again here (settings merge)
-- to turn it back on and add our server list.

vim.lsp.config('pyright', {
  settings = {
    pyright = {
      -- Using Ruff's import organizer
      disableOrganizeImports = true,
    },
    python = {
      analysis = {
        -- Ignore all files for analysis to exclusively use Ruff for linting
        ignore = { '*' },
      },
    },
  },
})

require('mason-lspconfig').setup {
  ensure_installed = { 'clangd', 'gopls', 'pyright', 'ts_ls', 'ruff' },
  automatic_enable = true,
}
