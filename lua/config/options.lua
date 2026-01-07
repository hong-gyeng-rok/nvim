local opt = vim.opt

--tab/indent
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true
opt.wrap = false

--search
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

--visual
opt.number = true
opt.relativenumber = false
opt.termguicolors = true
opt.signcolumn = "yes"

--etc
opt.encoding = "UTF-8"
opt.cmdheight = 1
opt.scrolloff = 10
opt.mouse:append("a")

-- Monochrome Highlight Overrides
local green = "#39FF14" -- The fluorescent green color

-- A list of common highlight groups to override
local highlight_groups = {
  "Comment", "String", "Number", "Boolean", "Float", "Character",
  "Function", "Keyword", "Operator", "Type", "Statement", "Conditional", "Repeat",
  "Constant", "Identifier", "PreProc", "Special", "Title", "Todo",
  "Directory", "ErrorMsg", "WarningMsg", "DiagnosticError", "DiagnosticWarn", "DiagnosticInfo", "DiagnosticHint",
  "DiffAdd", "DiffChange", "DiffDelete", "DiffText",
  "LspInlayHint",
}

-- This command runs whenever a colorscheme is loaded
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    -- Set default text and background
    vim.api.nvim_set_hl(0, "Normal", { fg = green, bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { fg = green, bg = "none" })
    vim.api.nvim_set_hl(0, "NormalNC", { fg = green, bg = "none" })

    -- Override all other syntax groups to have the same green foreground
    for _, group in ipairs(highlight_groups) do
      vim.api.nvim_set_hl(0, group, { fg = green })
    end
  end,
})

-- Manually trigger it once in case the colorscheme is already loaded
if vim.g.colors_name then
  vim.cmd("doautocmd ColorScheme " .. vim.g.colors_name)
end
