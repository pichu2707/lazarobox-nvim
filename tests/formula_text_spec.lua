local formula_text = require("lazarobox.formula_text")

local function fake_image(env)
	return {
		config = { doc = { inline = true, float = true } },
		doc = { hover_close = function() end },
		terminal = {
			detect = function(cb)
				cb({})
			end,
			env = function()
				return env
			end,
		},
	}
end

local function run(env)
	local image, calls = fake_image(env), 0
	formula_text.setup(image, function()
		calls = calls + 1
	end)
	return calls, image.config.doc.float
end

describe("formula_text.setup", function()
	it("leaves formulas to snacks where images can be drawn inline", function()
		local calls, float = run({ supported = true, placeholders = true })
		assert_eq(0, calls)
		assert_eq(true, float)
	end)

	it("uses text and keeps the hover image without inline images", function()
		local calls, float = run({ supported = true, placeholders = false })
		assert_eq(1, calls)
		assert_eq(true, float)
	end)

	it("uses text and drops the hover image without image support", function()
		local calls, float = run({ name = "", env = {} })
		assert_eq(1, calls)
		assert_eq(false, float)
	end)
end)
