-- Follows a Neovim job to its end, independently of the current buffer, and
-- lets one follow-up action be queued for that moment.

local M = {}

---@param job integer
---@param callbacks { on_end: fun(), on_queued: fun() }
function M.watch(job, callbacks)
	local watch = { job = job, done = false }
	local queued, cancelled = false, false
	local timer = assert(vim.uv.new_timer())

	--- Ask for `on_queued` to run once when the job ends.
	---@return boolean accepted false when the job is already over
	function watch:queue()
		if self.done or cancelled then
			return false
		end
		queued = true
		return true
	end

	function watch:cancel()
		cancelled = true
	end

	local function finish()
		if cancelled then
			return
		end
		callbacks.on_end()
		if queued then
			callbacks.on_queued()
		end
	end

	timer:start(50, 100, vim.schedule_wrap(function()
		if watch.done or vim.fn.jobwait({ job }, 0)[1] == -1 then
			return
		end
		watch.done = true
		timer:stop()
		timer:close()
		-- Let the job's own output and exit handlers run first
		vim.defer_fn(finish, 100)
	end))

	return watch
end

return M
