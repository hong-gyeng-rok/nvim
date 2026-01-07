return {
  {
    "nvim-lua/plenary.nvim", -- A utility plugin, often useful
    event = "VimEnter", -- Run this after entering Vim
    config = function()
      -- This autocmd will run whenever a colorscheme is loaded
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "*",
        callback = function()
          -- Key highlight groups to make transparent
          local highlights = {
            "Normal",
            "NormalFloat",
            "NormalNC",
            "EndOfBuffer",
            "SignColumn",
            "LineNr",
            "CursorLineNr",
            "TabLine",
            "TabLineFill",
            "TabLineSel",
          }

          for _, group in ipairs(highlights) do
            vim.api.nvim_set_hl(0, group, { bg = "none" })
          end
        end,
      })

      -- Manually trigger it once in case the colorscheme is already loaded
      -- This ensures it applies on the first load as well
      if vim.g.colors_name then
        vim.cmd("doautocmd ColorScheme " .. vim.g.colors_name)
      end
    end,
  },
}
