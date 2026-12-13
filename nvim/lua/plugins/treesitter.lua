local M = {
  "nvim-treesitter/nvim-treesitter",
  -- event = { "BufReadPost", "BufNewFile" },
  -- build = ":TSUpdate",
  dependencies = {
    {
      "nvim-treesitter/nvim-treesitter-textobjects",
      -- event = "VeryLazy",
    },
  },
}


function M.config()
  require("nvim-treesitter.configs").setup {
    ensure_installed = { "c", "cpp", "python", "lua", "rust" }, -- put the language you want in this array
    ignore_install = { "" },
    sync_install = false,
    highlight = {
      enable = true,
      -- disable = { "markdown" },
      additional_vim_regex_highlighting = false,
    },
    auto_install = true,
    modules = {},
    indent = {
      enable = true,
      disable = { "yaml" },
    },
    autopairs = { enable = true },
    textobjects = {
      select = {
        enable = true,
        lookahead = true,
        keymaps = {
          -- You can use the capture groups defined in textobjects.scm
          ["af"] = "@function.outer",
          ["if"] = "@function.inner",
          ["ac"] = "@class.outer",
          -- You can optionally set descriptions to the mappings (used in the desc parameter of
          -- nvim_buf_set_keymap) which plugins like which-key display
          ["ic"] = { query = "@class.inner", desc = "Select inner part of a class region" },
          -- You can also use captures from other query groups like `locals.scm`
          ["as"] = { query = "@scope", query_group = "locals", desc = "Select language scope" },
        },
        -- You can choose the select mode (default is charwise 'v')
        --
        -- Can also be a function which gets passed a table with the keys
        -- * query_string: eg '@function.inner'
        -- * method: eg 'v' or 'o'
        -- and should return the mode ('v', 'V', or '<c-v>') or a table
        -- mapping query_strings to modes.
        selection_modes = {
          ['@parameter.outer'] = 'v', -- charwise
          ['@function.outer'] = 'V', -- linewise
          ['@class.outer'] = '<c-v>', -- blockwise
        },
        -- If you set this to `true` (default is `false`) then any textobject is
        -- extended to include preceding or succeeding whitespace. Succeeding
        -- whitespace has priority in order to act similarly to eg the built-in
        -- `ap`.
        --
        -- Can also be a function which gets passed a table with the keys
        -- * query_string: eg '@function.inner'
        -- * selection_mode: eg 'v'
        -- and should return true or false
        include_surrounding_whitespace = true,
      },
    },
  }
end


-- {
--       select = {
--         enable = true,
--         -- Automatically jump forward to textobj, similar to targets.vim
--         lookahead = true,
--         keymaps = {
--           -- You can use the capture groups defined in textobjects.scm
--           ["af"] = "@function.outer",
--           ["if"] = "@function.inner",
--           ["at"] = "@class.outer",
--           ["it"] = "@class.inner",
--           ["ac"] = "@call.outer",
--           ["ic"] = "@call.inner",
--           ["aa"] = "@parameter.outer",
--           ["ia"] = "@parameter.inner",
--           ["al"] = "@loop.outer",
--           ["il"] = "@loop.inner",
--           ["ai"] = "@conditional.outer",
--           ["ii"] = "@conditional.inner",
--           ["a/"] = "@comment.outer",
--           ["i/"] = "@comment.inner",
--           ["ab"] = "@block.outer",
--           ["ib"] = "@block.inner",
--           ["as"] = "@statement.outer",
--           ["is"] = "@scopename.inner",
--           ["aA"] = "@attribute.outer",
--           ["iA"] = "@attribute.inner",
--           ["aF"] = "@frame.outer",
--           ["iF"] = "@frame.inner",
--         },
--       },
--     }

return M
