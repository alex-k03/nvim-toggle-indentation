if vim.g.loaded_indent_toggle then
  return
end
vim.g.loaded_indent_toggle = true

vim.api.nvim_create_user_command('ToggleIndentation', function()
  require('indent-toggle').toggle()
end, {})

vim.api.nvim_create_user_command('SetIndentation', function(opts)
  require('indent-toggle').set(tonumber(opts.args))
end, { nargs = 1 })
