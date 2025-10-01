local M = {}

M.config = {
	small_indent = 2,
	large_indent = 4,
	update_prettier = false,
	keys = nil,
}

function M.setup(opts)
	M.config = vim.tbl_extend("force", M.config, opts or {})

	-- Setup keymaps if provided
	if M.config.keys then
		for _, key in ipairs(M.config.keys) do
			local mode = key.mode or "n"
			local opts = {
				desc = key.desc or "Indent toggle",
				silent = key.silent ~= false,
			}

			if key.action == "toggle" then
				vim.keymap.set(mode, key[1], function()
					M.toggle()
				end, opts)
			elseif key.action == "set" and key.value then
				vim.keymap.set(mode, key[1], function()
					M.set(key.value)
				end, opts)
			end
		end
	end
end

function M.toggle()
	local current = vim.opt.tabstop:get()
	local new_indent = (current == M.config.small_indent) and M.config.large_indent or M.config.small_indent
	M.set(new_indent)
	print("Indentation set to " .. new_indent)
end

function M.set(indent)
	if M.config.update_prettier then
		M.update_prettier(indent)
	end
	vim.opt.tabstop = indent
	vim.opt.shiftwidth = indent
	vim.opt.softtabstop = indent
	vim.opt.expandtab = true
end

function M.update_prettier(value)
	local prettierConfigPath = os.getenv("HOME") .. "/.prettierrc"
	local file = io.open(prettierConfigPath, "r")
	if not file then
		return
	end

	local content = file:read("*a")
	file:close()

	local updatedContent = content:gsub('"tabWidth":%s*%d+', '"tabWidth": ' .. value)

	file = io.open(prettierConfigPath, "w")
	if not file then
		return
	end
	file:write(updatedContent)
	file:close()
end

return M
