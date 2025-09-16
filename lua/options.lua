-- File: ~/.config/nvim/lua/options.lua

local opt = vim.opt

-- Số dòng
opt.number = true
opt.relativenumber = true

-- Tab & thụt lề
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

-- Tìm kiếm
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true

-- Giao diện
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.wrap = false
opt.scrolloff = 8
opt.showtabline = 5      -- ✅ Luôn hiển thị thanh tab
-- Clipboard
opt.clipboard = "unnamedplus"

-- Chia cửa sổ
opt.splitright = true
opt.splitbelow = true

-- Chuột
opt.mouse = "a"

-- Dòng lệnh
opt.cmdheight = 1
opt.updatetime = 300

