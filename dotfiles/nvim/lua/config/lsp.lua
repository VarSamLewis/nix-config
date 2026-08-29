-- Load nvim-lspconfig so its server defaults are registered before we
-- override/enable them.
local lspconfig = require("lspconfig")

-- Shared LSP capabilities extended by nvim-cmp
local capabilities = require("cmp_nvim_lsp").default_capabilities()

local servers = {
	"pyright",
	"gopls",
	"rust_analyzer",
	"clangd",
	"nixd",
	"lua_ls",
	"bashls",
	"jsonls",
	"yamlls",
	"ts_ls",
}

-- Apply base config to every server
for _, server in ipairs(servers) do
	vim.lsp.config(server, {
		capabilities = capabilities,
	})
end

-- Server-specific overrides
vim.lsp.config("lua_ls", {
	capabilities = capabilities,
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false,
			},
			telemetry = { enable = false },
		},
	},
})

vim.lsp.config("nixd", {
	capabilities = capabilities,
	settings = {
		nixd = {
			nixpkgs = {
				expr = "import <nixpkgs> { }",
			},
			formatting = {
				command = { "nixfmt" },
			},
		},
	},
})

-- Enable all configured servers
for _, server in ipairs(servers) do
	vim.lsp.enable(server)
end
