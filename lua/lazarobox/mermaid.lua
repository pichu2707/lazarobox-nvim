-- Preview for standalone .mmd / .mermaid buffers. Markdown blocks are rendered
-- inline by snacks.image; snacks cannot attach to a .mmd file itself.

local M = {}

local preview_win

local function notify(msg, level)
	vim.notify(msg, level, { title = "Mermaid" })
end

--- A preview window is reused only while it still shows a preview, is not the
--- window we come from and is on screen.
---@param win? integer
---@param source_win integer
function M.reusable_win(win, source_win)
	return win ~= nil
		and win ~= source_win
		and vim.api.nvim_win_is_valid(win)
		and vim.api.nvim_win_get_tabpage(win) == vim.api.nvim_get_current_tabpage()
		and vim.b[vim.api.nvim_win_get_buf(win)].lazarobox_mermaid_preview == true
end

local function show(png)
	local ok, snacks = pcall(require, "snacks")
	if not ok or not snacks.image.terminal.env().supported then
		vim.ui.open(png)
		return
	end

	local source_win = vim.api.nvim_get_current_win()
	if not M.reusable_win(preview_win, source_win) then
		vim.cmd("botright vsplit")
		preview_win = vim.api.nvim_get_current_win()
	end

	local buf = vim.api.nvim_create_buf(false, true)
	vim.bo[buf].bufhidden = "wipe"
	vim.b[buf].lazarobox_mermaid_preview = true
	vim.api.nvim_win_set_buf(preview_win, buf)
	snacks.image.buf.attach(buf, { src = png })
	vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = buf, desc = "Mermaid: cerrar vista previa" })
	vim.api.nvim_set_current_win(source_win)
end

--- Render a buffer (including unsaved changes) with mmdc and show the result.
---@param buf? integer
---@param on_done? fun(png: string) defaults to opening the preview
function M.preview(buf, on_done)
	buf = (buf == nil or buf == 0) and vim.api.nvim_get_current_buf() or buf
	if vim.fn.executable("mmdc") == 0 then
		notify("mmdc not found: npm install -g @mermaid-js/mermaid-cli", vim.log.levels.WARN)
		return
	end

	local source = table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), "\n")
	local theme = vim.o.background == "light" and "neutral" or "dark"
	local dir = vim.fn.stdpath("cache") .. "/lazarobox-mermaid"
	vim.fn.mkdir(dir, "p")
	-- The name follows the content, so an edited diagram is never served stale
	local base = dir .. "/" .. vim.fn.sha256(theme .. source):sub(1, 16)
	local png = base .. ".png"
	on_done = on_done or show

	if vim.uv.fs_stat(png) then
		return on_done(png)
	end

	local input = base .. ".mmd"
	vim.fn.writefile(vim.split(source, "\n"), input)
	vim.system(
		{ vim.fn.exepath("mmdc"), "-i", input, "-o", png, "-b", "transparent", "-t", theme, "-s", "2" },
		{ text = true },
		vim.schedule_wrap(function(result)
			if result.code ~= 0 or not vim.uv.fs_stat(png) then
				notify(vim.trim((result.stderr or "") .. (result.stdout or "")), vim.log.levels.ERROR)
				return
			end
			on_done(png)
		end)
	)
end

function M.setup()
	vim.api.nvim_create_autocmd("FileType", {
		group = vim.api.nvim_create_augroup("lazarobox_mermaid", { clear = true }),
		pattern = "mermaid",
		callback = function(args)
			vim.keymap.set("n", "K", function()
				M.preview(args.buf)
			end, { buffer = args.buf, desc = "Mermaid: ver el diagrama" })
		end,
	})
end

return M
