return {
  "snacks.nvim",
  opts = {
    dashboard = {
      preset = {
        pick = function(cmd, opts)
          return LazyVim.pick(cmd, opts)()
        end,
        header = [[
  ┌──────────────────────────────────┐
  │                                  │
  │           N E O V I M            │
  │       a focused workspace        │
  │                                  │
  └──────────────────────────────────┘
        ]],
      },
    },
  },
}
