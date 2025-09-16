-- ~/.config/nvim/lua/lazy.lua
-- ====== Cài đặt Lazy.nvim nếu chưa có ======
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- ====== Cài plugin với lazy.setup ======
require("lazy").setup({
  -- 🌙 Giao diện đẹp
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd("colorscheme tokyonight")
    end,
  },

  -- 🌈 Tô màu cú pháp
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
  },

  -- 🧠 LSP
  {
    "neovim/nvim-lspconfig",
  },

  -- ⚡️ Autocomplete chính + phụ
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "onsails/lspkind.nvim",
    },
    config = function()
      require("configs.cmp")
    end,
  },

  -- 🖥 Terminal trong Neovim
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = 15,
        open_mapping = [[<C-t>]],
        direction = "horizontal",
      })
    end,
  },

  -- 🗂 Trình quản lý file
  {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup()
    end,
  },

  -- 📋 Copy qua SSH
  {
    "ojroques/nvim-osc52",
  },

  -- 🤖 Codeium AI Completion
  {
    "Exafunction/windsurf.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "hrsh7th/nvim-cmp",
    },
    config = function()
      require("codeium").setup({
        virtual_text = {
          enabled = true,
          idle_delay = 100,
          default_filetype_enabled = true,
          filetypes = {
            lua = true,
            python = true,
            javascript = true,
            typescript = true,
          },
          map_keys = true,
          accept_fallback = "\t",
        },
        enable_cmp_source = true,
        keymap = {
          accept = "<C-y>",
          next = "<C-j>",
          prev = "<C-k>",
          dismiss = "<C-x>",
        },
      })
    end,
  },

  -- 🧱 Indent line
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = function()
      require("configs.indentline")
    end,
  },

  -- 🧹 Formatter (null-ls)
  {
    "nvimtools/none-ls.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("configs.none-ls")
    end,
  },

  {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    "mfussenegger/nvim-dap-python",
    "theHamsta/nvim-dap-virtual-text",
    "nvim-neotest/nvim-nio",
  }, 
  config = function()
    local dap = require("dap")
    local dapui = require("dapui")
    local dap_python = require("dap-python")

    dapui.setup()
    require("nvim-dap-virtual-text").setup({
      commented = true,
    })

    dap_python.setup("python3") -- hoặc thay bằng đường dẫn venv cụ thể nếu cần

    -- Giao diện dấu breakpoint
    vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "DiagnosticSignError" })
    vim.fn.sign_define("DapBreakpointRejected", { text = "", texthl = "DiagnosticSignError" })
    vim.fn.sign_define("DapStopped", { text = "", texthl = "DiagnosticSignWarn", linehl = "Visual", numhl = "DiagnosticSignWarn" })

    -- Mở/tắt dapui tự động
    dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
    dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
    dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end

    -- Keymap điều khiển
    local opts = { noremap = true, silent = true }
    vim.keymap.set("n", "<leader>db", function() dap.toggle_breakpoint() end, opts)
    vim.keymap.set("n", "<leader>dc", function() dap.continue() end, opts)
    vim.keymap.set("n", "<leader>do", function() dap.step_over() end, opts)
    vim.keymap.set("n", "<leader>di", function() dap.step_into() end, opts)
    vim.keymap.set("n", "<leader>dO", function() dap.step_out() end, opts)
    vim.keymap.set("n", "<leader>dq", function() dap.terminate() end, opts)
    vim.keymap.set("n", "<leader>du", function() dapui.toggle() end, opts)
  end,
  }

})
