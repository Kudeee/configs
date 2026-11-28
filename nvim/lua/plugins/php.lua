-- PHP workflow: Intelephense, PHP-CS-Fixer, PHPCS and Xdebug.
-- LazyVim's lang.php extra supplies Treesitter, the LSP and PHP DAP adapter.
return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "php-cs-fixer",
        "phpcs",
        "php-debug-adapter",
      })
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        php = { "php_cs_fixer" },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        php = { "phpcs" },
      },
    },
  },
  {
    "mfussenegger/nvim-dap",
    optional = true,
    opts = function()
      local dap = require("dap")
      dap.configurations.php = dap.configurations.php or {
        {
          type = "php",
          request = "launch",
          name = "Listen for Xdebug (port 9003)",
          port = 9003,
          pathMappings = {
            ["${workspaceFolder}"] = "${workspaceFolder}",
          },
        },
      }
    end,
  },
}
