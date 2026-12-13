require("user.options")
require("user.keymaps")
require("user.lazy")
require("plugins.navic")
require("plugins.cmp")
require("plugins.lspconfig")
require("plugins.null-ls")
require("plugins.treesitter")
require("plugins.mason")
require("plugins.treesitter-context")
require("plugins.colorscheme")
require("plugins.nvimtree")
require("plugins.autopairs")
require("plugins.telescope")
require("plugins.bufferline")
require('lualine').setup({
  options = {
    theme = "gruvbox",
    disable_filetypes = {
      statusline = { "NvimTree" },
      winbar = { "NvimTree" },
    }
  }
})
require("plugins.gitsigns")
require("plugins.outline")
require('Comment').setup()
-- vim.cmd('source /home/yanis/.config/nvim/vim/ninja.vim')
local group = vim.api.nvim_create_augroup("Markdown LaTeX Wrap Settings", { clear = true })
vim.api.nvim_create_autocmd('BufEnter', {
  pattern = {'*.md', '*.tex'},
  group = group,
  command = 'setlocal wrap'
})
