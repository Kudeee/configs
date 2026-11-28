-- Options are loaded before lazy.nvim starts.
-- LazyVim provides the base defaults; keep only personal overrides here.

-- Prefer Intelephense for PHP and BasedPyright for Python.
vim.g.lazyvim_php_lsp = "intelephense"
vim.g.lazyvim_python_lsp = "basedpyright"

-- Diagnostics: keep the buffer quiet and put details in the float.
vim.diagnostic.config({
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  virtual_text = false,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "󰅚",
      [vim.diagnostic.severity.WARN] = "󰀪",
      [vim.diagnostic.severity.INFO] = "󰋽",
      [vim.diagnostic.severity.HINT] = "󰌶",
    },
  },
  float = {
    focusable = false,
    style = "minimal",
    border = "rounded",
    source = "if_many",
    header = "",
    prefix = "",
  },
})

-- Editor feel.
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.wrap = false
vim.opt.conceallevel = 1
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.laststatus = 3
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.pumheight = 10
vim.opt.termguicolors = true

-- Python provider: use the Python interpreter visible in this shell.
local python = vim.fn.exepath("python3")
if python ~= "" then
  vim.g.python3_host_prog = python
end

-- Disable unused providers. Keep the Node provider available for plugins.
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0

-- node_host_prog must point to neovim-node-host, not the node executable.
local node_host = vim.fn.exepath("neovim-node-host")
if node_host ~= "" then
  vim.g.node_host_prog = node_host
end
