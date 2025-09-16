
vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>")
vim.keymap.set("n", "<leader>f", ":NvimTreeFindFile<CR>") -- Nhảy vào file đang mở

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ======================
-- Lưu / Thoát
-- ======================
map("n", "<leader>w", "<cmd>w<CR>", opts)         -- Lưu file
map("n", "<leader>q", "<cmd>tabclose<CR>", opts)  -- Đóng tab hiện tại

-- (Tùy chọn) Thoát toàn bộ
map("n", "<leader>qq", "<cmd>qa<CR>", opts)       -- Quit all

-- Debugging phím tắt
vim.keymap.set('n', '<F5>', function() require'dap'.continue() end)
vim.keymap.set('n', '<F10>', function() require'dap'.step_over() end)
vim.keymap.set('n', '<F11>', function() require'dap'.step_into() end)
vim.keymap.set('n', '<F12>', function() require'dap'.step_out() end)
vim.keymap.set('n', '<Leader>b', function() require'dap'.toggle_breakpoint() end)
vim.keymap.set('n', '<Leader>dr', function() require'dap'.repl.open() end)
vim.keymap.set('n', '<Leader>dl', function() require'dap'.run_last() end)

