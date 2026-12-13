local execs = {
  "lua_ls",
  "pyright",
  "bashls",
  "jsonls",
  "marksman",
  "rust_analyzer",
  "clangd",
  "fortls",
  "texlab",
}


require("mason").setup {
  ui = {
    border = "rounded",
  },
}
require("mason-lspconfig").setup {
  ensure_installed = execs,
}
