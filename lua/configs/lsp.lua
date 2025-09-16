local lspconfig = require("lspconfig")

lspconfig.pyright.setup({})

-- Tự động format khi lưu
vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})

-- Gán phím Ctrl+F để format
vim.keymap.set("n", "<C-f>", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format code" })

-- Danh sách LSP cần cài
local servers = { "pyright", "clangd", "ts_ls", "html", "cssls", "lua_ls" }

for _, server in ipairs(servers) do
  lspconfig[server].setup({})
end
