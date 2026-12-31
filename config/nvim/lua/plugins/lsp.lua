return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { "saghen/blink.cmp" },

		vim.lsp.config("*", {
			capabilities = vim.tbl_deep_extend(
				"force",
				vim.lsp.protocol.make_client_capabilities(),
				require("blink.cmp").get_lsp_capabilities(null, true),
				{
					textDocument = {
						semanticTokens = {
							multilineTokenSupport = true,
						},
					},
				}
			),
		}),

		vim.lsp.config("clangd", {
			filetypes = {
				"c",
				"cpp",
			},
			cmd = {
				"clangd",
				"--background-index",
				"--clang-tidy",
				"--header-insertion=iwyu",
				"--completion-style=detailed",
				"--function-arg-placeholders=1",
				"--fallback-style=llvm",
				"--log=error",
			},
		}),

		vim.lsp.config("rust_analyzer", {
			settings = {
				["rust-analyzer"] = {
					imports = {
						granularity = {
							group = "module",
						},
						prefix = "self",
					},
					cargo = {
						buildScripts = {
							enable = true,
						},
					},
					procMacro = {
						enable = true,
					},
				},
			},
		}),
    
		config = function()
			if not vim.lsp.is_enabled("clangd") then
				vim.lsp.enable("clangd", clangd_opts)
			end
			if not vim.lsp.is_enabled("rust_analyzer") then
				vim.lsp.enable("rust_analyzer")
			end
      if not vim.lsp.is_enabled("nil_ls") then
				vim.lsp.enable("nil_ls")
			end
		end,
	},
}
