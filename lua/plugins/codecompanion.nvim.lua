return {} --[[ {
  "olimorris/codecompanion.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    interactions = {
      chat = {
        adapter = {
          name = "gemini",
          model = "gemini-3.5-flash",
        },
        sessions = {
          enabled = true,
          autosave = true,
          continuous_save = true,
          save_dir = vim.fs.joinpath(vim.fn.stdpath("data"), "codecompanion", "sessions"),
        },
      },
      inline = {
        adapter = {
          name = "gemini",
          model = "gemini-3.1-flash-lite",
        },
      },
    },
  },
} ]]
