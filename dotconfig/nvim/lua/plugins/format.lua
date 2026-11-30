-- formatting configuration
-- either using guard.nvim or conform.nvim

return {
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo", "FormatDisable", "FormatEnable" },
		keys = {
			{
				"<leader>cf",
				function()
					require("conform").format()
				end,
				desc = "Format Buffer Conform",
			},
		},
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				typescript = { "biome", "biome-organize-imports" },
				typescriptreact = { "biome", "biome-organize-imports" },
				javascript = { "biome", "biome-organize-imports" },
				javascriptreact = { "biome", "biome-organize-imports" },
				svelte = { "prettier" },
				css = { "biome" },
				cpp = { "clang-format" },
				c = { "clang-format" },
				rust = { "rustfmt" },
				json = { "biome" },
				jsonc = { "biome" },
				yaml = { "yamlfmt" },
				latex = { "latexindent" },
				tex = { "latexindent" },
				jsonnet = { "jsonnetfmt" },
				typst = { "typstyle" },
				terraform = { "tofu_fmt" },
				tofu = { "tofu_fmt" },
				go = { "gofmt" },
				sql = { "sqlfluff" },
				templ = { "templ" },
				kotlin = { "ktlint" },
        python = { "isort", "yapf"}
			},
			default_format_opts = {
				lsp_format = "fallback",
			},
			formatters = {
				texfmt = {
					command = "tex-fmt",
					args = { "--stdin" },
					stdin = true,
				},
				latexindent = {
					command = "latexindent",
					args = { "-m", "-l=.latexindent.yaml", "-" },
					stdin = true,
				},
			},
		},
		config = function(_, opts)
			require("conform").setup(opts)
		end,
	},
}
