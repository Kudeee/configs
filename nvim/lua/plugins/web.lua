-- Web development: JavaScript, TypeScript, React, HTML, CSS and Tailwind.
-- TypeScript and JSON language extras are enabled in lazyvim.json.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, {
        "html",
        "css",
        "scss",
        "graphql",
      })
    end,
  },
  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        vtsls = {
          settings = {
            vtsls = {
              enableMoveToFileCodeAction = true,
              autoUseWorkspaceTsdk = true,
              experimental = {
                completion = { enableServerSideFuzzyMatch = true },
              },
            },
            typescript = {
              updateImportsOnFileMove = { enabled = "always" },
              suggest = { completeFunctionCalls = true },
              inlayHints = {
                enumMemberValues = { enabled = true },
                functionLikeReturnTypes = { enabled = true },
                parameterNames = { enabled = "literals" },
                parameterTypes = { enabled = true },
                propertyDeclarationTypes = { enabled = true },
                variableTypes = { enabled = false },
              },
            },
            javascript = {
              updateImportsOnFileMove = { enabled = "always" },
              inlayHints = {
                parameterNames = { enabled = "literals" },
                parameterTypes = { enabled = true },
                variableTypes = { enabled = false },
              },
            },
          },
        },
        html = {
          filetypes = { "html", "htmldjango", "jinja.html" },
        },
        cssls = {
          settings = {
            css = {
              validate = true,
              lint = {
                unknownAtRules = "ignore",
              },
            },
            scss = { validate = true },
            less = { validate = true },
          },
        },
        tailwindcss = {
          filetypes = {
            "html",
            "css",
            "scss",
            "javascript",
            "javascriptreact",
            "typescript",
            "typescriptreact",
          },
        },
        eslint = {
          settings = {
            workingDirectories = { mode = "auto" },
          },
        },
        emmet_language_server = {
          filetypes = {
            "css",
            "eruby",
            "html",
            "htmldjango",
            "jinja.html",
            "javascript",
            "javascriptreact",
            "less",
            "sass",
            "scss",
            "pug",
            "typescript",
            "typescriptreact",
            "vue",
          },
        },
      },
    },
  },
  {
    "brianhuster/live-preview.nvim",
    cmd = "LivePreview",
    ft = { "html", "css", "javascript", "javascriptreact", "typescript", "typescriptreact" },
    config = function()
      require("livepreview.config").set({
        port = 5500,
        browser = "default",
        sync_scroll = true,
      })
      vim.api.nvim_create_autocmd("InsertLeavePre", {
        pattern = { "*.html", "*.css", "*.js", "*.jsx", "*.ts", "*.tsx" },
        callback = function()
          if vim.bo.modifiable then
            vim.cmd("silent! write")
          end
        end,
      })
    end,
  },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "html-lsp",
        "css-lsp",
        "tailwindcss-language-server",
        "eslint-lsp",
        "emmet-language-server",
        "prettierd",
      })
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        javascript = { "prettierd" },
        javascriptreact = { "prettierd" },
        typescript = { "prettierd" },
        typescriptreact = { "prettierd" },
        html = { "prettierd" },
        css = { "prettierd" },
        scss = { "prettierd" },
        graphql = { "prettierd" },
        yaml = { "prettierd" },
        json = { "prettierd" },
        jsonc = { "prettierd" },
      },
    },
  },
  {
    "vuki656/package-info.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    event = "BufRead package.json",
    opts = {},
    keys = {
      {
        "<leader>cpi",
        function()
          require("package-info").install()
        end,
        desc = "Install package",
      },
      {
        "<leader>cpu",
        function()
          require("package-info").update()
        end,
        desc = "Update package",
      },
      {
        "<leader>cpd",
        function()
          require("package-info").delete()
        end,
        desc = "Delete package",
      },
      {
        "<leader>cpc",
        function()
          require("package-info").change_version()
        end,
        desc = "Change package version",
      },
    },
  },
}
