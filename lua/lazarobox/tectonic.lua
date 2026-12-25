-- VimTeX reads errors from the .log, which tectonic writes without file:line
-- locations, so a broken build is reported as successful. The locations are
-- only in tectonic's own output: parse that into the quickfix list instead.

local job_watch = require("lazarobox.job_watch")

local M = {}

local TITLE = "tectonic errors"
local builds = {} ---@type table<string, table> last build by compiler output file

---@param lines string[] compiler output
---@param root string directory that relative paths are resolved against
---@return table[] items quickfix items, empty when the build succeeded
function M.parse_errors(lines, root)
	local located, unlocated = {}, {}
	for i, line in ipairs(lines) do
		-- A crash (e.g. no network on the first build) prints no `error:` line
		if line:match("^thread '.-' .*panicked at ") then
			local reason = (lines[i + 1] or ""):gsub("\r$", "")
			table.insert(unlocated, { text = "tectonic crashed: " .. reason, type = "E" })
		end
		local message = line:gsub("\r$", ""):match("^error: (.*)$")
		if message then
			local file, lnum, text = message:match("^(.-):(%d+): (.*)$")
			if file then
				if not file:match("^/") and not file:match("^%a:") then
					file = root .. "/" .. file
				end
				table.insert(located, { filename = file, lnum = tonumber(lnum), text = (text:gsub("^! ", "")), type = "E" })
			else
				table.insert(unlocated, { text = message, type = "E" })
			end
		end
	end
	return #located > 0 and located or unlocated
end

local function open_quickfix(items)
	vim.fn.setqflist({}, " ", { title = TITLE, items = items })
	local win = vim.api.nvim_get_current_win()
	vim.cmd("botright copen")
	vim.api.nvim_set_current_win(win)
end

local function report(lines, root)
	if vim.g.vimtex_compiler_method ~= "tectonic" then
		return
	end

	local items = M.parse_errors(lines, root)
	if #items == 0 then
		if vim.fn.getqflist({ title = 0 }).title == TITLE then
			vim.cmd("cclose")
		end
		return
	end

	open_quickfix(items)
	vim.notify("Compilation failed: " .. items[1].text, vim.log.levels.ERROR, { title = "LaTeX" })
end

local function read_output(output)
	return vim.fn.filereadable(output) == 1 and vim.fn.readfile(output) or {}
end

-- The buffer was wiped, so VimTeX dropped its compiler: rerun its command
local function run_detached(build)
	local lines = {}
	local function collect(_, data)
		vim.list_extend(lines, data)
	end
	vim.fn.jobstart(build.cmd, {
		cwd = build.root,
		stdout_buffered = true,
		stderr_buffered = true,
		on_stdout = collect,
		on_stderr = collect,
		on_exit = vim.schedule_wrap(function()
			report(lines, build.root)
		end),
	})
end

local function recompile(build)
	local buf = build.buf
	if vim.api.nvim_buf_is_loaded(buf) and vim.b[buf].vimtex then
		vim.api.nvim_buf_call(buf, function()
			vim.cmd("VimtexCompileSS")
		end)
	else
		run_detached(build)
	end
end

local function current_output()
	return vim.fn.eval("b:vimtex.compiler.output")
end

local function on_started()
	if not vim.b.vimtex then
		return
	end

	local output = current_output()
	local job = vim.fn.eval("get(b:vimtex.compiler, 'job', 0)")
	-- `compile selection` starts a temporary compiler and fires the same event:
	-- the main compiler's job has not changed then
	if job == 0 or (builds[output] and builds[output].watch.job == job) then
		return
	end
	-- latexmk in continuous mode rebuilds by itself
	if vim.fn.eval("b:vimtex.compiler.continuous") == 1 then
		return
	end

	-- VimTeX appends every run to the same output file: keep only the last one
	if vim.g.vimtex_compiler_method == "tectonic" then
		vim.fn.writefile({}, output)
	end

	local build = {
		buf = vim.api.nvim_get_current_buf(),
		cmd = vim.fn.eval("b:vimtex.compiler.cmd"),
		root = vim.b.vimtex.root,
	}
	build.watch = job_watch.watch(job, {
		on_end = function()
			report(read_output(output), build.root)
		end,
		on_queued = function()
			recompile(build)
		end,
	})
	builds[output] = build
end

--- Compile after a write; a write during a build queues one more build.
function M.compile_on_save()
	local build = builds[current_output()]
	if not (build and build.watch:queue()) then
		vim.cmd("VimtexCompileSS")
	end
end

--- Show the errors of the last build of the current project, or VimTeX's log
--- warnings when it had none.
function M.show_errors()
	if vim.g.vimtex_compiler_method == "tectonic" and vim.b.vimtex then
		local output = current_output()
		if builds[output] and not builds[output].watch.done then
			vim.notify("Still compiling", vim.log.levels.INFO, { title = "LaTeX" })
			return
		end
		local items = M.parse_errors(read_output(output), vim.b.vimtex.root)
		if #items > 0 then
			open_quickfix(items)
			return
		end
	end
	vim.cmd("VimtexErrors")
end

function M.setup()
	local group = vim.api.nvim_create_augroup("lazarobox_tectonic", { clear = true })
	vim.api.nvim_create_autocmd("User", {
		group = group,
		pattern = "VimtexEventCompileStarted",
		callback = on_started,
	})
	-- Stopping a build also drops the queued one
	vim.api.nvim_create_autocmd("User", {
		group = group,
		pattern = "VimtexEventCompileStopped",
		callback = function()
			local build = vim.b.vimtex and builds[current_output()]
			if build then
				build.watch:cancel()
			end
		end,
	})
end

return M
