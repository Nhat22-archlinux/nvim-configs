-- ~/.config/nvim/lua/lsp/web.lua
local lspconfig = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

lspconfig.html.setup{ capabilities = capabilities }
lspconfig.cssls.setup{ capabilities = capabilities }
lspconfig.tsserver = nil  -- bỏ dòng này nếu có
lspconfig.ts_ls.setup{ capabilities = capabilities }

