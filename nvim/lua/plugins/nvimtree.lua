-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- optionally enable 24-bit colour
vim.opt.termguicolors = true


local function my_on_attach(bufnr)
  local api = require "nvim-tree.api"

  local function opts(desc)
    return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
  end

  api.config.mappings.default_on_attach(bufnr)

  vim.keymap.set("n", "l", api.node.open.edit, opts "Open")
  vim.keymap.set("n", "h", api.node.navigate.parent_close, opts "Close Directory")
  vim.keymap.set("n", "v", api.node.open.vertical, opts "Open: Vertical Split")
  vim.keymap.del("n", "<C-k>", { buffer = bufnr })
end

local my_icons = require "user.icons"

-- OR setup with some options
require("nvim-tree").setup({
  on_attach=my_on_attach,
  sort = {
    sorter = "case_sensitive",
  },
  sync_root_with_cwd = true,
  actions = {
    open_file = {
      resize_window=true
    }
  },
  view = {
    width = 20,
    preserve_window_proportions = false,
  },
  renderer = {
      add_trailing = false,
      group_empty = false,
      highlight_git = false,
      full_name = false,
      highlight_opened_files = "none",
      root_folder_label = ":t",
      indent_width = 2,
      indent_markers = {
        enable = false,
        inline_arrows = true,
        icons = {
          corner = "└",
          edge = "│",
          item = "│",
          none = " ",
        },
    },
    icons = {
      git_placement = "before",
      padding = " ",
      symlink_arrow = " ➛ ",
      glyphs = {
        default = my_icons.ui.Text,
        symlink = my_icons.ui.FileSymlink,
        bookmark = my_icons.ui.BookMark,
        folder = {
          arrow_closed = my_icons.ui.ChevronRight,
          arrow_open = my_icons.ui.ChevronShortDown,
          default = my_icons.ui.Folder,
          open = my_icons.ui.FolderOpen,
          empty = my_icons.ui.EmptyFolder,
          empty_open = my_icons.ui.EmptyFolderOpen,
          symlink = my_icons.ui.FolderSymlink,
          symlink_open = my_icons.ui.FolderOpen,
        },
        git = {
          unstaged = my_icons.git.FileUnstaged,
          staged = my_icons.git.FileStaged,
          unmerged = my_icons.git.FileUnmerged,
          renamed = my_icons.git.FileRenamed,
          untracked = my_icons.git.FileUntracked,
          deleted = my_icons.git.FileDeleted,
          ignored = my_icons.git.FileIgnored,
        },
      },
    },
    special_files = { "Cargo.toml", "Makefile", "README.md", "readme.md" , "CMakeLists.txt"},
    symlink_destination = true,
  },
  filters = {
    dotfiles = true,
  },
  update_focused_file = {
    enable = true,
    debounce_delay = 15,
    update_root = true,
    ignore_list = {},
  },
})
