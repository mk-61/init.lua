vim.g.mapleader = " "
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400
vim.opt.termguicolors = true

vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
})

local function on_attach(_, bufnr)
	local function nmap(lhs, rhs, desc)
		vim.keymap.set("n", lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
	end

	nmap("K", vim.lsp.buf.hover, "LSP Hover")
	nmap("gd", vim.lsp.buf.definition, "Go to Definition")
	nmap("gD", vim.lsp.buf.declaration, "Go to Declaration")
	nmap("gi", vim.lsp.buf.implementation, "Go to Implementation")
	nmap("gr", vim.lsp.buf.references, "References")
	nmap("<leader>rn", vim.lsp.buf.rename, "Rename")
	nmap("<leader>ca", vim.lsp.buf.code_action, "Code Action")
	nmap("<leader>f", function()
		vim.lsp.buf.format({ async = true })
	end, "Format")
end

vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig" },
})

vim.lsp.config("clangd", {
	on_attach = on_attach,
	cmd = { "clangd" },
	-- root_dir = lspconfig.util.root_pattern("compile_commands.json", "compile_flags.txt", ".git"),
	init_options = {
		settings = {
			logLevel = "debug",
		}
	}
})
vim.lsp.enable("clangd")

vim.lsp.config("ruff", {
	on_attach = on_attach,
	cmd = { "ruff", "server" },
	-- root_dir = lspconfig.util.root_pattern(
	-- 	"pyproject.toml",
	-- 	"ruff.toml",
	-- 	".ruff.toml",
	-- 	"setup.cfg",
	-- 	"setup.py",
	-- 	"requirements.txt",
	-- 	"Pipfile",
	-- 	".git"
	-- ),
	init_options = {
		settings = {
			logLevel = "debug",
		}
	}
})
vim.lsp.enable("ruff")

vim.api.nvim_create_autocmd("CursorHold", {
	callback = function()
		vim.diagnostic.open_float(nil, { focus = false, scope = "cursor" })
	end,
})
