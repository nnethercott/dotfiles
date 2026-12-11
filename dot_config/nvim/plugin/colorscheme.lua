vim.pack.add({
  -- selector
  "https://github.com/nnethercott/themery.nvim",
  -- dependencies
  "https://github.com/rktjmp/lush.nvim",
  -- colors
  "https://github.com/RRethy/base16-nvim",
  "https://gitlab.com/motaz-shokry/gruvbox.nvim",
  "https://github.com/zenbones-theme/zenbones.nvim",
  "https://github.com/datsfilipe/vesper.nvim",
  "https://github.com/shatur/neovim-ayu",
  "https://github.com/metalelf0/black-metal-theme-neovim",
})


vim.api.nvim_set_keymap("n", "<leader>ts", ":Themery<CR>", { desc = "toggle themes" })
-- prevent terminal (Ghostty/OSC 11) from overriding vim.o.background on tmux session switch
pcall(vim.api.nvim_del_augroup_by_name, "nvim.tty")

vim.keymap.set("n", "<leader>t", function()
  vim.o.background = (vim.o.background == "dark") and "light" or "dark"
end, { desc = "toggle themes" })

-- theme setups
-- zenbones
-- https://vimcolorschemes.com/zenbones-theme/zenbones.nvim
local opts = { italic_strings = false }
vim.g.zenbones = opts
vim.g.zenwritten = opts
vim.g.neobones = opts

-- gruvbox
require("gruvbox").setup({
  dark_variant = "soft",
  styles = {
    italic = false,
  },
  -- plugin doesn't recognize mini statusline :(
  before_highlight = function(group, highlight, _)
    if group:match("^MiniStatusline") then
      for k in pairs(highlight) do
        highlight[k] = nil
      end
    end
  end,
})

-- base16-black-metal-gorgoroth
local gorgoroth_overrides = function()
  local hl = vim.api.nvim_set_hl
  hl(0, "DiagnosticVirtualTextError", { fg = "#912222" })
  -- hl(0, "TSComment", { fg = "#6f7b68" })
  -- hl(0, "Comment", { fg = "#6f7b68" })
  hl(0, "Visual", { bg = "#9b8d7f", fg = "#1e1e1e" })
  hl(0, "Search", { bg = "#9b8d7f", fg = "#1e1e1e" })
  hl(0, "PmenuSel", { bg = "#9b8d7f", fg = "#1e1e1e" })
  hl(0, "NormalFloat", { fg = "#c1c1c1", bg = "#121212" })
  hl(0, "CodeDiffLineInsert", { bg = "#1a3a25" })
  hl(0, "CodeDiffLineDelete", { bg = "#3a1c1c" })
end

vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    if vim.g.colors_name == "base16-black-metal-gorgoroth" then
      gorgoroth_overrides()
    end
  end,
})

-- vesper
require('vesper').setup({
  italics = {
    comments = false,  -- Boolean: Italicizes comments
    keywords = false,  -- Boolean: Italicizes keywords
    functions = false, -- Boolean: Italicizes functions
    strings = false,   -- Boolean: Italicizes strings
    variables = false, -- Boolean: Italicizes variables
  },
  overrides = {
    DiffAdd = { bg = "#46452b" },
    DiffDelete = { bg = "#512e2b" },
  },
})

require('ayu').setup({
  mirage = true,
  terminal = true,
  overrides = {},
})

require("black-metal").setup({
  theme = "bathory",
  variant = "dark",
  alt_bg = true,
  -- allow light variants when `trve=false`
  trve = true,
  colored_docstrings = true,
  cursorline_gutter = true,
  dark_gutter = false,
  favor_treesitter_hl = false,
  plain_float = false,
  show_eob = true,
  term_colors = true,
  toggle_variant_key = nil,
  transparent = true,
  code_style = {
    comments = "italic",
    conditionals = "bold",
    functions = "none",
    keywords = "bold",
    keyword_return = "bold",
    variables = "none",
  },
  -- Overrides
  colors = {},
  highlights = {
    IncSearch = { bg = "#d79921", fg = "#3d4042", },
    Visual = { bg = "#3d4042", },
  },
})


-- NOTE: this must be last so that overrides are kept
require("themery").setup({
  themes = {
    "base16-black-metal-gorgoroth",
    "zenbones",
    "neobones",
    "gruvbox",
    "vesper",
    "ayu",
    "bathory-alt",
    "nile-alt",
    "taake-alt",
    "mayhem-alt",
  },
})
