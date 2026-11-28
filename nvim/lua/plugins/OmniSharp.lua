-- C# / .NET customizations.
-- The LazyVim .NET extra handles OmniSharp, Treesitter and Mason packages.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        omnisharp = {
          enable_roslyn_analyzers = true,
          organize_imports_on_format = true,
          enable_import_completion = true,
          on_attach = function(client)
            -- Normalize OmniSharp's non-standard semantic-token names.
            if client.name == "omnisharp" then
              local tokens = client.server_capabilities.semanticTokensProvider
              if tokens and tokens.legend then
                for _, list in ipairs({ tokens.legend.tokenModifiers, tokens.legend.tokenTypes }) do
                  for i, value in ipairs(list) do
                    list[i] = value:gsub("%s+", "_")
                  end
                end
              end
            end
          end,
        },
        -- Remove this override if you also work with F#.
        fsautocomplete = { enabled = false },
      },
    },
  },
}
