local M = {}

local is_current_file_exists = function()
	return vim.fn.filereadable(vim.fn.bufname()) == 1
end

local is_empty_buffer = function()
	return vim.fn.line('$') == 1 and vim.fn.getline(1) == ''
end

local function script_path()
	return debug.getinfo(2, 'S').source:sub(2):match('(.*/)')
end

M.paste_template = function(filename)
	if (not is_current_file_exists()) and is_empty_buffer() then
		vim.cmd.read({
			-- args = { vim.fn.stdpath("config") .. "/nvim/skeleton/" .. filename },
			args = { script_path() .. '../template/' .. filename },
			mods = { silent = true },
		})
		vim.cmd.delete({
			range = { 1 },
			mods = { silent = true },
		})
	end
end

return M
