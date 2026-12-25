local preview = require("lazarobox.image_preview")

local function run(src, overrides)
	local log = { shown = {}, opened = {}, notes = {} }
	local deps = vim.tbl_extend("force", {
		readable = function()
			return true
		end,
		is_image = function(path)
			return path:match("%.png$") ~= nil
		end,
		can_render = function()
			return true
		end,
		show = function(path)
			table.insert(log.shown, path)
		end,
		open = function(path)
			table.insert(log.opened, path)
		end,
		notify = function(msg)
			table.insert(log.notes, msg)
		end,
	}, overrides or {})
	preview.run(src, "/base", deps)
	return log
end

describe("image_preview.run", function()
	it("shows a local image resolved against the buffer directory", function()
		assert_eq({ "/base/img/a.png" }, run("img/a.png").shown)
	end)

	it("warns when there is nothing under the cursor", function()
		local log = run("")
		assert_eq(1, #log.notes)
		assert_eq({}, log.opened)
	end)

	it("reports a file that does not exist", function()
		local log = run("a.png", {
			readable = function()
				return false
			end,
		})
		assert_eq({ "No se encuentra el archivo: /base/a.png" }, log.notes)
		assert_eq({}, log.shown)
	end)

	it("opens URLs with the system viewer", function()
		assert_eq({ "https://x.dev/a.png" }, run("https://x.dev/a.png").opened)
	end)

	it("opens externally when the terminal cannot draw images", function()
		local log = run("a.png", {
			can_render = function()
				return false
			end,
		})
		assert_eq({ "/base/a.png" }, log.opened)
		assert_eq(1, #log.notes)
	end)

	it("opens non-image files externally and says why", function()
		local log = run("/tmp/a.zip")
		assert_eq({ "/tmp/a.zip" }, log.opened)
		assert_eq(1, #log.notes)
	end)

	it("falls back and reports when the preview fails", function()
		local log = run("a.png", {
			show = function()
				error("boom")
			end,
		})
		assert_eq({ "/base/a.png" }, log.opened)
		assert_eq(1, #log.notes)
	end)

	it("reports when the system viewer fails", function()
		local log = run("https://x.dev/a.png", {
			open = function()
				return "no handler"
			end,
		})
		assert_eq({ "No se pudo abrir https://x.dev/a.png: no handler" }, log.notes)
	end)
end)
