local mapKey = require("utils.keyMapper").mapKey

-- plugins/telescope.lua:
return {
        'nvim-telescope/telescope.nvim',
        dependencies = { 'nvim-lua/plenary.nvim' },
        config = function() 
            local builtin = require("telescope.builtin")
            mapKey('<leader>ff', builtin.find_files)
            mapKey('<leader>fg', builtin.live_grep)
            mapKey('<leader>fb', builtin.buffers)
            mapKey('<leader>fh', builtin.help_tags)
        end,
    }
