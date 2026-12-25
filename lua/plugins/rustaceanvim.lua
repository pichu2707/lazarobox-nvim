return {
	"mrcjkb/rustaceanvim",
	version = "^5", -- Recommended
	lazy = false, -- This plugin is already lazy
	init = function()
		vim.g.rustaceanvim = {
			-- Plugin configuration
			tools = {
				hover_actions = {
					auto_focus = true,
				},
			},
			-- LSP configuration
			server = {
				on_attach = function(client, bufnr)
					-- Deshabilitar semantic tokens para evitar que el código se vea gris
					client.server_capabilities.semanticTokensProvider = nil

					local map = function(lhs, rhs, desc)
						vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
					end

					local run_cargo = function(command)
						local ok, terminal = pcall(require, "toggleterm.terminal")

						if ok then
							terminal.Terminal:new({
								cmd = command,
								direction = "float",
								close_on_exit = false,
							}):toggle()
							return
						end

						vim.cmd("botright 15split")
						vim.cmd("terminal " .. command)
					end

					map("<leader>ca", function()
						vim.cmd.RustLsp("codeAction")
					end, "Rust: acciones de código")
					map("<leader>Rd", vim.diagnostic.open_float, "Rust: ver diagnóstico")
					map("<leader>Rj", vim.diagnostic.goto_next, "Rust: diagnóstico siguiente")
					map("<leader>Rk", vim.diagnostic.goto_prev, "Rust: diagnóstico anterior")
					map("<leader>Rq", vim.diagnostic.setloclist, "Rust: listar diagnósticos")
					map("<leader>Rc", "<cmd>RustLsp flyCheck run<cr>", "Rust: comprobar con clippy (flyCheck)")
					map("<leader>Rr", "<cmd>RustLsp runnables<cr>", "Rust: elegir qué ejecutar")
					map("<leader>RR", "<cmd>RustLsp! runnables<cr>", "Rust: repetir la última ejecución")
					map("<leader>Rt", "<cmd>RustLsp testables<cr>", "Rust: elegir qué test ejecutar")
					map("<leader>RT", "<cmd>RustLsp! testables<cr>", "Rust: repetir el último test")
					map("<leader>Rg", "<cmd>RustLsp debuggables<cr>", "Rust: elegir qué depurar")
					map("<leader>RG", "<cmd>RustLsp! debuggables<cr>", "Rust: repetir la última depuración")
					map("<leader>Rb", function()
						run_cargo("cargo build")
					end, "Rust: cargo build")
					map("<leader>Rx", function()
						run_cargo("cargo run")
					end, "Rust: cargo run")
					map("<leader>Rs", function()
						run_cargo("cargo test")
					end, "Rust: cargo test")
					map("<leader>RC", function()
						run_cargo("cargo clippy")
					end, "Rust: cargo clippy")
				end,
				default_settings = {
					-- rust-analyzer language server configuration
					["rust-analyzer"] = {
						cargo = {
							allFeatures = true,
						},
						imports = {
							granularity = { group = "module" },
							prefix = "self",
						},
						completion = {
							autoimport = { enable = true },
						},
						checkOnSave = true,
						check = {
							command = "clippy",
						},
					},
				},
			},
		}
	end,
}
