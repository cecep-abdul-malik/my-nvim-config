local keymap = vim.keymap

-- visual cursor nav
keymap.set({'n', 'v'}, '<Up>', "g<Up>", { noremap = true })
keymap.set({'n', 'v'}, '<Down>', "g<Down>", { noremap = true })
keymap.set('i', '<Up>', "<C-o>g<Up>", { noremap = true })
keymap.set('i', '<Down>', "<C-o>g<Down>", { noremap = true })

-- Annot{Add,Del}
keymap.set('n', 'aa', "<cmd>AnnotAdd<cr>", { noremap = true })
keymap.set('n', 'ad', "<cmd>AnnotDel<cr>", { noremap = true })
