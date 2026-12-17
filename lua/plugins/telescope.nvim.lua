return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    -- optional but recommended
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    "nvim-telescope/telescope-project.nvim",
  },
  config = function()
    local builtin = require('telescope.builtin')
    vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
    vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
    vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
    vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

    local telescope = require("telescope")

    telescope.setup({
      extensions = {
        project = {
          order_by = "recent",
          on_project_selected = function(prompt_bufnr)
            require("telescope._extensions.project.actions")
                .change_working_directory(prompt_bufnr, false)
            vim.cmd("Neotree")
          end,
        },
      },
    })

    telescope.load_extension("project") -- setelah setup

    vim.keymap.set("n", "<leader>fp", function()
      telescope.extensions.project.project({ display_type = "full" })
    end, { desc = "Daftar proyek" })
  end
}
