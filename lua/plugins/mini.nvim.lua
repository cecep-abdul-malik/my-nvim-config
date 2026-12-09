return {
  "nvim-mini/mini.nvim",
  version = false,
  config = function()
  require("mini.indentscope").setup({
    draw = {
      animation = require("mini.indentscope").gen_animation.none()
    }
  })
    require("mini.clue").setup()
  end
}
