vim.keymap.set("n", "<C-/>", "gcc", { remap = true, desc = "Toggle comment line" })
vim.keymap.set("n", "<C-_>", "gcc", { remap = true, desc = "Toggle comment line" })
vim.keymap.set("v", "<C-/>", "gc", { remap = true, desc = "Toggle comment selection" })
vim.keymap.set("v", "<C-_>", "gc", { remap = true, desc = "Toggle comment selection" })
vim.keymap.set("n", "<leader><Left>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<leader><Down>", "<C-w>j", { desc = "Move to bottom window" })
vim.keymap.set("n", "<leader><Up>", "<C-w>k", { desc = "Move to top window" })
vim.keymap.set("n", "<leader><Right>", "<C-w>l", { desc = "Move to right window" })

