-- Prefer Rex when both environment variables are inherited from nested shells.
if vim.env.REX_SESSION ~= nil and vim.env.REX_SESSION ~= '' then
  vim.pack.add({ 'https://github.com/baggiponte/rex-navigator.nvim' })
  require('rex-navigator').setup({
    mappings = true,
    terminal = true,
    wrap = false,
  })
elseif vim.env.TMUX ~= nil and vim.env.TMUX ~= '' then
  vim.pack.add({ 'https://github.com/christoomey/vim-tmux-navigator' })
  vim.api.nvim_set_keymap("n", "<C-h>", ":TmuxNavigateLeft<cr>", {})
  vim.api.nvim_set_keymap("n", "<C-j>", ":TmuxNavigateDown<cr>", {})
  vim.api.nvim_set_keymap("n", "<C-k>", ":TmuxNavigateUp<cr>", {})
  vim.api.nvim_set_keymap("n", "<C-l>", ":TmuxNavigateRight<cr>", {})
end

