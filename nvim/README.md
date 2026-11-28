# Neovim

This configuration is built on LazyVim and targets a recent Neovim release (0.11+).

## Language support

Language extras are enabled in `lazyvim.json`:

| Language | LSP / intelligence | Formatting | Linting / debugging |
| --- | --- | --- | --- |
| PHP | Intelephense | PHP-CS-Fixer | PHPCS, Xdebug |
| Python | BasedPyright | Ruff | Ruff, debugpy |
| JavaScript / TypeScript | vtsls | Prettier | ESLint |
| HTML / CSS / SCSS | html, cssls, Emmet | Prettier | LSP diagnostics |
| Tailwind CSS | Tailwind CSS language server | Prettier | LSP diagnostics |
| C# / .NET | OmniSharp | CSharpier | .NET debugger |
| Go | gopls | gofmt / goimports | LSP diagnostics |
| Rust | rust-analyzer | rustfmt | Cargo tooling |
| JSON / YAML | jsonls, yamlls | Prettier | LSP diagnostics |
| Lua | lua_ls (LazyVim) | StyLua | LSP diagnostics |
| RASI | Treesitter parser | — | — |

## PHP setup

Install the PHP runtime and Composer using your system package manager. For Arch/CachyOS:

```sh
sudo pacman -S php composer
```

Then install the project tools from Neovim's Mason UI or with `:Mason`:

- `intelephense` — PHP language server (configured by the LazyVim PHP extra)
- `php-cs-fixer` — formatting
- `phpcs` — linting
- `php-debug-adapter` — Xdebug adapter

The PHP runtime and Composer are external system dependencies; Mason does not replace them.

For Laravel projects, install dependencies in the project as usual:

```sh
composer install
php artisan serve
```

### Xdebug

Install and enable Xdebug for the PHP version used by your project. Configure Xdebug to connect to the editor on port `9003`, for example:

```ini
xdebug.mode=debug
xdebug.start_with_request=yes
xdebug.client_host=127.0.0.1
xdebug.client_port=9003
```

In Neovim, start the DAP listener with `<leader>dc` (or use the DAP menu) and set breakpoints with `<leader>db`. The launch configuration listens on port 9003. For remote containers or VMs, change `xdebug.client_host` and add path mappings that match the remote project path.

## Useful keymaps

| Key | Action |
| --- | --- |
| `F5` / `<leader>rr` | Run current file / project |
| `<leader>rf` | Format current file or selection |
| `<leader>dj` / `<leader>dk` | Next / previous diagnostic |
| `<leader>vp` / `<leader>vq` | Start / stop Live Preview |
| `<leader>cv` | Select Python virtual environment |
| `<leader>dPt` / `<leader>dPc` | Debug Python method / class |
| `jj` in insert mode | Escape to normal mode |

Project-based runners expect the relevant project toolchain to be installed (Node.js, Go, Rust/Cargo, or .NET SDK). TypeScript file execution uses `npx tsx`; install `tsx` in the project or let npx fetch it.

## After updating

Open Neovim and run:

```vim
:Lazy sync
:Mason
:checkhealth
```

Restart Neovim after plugin installation. Run `:LspInfo` in a source file to check which language server attached.
