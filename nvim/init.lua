require("config.lazy")

-- vim global opts
vim.o.number = true
vim.o.relativenumber = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.shell = "zsh"
vim.o.scrolloff = 15
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.expandtab = true
vim.o.spell = true
vim.o.spelllang = "en_gb"

-- vimtex
vim.g.vimtex_view_method = "zathura"
vim.g.vimtex_compiler_latexmk = {
    aux_dir = "aux",
    out_dir = "out",
}
