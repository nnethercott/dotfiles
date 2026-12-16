-- Prefer Rex when both environment variables are inherited from nested shells.
-- Newer Rex versions no longer export REX_SESSION, which the plugin requires.
if vim.env.TMUX ~= nil and vim.env.TMUX ~= "" then
	vim.pack.add({ "https://github.com/christoomey/vim-tmux-navigator" })
	vim.api.nvim_set_keymap("n", "<C-h>", ":TmuxNavigateLeft<cr>", {})
	vim.api.nvim_set_keymap("n", "<C-j>", ":TmuxNavigateDown<cr>", {})
	vim.api.nvim_set_keymap("n", "<C-k>", ":TmuxNavigateUp<cr>", {})
	vim.api.nvim_set_keymap("n", "<C-l>", ":TmuxNavigateRight<cr>", {})
else
	vim.pack.add({
		{
			src = "https://github.com/baggiponte/rex-navigator.nvim",
			version = "2119c630f3ec59e2bedafc5e34b211869e2c7594",
		},
	})
	require("rex-navigator").setup({
		mappings = true,
		terminal = true,
		wrap = false,
    terminal_passthrough = { 'fzf' },
	})
end
