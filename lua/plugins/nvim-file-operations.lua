return {
  {
    "Crysthamus/nvim-file-operations",
    -- Uncomment whichever supported plugin(s) you use
    dependencies = {
      "nvim-neo-tree/neo-tree.nvim",
      -- "nvim-tree/nvim-tree.lua",
      -- "simonmclean/triptych.nvim"
    },
    config = function()
      require("nvim-file-operations").setup()
    end,
  },
}
