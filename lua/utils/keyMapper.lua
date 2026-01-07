local keyMapper = function(from, to, map, opts)
	local options = { noremap = true, silent = true }
	local mode = map or "n"

	if opts then
		options = vim.tbl_extend("force", options, opts)
	end
	
	vim.keymap.set(mode, from, to, options)

end

return {mapKey = keyMapper }
