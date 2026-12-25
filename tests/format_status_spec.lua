local status = require("lazarobox.format_status")

local function fake_conform(configured, available)
	return {
		list_formatters_for_buffer = function()
			return configured
		end,
		list_formatters = function()
			return vim.tbl_map(function(name)
				return { name = name }
			end, available)
		end,
	}
end

describe("format_status.collect", function()
	it("separates available formatters from unavailable ones", function()
		local info = status.collect(fake_conform({ "biome", "prettier" }, { "prettier" }), {
			enabled = true,
			filetype = "javascript",
			lsp = {},
		})
		assert_eq({ "prettier" }, info.formatters)
		assert_eq({ "biome" }, info.unavailable)
	end)
end)

describe("format_status.message", function()
	local function message(overrides)
		return status.message(vim.tbl_extend("force", {
			enabled = true,
			filetype = "python",
			formatters = {},
			unavailable = {},
			lsp = {},
		}, overrides))
	end

	it("reports the formatters that run on save", function()
		assert_eq(
			"Formato al guardar: activado\nFormateadores: ruff_fix, ruff_format",
			message({ formatters = { "ruff_fix", "ruff_format" } })
		)
	end)

	it("reports the LSP fallback when no formatter is available", function()
		assert_eq(
			"Formato al guardar: activado\nFormateadores: ninguno; se usa el LSP (texlab)\nNo disponibles aquí: biome",
			message({ unavailable = { "biome" }, lsp = { "texlab" } })
		)
	end)

	it("says so when nothing can format the buffer", function()
		assert_eq(
			"Formato al guardar: desactivado\nFormateadores: ninguno para 'text'",
			message({ enabled = false, filetype = "text" })
		)
	end)
end)

describe("format_status.message without a filetype", function()
	it("does not print an empty name", function()
		local msg = status.message({ enabled = true, filetype = "", formatters = {}, unavailable = {}, lsp = {} })
		assert_eq("Formato al guardar: activado\nFormateadores: ninguno (archivo sin tipo)", msg)
	end)
end)
