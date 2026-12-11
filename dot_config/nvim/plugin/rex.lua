-- Prefer Rex when both environment variables are inherited from nested shells.
if vim.env.REX_BLOCK ~= nil and vim.env.REX_BLOCK ~= '' then
  -- Temporary fork for https://github.com/baggiponte/rex-navigator.nvim/pull/16 (REX_BLOCK support).
  -- Switch back to 'https://github.com/baggiponte/rex-navigator.nvim' once merged.
  vim.pack.add({
    {
      src = 'https://github.com/RicardoRyn/rex-navigator.nvim',
      version = 'e49612d5ebaf649fbef82cb3f3b7bc04372af064',
    },
  })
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

