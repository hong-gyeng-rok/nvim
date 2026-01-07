return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    -- The setup call should be inside the config function
    require'nvim-treesitter.configs'.setup {
      -- A list of parser names, or "all"
      ensure_installed = { "lua", "html", "css", "javascript" },

      -- Install parsers synchronously (only applied to `ensure_installed`)
      sync_install = false,

      -- Automatically install missing parsers when entering buffer
      auto_install = true,

      -- I have removed "javascript" from this list as it was also in ensure_installed.
      ignore_install = {},

      highlight = {
        enable = true,

        -- Using a function for more flexibility, e.g. to disable slow treesitter highlight for large files
        disable = function(lang, buf)
            local max_filesize = 100 * 1024 -- 100 KB
            local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
            if ok and stats and stats.size > max_filesize then
                return true
            end
        end,

        -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
        additional_vim_regex_highlighting = false,
      },
    }
  end,
}
