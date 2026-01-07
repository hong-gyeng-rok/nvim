local keyMapper = require("utils.keyMapper").mapKey

return {
	{
		"mason-org/mason.nvim",
		opts = {},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {
			ensure_installed = {
				"lua_ls",
				"ast_grep",
				"cssls",
				"css_variables",
				"cssmodules_ls",
				"eslint",
				"html",
				"jsonls",
				"ts_ls",
				"tailwindcss",
			},
		},
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			"neovim/nvim-lspconfig",
		},
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			local lspconfig = require("lspconfig")
			local servers = {
				"lua_ls",
				"ast_grep",
				"cssls",
				"css_variables",
				"cssmodules_ls",
				"eslint",
				"html",
				"jsonls",
				"ts_ls",
				"tailwindcss",
				"gopls",
			}

			for _, server in ipairs(servers) do
				if lspconfig[server] then
					lspconfig[server].setup({})
				end
			end

			keyMapper("K", vim.lsp.buf.hover)
			keyMapper("<leader>g", vim.lsp.buf.definition)
			keyMapper("<leader>ca", vim.lsp.buf.code_action)
		end,
	},
	{

		"nvimdev/lspsaga.nvim",
		config = function()
			require("lspsaga").setup({
				ui = {
					border = "rounded",
				},
				lightbulb = {
					enable = false, -- 전구 아이콘이 거슬리면 끄세요
				},
			})

			-- lspsaga 전용 단축키 (더 예쁜 팝업)
			vim.keymap.set("n", "<leader>d", "<cmd>Lspsaga show_line_diagnostics<CR>")
			vim.keymap.set("n", "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>")
			vim.keymap.set("n", "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>")
			-- 커서 위치의 단어에 대한 상세 정의/설명 보기 (호버)
			vim.keymap.set("n", "K", "<cmd>Lspsaga hover_doc<CR>")
		end,
		dependencies = {
			"nvim-treesitter/nvim-treesitter", -- 선택사항
			"nvim-tree/nvim-web-devicons", -- 아이콘 필수
		},
	},
}
