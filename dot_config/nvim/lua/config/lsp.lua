-- :h lsp-attach
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("my.lsp", {}),
	callback = function(args)
		if vim.b[args.buf].large_file_detected then
			vim.schedule(function()
				vim.lsp.buf_detach_client(args.buf, args.data.client_id)
			end)
			return
		end

		local client = assert(vim.lsp.get_client_by_id(args.data.client_id))

		-- Auto-format ("lint") on save.
		-- Usually not needed if server supports "textDocument/willSaveWaitUntil".
		if
			not client:supports_method("textDocument/willSaveWaitUntil")
			and client:supports_method("textDocument/formatting")
		then
			vim.api.nvim_create_autocmd("BufWritePre", {
				group = vim.api.nvim_create_augroup("my.lsp", { clear = false }),
				buffer = args.buf,
				callback = function()
					vim.lsp.buf.format({ bufnr = args.buf, id = client.id, timeout_ms = 1000 })
				end,
			})
		end
	end,
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			format = {
				enable = false,
			},
			diagnostics = {
				globals = { "vim" },
			},
			runtime = { version = "LuaJIT" },
			workspace = {
				checkThirdParty = false,
				library = vim.list_extend(vim.api.nvim_get_runtime_file("lua", true), {
					"${3rd}/luv/library",
					"${3rd}/busted/library",
				}),
			},
		},
	},
})

vim.lsp.config("nil", {
	cmd = { "nil" },
	filetypes = { "nix" },
	root_markers = { "flake.nix", ".git" },
	settings = {
		["nil"] = {
			formatting = {
				command = { "nixfmt" },
			},
		},
	},
})
vim.lsp.enable("nil")

vim.lsp.config("pyright", {
	settings = {
		pyright = {
			disableOrganizeImports = true,
		},
		python = {
			analysis = {
				ignore = { "*" },
				typeCheckingMode = "basic",
			},
		},
	},
})
vim.lsp.enable("pyright")

vim.lsp.config("ruff", {})
vim.lsp.enable("ruff")

vim.lsp.config("yamlls", {})
vim.lsp.enable("yamlls")

vim.lsp.config("ocamllsp", {})
vim.lsp.enable("ocamllsp")
vim.lsp.config("ocamlformat", {})
vim.lsp.enable("ocamlformat")

vim.lsp.enable("gopls")

vim.lsp.enable("expert")
