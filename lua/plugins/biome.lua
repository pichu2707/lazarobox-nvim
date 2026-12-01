-- Biome LSP. Se registra en `init` (no en `config`) para no pisar el `config`
-- de nvim-lspconfig en lsp.lua. El root_dir de lspconfig/lsp/biome.lua ya solo
-- activa Biome cuando el proyecto tiene biome.json(c).
return {
	"neovim/nvim-lspconfig",
	init = function()
		vim.lsp.config("biome", {
			settings = {
				biome = {
					linter = { enabled = true },
					formatter = {
						enabled = true,
						formatOnSave = { enabled = false }, -- Lo maneja conform.nvim
					},
					organizeImports = { enabled = true },
				},
			},
		})
		vim.lsp.enable("biome")

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("biome_keymaps", { clear = true }),
			callback = function(args)
				local client = vim.lsp.get_client_by_id(args.data.client_id)
				if not client or client.name ~= "biome" then
					return
				end
				local bufnr = args.buf

				local function source_action(kind)
					return function()
						vim.lsp.buf.code_action({
							filter = function(action)
								return action.kind == kind
							end,
							apply = true,
						})
					end
				end

				if client.server_capabilities.documentFormattingProvider then
					vim.bo[bufnr].formatexpr = "v:lua.vim.lsp.formatexpr()"
					vim.keymap.set("n", "<leader>bf", function()
						vim.lsp.buf.format({ async = true, name = "biome" })
					end, { buffer = bufnr, desc = "Format with Biome LSP" })
				end

				vim.keymap.set("n", "<leader>bo", source_action("source.organizeImports"), {
					buffer = bufnr,
					desc = "Organize imports with Biome",
				})
				vim.keymap.set("n", "<leader>bx", source_action("source.fixAll"), {
					buffer = bufnr,
					desc = "Fix all with Biome",
				})
			end,
		})

		vim.api.nvim_create_user_command("BiomeInit", function()
			local biome_config = {
				["$schema"] = "https://biomejs.dev/schemas/1.4.1/schema.json",
				organizeImports = { enabled = true },
				linter = {
					enabled = true,
					rules = { recommended = true },
				},
				formatter = {
					enabled = true,
					indentStyle = "tab",
					indentWidth = 2,
				},
				javascript = {
					formatter = {
						quoteStyle = "single",
						semicolons = "asNeeded",
					},
				},
				json = {
					formatter = { indentStyle = "space" },
				},
			}

			local config_content = vim.json.encode(biome_config, { indent = 2 })
			vim.fn.writefile(vim.split(config_content, "\n"), "biome.json")
			print("Created biome.json configuration file")
		end, { desc = "Create basic biome.json configuration" })
	end,
}
