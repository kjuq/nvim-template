if vim.bo.filetype ~= 'c' then
	return
end

require('template').paste_template('c.c')
