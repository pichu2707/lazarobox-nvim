local job_watch = require("lazarobox.job_watch")

local function run(command, act)
	local seen = { ended = 0, queued = 0 }
	local watch = job_watch.watch(vim.fn.jobstart({ "sh", "-c", command }), {
		on_end = function()
			seen.ended = seen.ended + 1
		end,
		on_queued = function()
			seen.queued = seen.queued + 1
		end,
	})
	if act then
		act(watch)
	end
	vim.wait(3000, function()
		return watch.done
	end, 20)
	vim.wait(200)
	return seen, watch
end

describe("job_watch.watch", function()
	it("reports the end once and queues nothing by itself", function()
		assert_eq({ ended = 1, queued = 0 }, (run("sleep 0.2")))
	end)

	it("runs exactly one queued action for several requests", function()
		local seen = run("sleep 0.2", function(watch)
			assert_eq(true, watch:queue())
			assert_eq(true, watch:queue())
		end)
		assert_eq({ ended = 1, queued = 1 }, seen)
	end)

	it("runs the queued action after a failed job", function()
		local seen = run("sleep 0.2; exit 1", function(watch)
			watch:queue()
		end)
		assert_eq({ ended = 1, queued = 1 }, seen)
	end)

	it("does nothing once cancelled", function()
		local seen = run("sleep 0.2", function(watch)
			watch:queue()
			watch:cancel()
		end)
		assert_eq({ ended = 0, queued = 0 }, seen)
	end)

	it("refuses to queue on a finished job", function()
		local _, watch = run("true")
		assert_eq(false, watch:queue())
	end)
end)
