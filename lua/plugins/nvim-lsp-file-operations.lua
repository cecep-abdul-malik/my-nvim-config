return {
  {
    "antosha417/nvim-lsp-file-operations",
    -- cmd = 'LFO', -- Uncomment this if you wish to lazy-load by using the `:LFO` user command

    -- Uncomment whichever supported plugin(s) you use
    dependencies = {
      "nvim-neo-tree/neo-tree.nvim",
    --   "nvim-tree/nvim-tree.lua",
    --   "simonmclean/triptych.nvim"
    },
    config = function()
      require("lsp-file-operations").setup()
    end,
  },
}
