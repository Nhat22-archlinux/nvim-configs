local api = require("nvim-tree.api")

-- Gắn keymap khi mở nvim-tree
local function my_on_attach(bufnr)
  local opts = function(desc)
    return {
      desc = "nvim-tree: " .. desc,
      buffer = bufnr,
      noremap = true,
      silent = true,
      nowait = true,
    }
  end

  -- Mặc định
  api.config.mappings.default_on_attach(bufnr)

  -- Tuỳ chỉnh thêm
  vim.keymap.set("n", "a", api.fs.create, opts("Tạo file/thư mục mới"))
  vim.keymap.set("n", "r", api.fs.rename, opts("Đổi tên"))
  vim.keymap.set("n", "e", api.fs.create, opts("Tạo thư mục")) -- override 'e' nếu bạn muốn vậy 
  vim.keymap.set("n", "t", api.node.open.tab, opts("Mở file trong tab mới"))
  vim.keymap.set("n", "<C-n>", api.tree.toggle, opts("Toggle Tree"))
end

-- Cấu hình nvim-tree
require("nvim-tree").setup({
  on_attach = my_on_attach,
  sort = {
    sorter = "name",
  },
  view = {
    width = 35,
    side = "left",
    preserve_window_proportions = true,
  },
  update_focused_file = {
    enable = true,
    update_root = true,
  },
  renderer = {
    group_empty = true,
    highlight_git = true,
    icons = {
      show = {
        git = true,
        folder = true,
        file = true,
        folder_arrow = true,
      },
    },
  },
  filters = {
    dotfiles = false,
  },
  actions = {
    open_file = {
      quit_on_open = false,
    },
  },
})

