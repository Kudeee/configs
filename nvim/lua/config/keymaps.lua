-- Keymaps are loaded on VeryLazy.
local map = vim.keymap.set

-- A quick, easy-to-remember insert-mode escape.
map("i", "jj", "<Esc>", { desc = "Escape insert mode" })

local function find_project_root(marker, start_dir)
  local match = vim.fs.find(marker, { path = start_dir, upward = true })[1]
  return match and vim.fn.fnamemodify(match, ":h") or nil
end

-- Run the current file in a bottom Snacks terminal.
-- Project-based languages use their normal project runner.
local function run_file()
  local file = vim.fn.expand("%:p")
  if file == "" then
    vim.notify("Save the file before running it", vim.log.levels.WARN)
    return
  end

  local ft = vim.bo.filetype
  local fname = vim.fn.shellescape(file)
  local dir = vim.fn.expand("%:p:h")

  local runners = {
    python = "python3 " .. fname,
    php = "php " .. fname,
    javascript = "node " .. fname,
    typescript = "npx tsx " .. fname,
    lua = "lua " .. fname,
    sh = "bash " .. fname,
    bash = "bash " .. fname,
    zsh = "zsh " .. fname,
    ruby = "ruby " .. fname,
  }

  local cmd = runners[ft]

  if ft == "go" then
    local root = find_project_root("go.mod", dir)
    cmd = root and ("cd " .. vim.fn.shellescape(root) .. " && go run .") or ("go run " .. fname)
  elseif ft == "rust" then
    local root = find_project_root("Cargo.toml", dir)
    if root then
      cmd = "cd " .. vim.fn.shellescape(root) .. " && cargo run"
    else
      vim.notify("Open a Cargo project to run Rust files", vim.log.levels.WARN)
      return
    end
  elseif ft == "cs" then
    local project = vim.fs.find("*.csproj", { path = dir, upward = true })[1]
    if project then
      cmd = "dotnet run --project " .. vim.fn.shellescape(project)
    else
      vim.notify("No .csproj found. Open a .NET project to run C# files", vim.log.levels.WARN)
      return
    end
  end

  if not cmd then
    vim.notify("No runner configured for filetype: " .. (ft == "" and "(none)" or ft), vim.log.levels.WARN)
    return
  end

  vim.cmd("silent! write")

  local script = cmd
    .. '\nstatus=$?'
    .. '\nprintf "\\n\\n──── Process exited with code %s ────\\n" "$status"'
    .. '\nread -r -n 1 -p "Press any key to close..." _'

  Snacks.terminal.open("bash -lc " .. vim.fn.shellescape(script), {
    win = {
      position = "bottom",
      height = 0.3,
    },
  })
end

map("n", "<F5>", run_file, { desc = "Run current file" })
map("n", "<leader>rr", run_file, { desc = "Run current file" })

map({ "n", "v" }, "<leader>rf", function()
  require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format file or selection" })

-- Diagnostic navigation.
map("n", "<leader>dj", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Next diagnostic" })

map("n", "<leader>dk", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Previous diagnostic" })

-- Live preview for web files.
map("n", "<leader>vp", "<cmd>LivePreview start<cr>", { desc = "Start live preview" })
map("n", "<leader>vq", "<cmd>LivePreview close<cr>", { desc = "Stop live preview" })
