-- Autocmds are loaded on VeryLazy.

-- Python, PHP and C# commonly use four-space indentation.
-- Keep the default two-space style for web files and Lua.
local indent_group = vim.api.nvim_create_augroup("user_language_indentation", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  group = indent_group,
  pattern = { "python", "php", "cs" },
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
  end,
})
