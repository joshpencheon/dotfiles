-- use system (+ selection) clipboard by default, which will use:
--   pbcopy/pbpaste on macOS or wl-copy/wl-paste on Wayland,
--   otherwise the tmux clipboard if within tmux,
--   otherwise OSC52 sequences if the terminal allows.
vim.opt.clipboard:prepend { "unnamed", "unnamedplus" }

vim.api.nvim_create_autocmd("TextYankPost", {
    pattern = "*",
    callback = function() vim.hl.hl_op({timeout = 500}) end,
    desc = "Visually highlight yanked region",
    group = vim.api.nvim_create_augroup("YankHighlight", {})
})

-- Don't yank as you paste in visual mode:
vim.keymap.set('v', 'p', '"_dP', { silent = true })
