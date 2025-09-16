-- =======================
-- Neovim Init (clean)
-- =======================

require("options") -- thiết lập cơ bản (số dòng, tab, màu...)
require("keymaps") -- các phím tắt cá nhân
require("plugins") -- cài plugin bằng lazy.nvim
require("theme")   -- theme (tokyonight)

-- Plugin cấu hình riêng
require("plugins.nvimtree") -- cấu hình nvim-tree
require("extras.osc52")     -- clipboard OSC52

-- LSP và Completion
require("lsp.web") -- LSP cho HTML, CSS, JS
require("cmp")     -- cấu hình autocompletion (nvim-cmp)
