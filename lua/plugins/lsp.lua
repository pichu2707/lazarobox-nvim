return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"saghen/blink.cmp",
	},
	config = function()
		local capabilities = require("blink.cmp").get_lsp_capabilities()

		-- Configuración de diagnósticos
		vim.diagnostic.config({
			virtual_text = {
				prefix = "●",
				source = "if_many",
				severity = { min = vim.diagnostic.severity.WARN },
			},
			float = {
				source = "always",
				border = "rounded",
				header = "",
				prefix = "",
			},
			signs = true,
			underline = true,
			update_in_insert = true,
			severity_sort = true,
		})

		-- Capacidades de blink para todos los servidores
		vim.lsp.config("*", { capabilities = capabilities })

		-- Code action por tipo (apply = true aplica sin menú)
		local function source_action(kind)
			return function()
				vim.lsp.buf.code_action({ context = { only = { kind }, diagnostics = {} }, apply = true })
			end
		end

		-- TypeScript/React
		vim.lsp.config("ts_ls", {
			init_options = {
				preferences = {
					includeCompletionsForModuleExports = true,
					includeCompletionsWithInsertText = true,
					includeInlayParameterNameHints = "all",
					includeInlayParameterNameHintsWhenArgumentMatchesName = false,
					includeInlayFunctionParameterTypeHints = true,
					includeInlayVariableTypeHints = true,
					includeInlayPropertyDeclarationTypeHints = true,
					includeInlayFunctionLikeReturnTypeHints = true,
					includeInlayEnumMemberValueHints = true,
				},
			},
		})

		-- Emmet para JSX/TSX
		vim.lsp.config("emmet_language_server", {
			filetypes = {
				"css",
				"html",
				"javascript",
				"javascriptreact",
				"typescript",
				"typescriptreact",
			},
		})

		-- Python (basedpyright). El intérprete (.venv) se configura por proyecto en
		-- pyproject.toml -> [tool.pyright] venvPath/venv, así ve Django y django-stubs.
		vim.lsp.config("basedpyright", {
			settings = {
				basedpyright = {
					analysis = { autoImportCompletions = true },
					-- Ruff es el único proveedor de organize imports
					disableOrganizeImports = true,
				},
			},
		})

		-- Astro con protección contra crashes
		vim.lsp.config("astro", {
			-- Solo activar en proyectos que realmente usan Astro
			root_dir = function(bufnr, on_dir)
				local root = vim.fs.root(bufnr, { "astro.config.mjs", "astro.config.js", "astro.config.ts" })
				if root then
					on_dir(root)
				end
			end,
			on_attach = function(client, bufnr)
				-- Si el LSP crashea, no reintentar automáticamente
				if client:is_stopped() then
					print("Astro LSP stopped due to error - check :messages")
					return
				end
			end,
		})

		-- LaTeX: VimTeX se encarga de compilar, texlab no debe hacerlo al guardar
		vim.lsp.config("texlab", {
			settings = { texlab = { build = { onSave = false } } },
		})

		-- jdtls se inicia desde lua/plugins/jdtls.lua (no habilitar aquí)
		vim.lsp.enable({
			"ts_ls",
			"emmet_language_server",
			"cssls",
			"tailwindcss",
			"html",
			"basedpyright",
			"ruff",
			"astro",
			"sqlls",
			"markdown_oxide",
			"texlab",
		})

		-- Keymaps de imports por servidor
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("lsp_import_actions", { clear = true }),
			callback = function(args)
				local client = vim.lsp.get_client_by_id(args.data.client_id)
				if not client then
					return
				end
				local map = function(lhs, rhs, desc)
					vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
				end

				-- Inlay hints (tipos inferidos, nombres de parámetros) en todo LSP que los soporte
				if client:supports_method("textDocument/inlayHint", args.buf) then
					vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
					map("<leader>lh", function()
						local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = args.buf })
						vim.lsp.inlay_hint.enable(not enabled, { bufnr = args.buf })
					end, "LSP: mostrar u ocultar pistas de tipos")
				end

				if client.name == "ts_ls" then
					map("<leader>ci", source_action("source.addMissingImports.ts"), "TypeScript: añadir imports que faltan")
					map("<leader>cO", source_action("source.organizeImports.ts"), "TypeScript: ordenar imports")
					map("<leader>cu", source_action("source.removeUnused.ts"), "TypeScript: quitar lo que no se usa")
				elseif client.name == "ruff" then
					-- basedpyright se queda con el hover
					client.server_capabilities.hoverProvider = false
					map("<leader>cO", source_action("source.organizeImports.ruff"), "Python: ordenar imports (ruff)")
					map("<leader>cx", source_action("source.fixAll.ruff"), "Python: corregir todo con ruff")
				end
			end,
		})
	end,
}
