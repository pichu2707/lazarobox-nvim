return {
	"mfussenegger/nvim-jdtls",
	ft = "java",
	dependencies = { "saghen/blink.cmp" },
	config = function()
		local function start()
			local jdtls = require("jdtls")
			local root = vim.fs.root(0, { "gradlew", "mvnw", "pom.xml", "build.gradle", ".git" }) or vim.fn.getcwd()
			local name = vim.fs.basename(root)
			local workspace = vim.fn.stdpath("cache") .. "/jdtls/workspace/" .. name

			local cmd = vim.fn.exepath("jdtls")
			if cmd == "" then
				cmd = vim.fn.stdpath("data") .. "/mason/bin/jdtls"
			end

			jdtls.start_or_attach({
				cmd = { cmd, "-data", workspace },
				root_dir = root,
				capabilities = require("blink.cmp").get_lsp_capabilities(),
				on_attach = function(_, bufnr)
					local opts = function(desc)
						return { buffer = bufnr, desc = desc }
					end
					vim.keymap.set("n", "<leader>cO", jdtls.organize_imports, opts("Java: ordenar imports"))
					vim.keymap.set("n", "<leader>cv", jdtls.extract_variable, opts("Java: extraer a variable"))
					vim.keymap.set("x", "<leader>cv", function()
						jdtls.extract_variable(true)
					end, opts("Java: extraer a variable"))
					vim.keymap.set("x", "<leader>cm", function()
						jdtls.extract_method(true)
					end, opts("Java: extraer a método"))
				end,
			})
		end

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("jdtls_start", { clear = true }),
			pattern = "java",
			callback = start,
		})
		-- El plugin carga por ft=java, cuando ya pasó el primer FileType
		if vim.bo.filetype == "java" then
			start()
		end
	end,
}
