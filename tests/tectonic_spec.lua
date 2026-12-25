local tectonic = require("lazarobox.tectonic")

describe("tectonic.parse_errors", function()
	it("turns a located error into a quickfix entry", function()
		local items = tectonic.parse_errors({
			"note: Running TeX ...",
			"error: bad.tex:5: Undefined control sequence",
			"error: something bad happened inside XeTeX; its output follows:",
			"error: the XeTeX engine had an unrecoverable error",
		}, "/doc")
		assert_eq({ { filename = "/doc/bad.tex", lnum = 5, text = "Undefined control sequence", type = "E" } }, items)
	end)

	it("keeps absolute paths", function()
		local items = tectonic.parse_errors({ "error: /other/a.tex:2: ! LaTeX Error: File `x.sty' not found." }, "/doc")
		assert_eq("/other/a.tex", items[1].filename)
		assert_eq("LaTeX Error: File `x.sty' not found.", items[1].text)
	end)

	it("reports errors without a location", function()
		local items = tectonic.parse_errors({ "error: failed to download the bundle" }, "/doc")
		assert_eq({ { text = "failed to download the bundle", type = "E" } }, items)
	end)

	it("reports a crash, such as a first build without network", function()
		local items = tectonic.parse_errors({
			"thread 'main' (4242) panicked at src/config.rs:154:18:",
			"called `Result::unwrap()` on an `Err` value: this bundle isn't cached",
			"note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace",
		}, "/doc")
		assert_eq({
			{ text = "tectonic crashed: called `Result::unwrap()` on an `Err` value: this bundle isn't cached", type = "E" },
		}, items)
	end)

	it("returns nothing for a clean run", function()
		assert_eq({}, tectonic.parse_errors({ "note: Running TeX ...", "warning: underfull box" }, "/doc"))
	end)
end)
