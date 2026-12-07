return {
	"stevearc/conform.nvim",

	event = { "BufWritePre" },
	cmd = { "ConformInfo" },

	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({ async = true })
			end,
			desc = "Format buffer",
		},
	},

	opts = function()
		local function web_formatter(bufnr)
			local oxfmt_config = vim.fs.root(bufnr, {
				"oxfmt.config.ts",
				"./oxfmtrc.json",
				"./oxfmtrc.jsonc",
			})

			if oxfmt_config then
				return { "oxfmt" }
			end

			return { "prettier" }
		end

		return {
			formatters_by_ft = {
				vue = web_formatter,
				javascript = web_formatter,
				typescript = web_formatter,
				javascriptreact = web_formatter,
				typescriptreact = web_formatter,
				css = web_formatter,
				html = web_formatter,
				json = web_formatter,
				jsonc = web_formatter,
				yaml = web_formatter,
				markdown = web_formatter,

				lua = { "stylua" },
				go = { "gofmt" },
			},

			default_format_opts = {
				lsp_format = "never",
			},

			format_on_save = {
				timeout_ms = 2000,
			},
		}
	end,
}
