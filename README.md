mrp-dotfiles
============

My personal dotfiles.

## Contents

- `dotfiles/.vimrc` — Vim configuration using Vundle for plugin management.
  Sets up the `xoria256` colorscheme, 3-space indentation, and a curated set
  of plugins (NERDTree, fugitive, tagbar, airline, CtrlP, fzf, ag, gitgutter,
  syntastic, ultisnips, clang-format, augment, etc.) with `,` as the leader
  key.
- `dotfiles/.config/nvim/` — Neovim configuration using `lazy.nvim` for
  plugin management. Mirrors the Vim setup with 3-space indentation, and
  lazy-loaded equivalents of the same plugin set
  (NERDTree, fugitive, gitgutter, tagbar, CtrlP, fzf, ag,
  airline/bufferline, clang-format, jsonnet), plus `blink.cmp` for
  autocompletion (LSP, path, snippet, and buffer sources with the
  Tab-to-accept `super-tab` keymap preset; disabled in markdown buffers) and
  `numbers.vim` for relative
  line numbers (`<leader>n` toggles it off/on to show absolute numbers).
  Markdown buffers soft-wrap at word boundaries with `j`/`k` moving by
  screen line, and add `no-neck-pain.nvim` (`<leader>cc` centers an
  80-column text window), `mkdnflow.nvim` (list continuation, links,
  tables; its clashing `<leader>` maps moved under `<leader>m`) and
  `markdown-preview.nvim` (`<leader>mp` opens a live preview in the default
  browser; inside a toolbox it opens it on the host via `flatpak-spawn`).
  Uses the `vscode.nvim` colorscheme with a transparent background and
  follows the terminal's light/dark theme live: Neovim detects
  `'background'` from the terminal and updates it on theme-change
  notifications, and the colorscheme, airline theme and highlight tweaks
  follow it. `autoload/airline/themes/vscode.vim` is a matching airline theme
  (colors from vscode.nvim's lualine theme, VS Code blue in both modes).
  Symlink the whole directory
  to `~/.config/nvim` so the `lua/mrp/*` local modules (e.g.
  `lua/mrp/gitdiff.lua`, a fugitive-based git diff workflow exposing
  `<leader>gd` and `<leader>q`) are on Neovim's `runtimepath`.
- `dotfiles/.tmux.conf` — tmux configuration. Uses `C-a` as the prefix,
  enables mouse and system-clipboard support, sets a 256-color terminal and
  10k-line scrollback, a status bar whose colours follow the terminal's
  light/dark theme (`#{client_theme}`), vim-style pane navigation,
  `prefix + Tab` to jump to the last window, splits (`%`, `"`) and new
  windows (`c`) that open in the current pane's directory, an SSH-agent-forwarding
  workaround via `~/.ssh/ssh_auth_sock` (on server start, if that symlink
  isn't a live socket, it is pointed at the starting client's agent, e.g.
  GNOME's `gcr-ssh-agent` on a desktop), a `prefix + u` binding to spawn
  a two-pane dev window via `~/bin/tmux-new-dev-window`, a `prefix + S`
  binding that sorts the session's windows by name (ascending,
  case-insensitive ASCII order, so bracketed names like `[home]` come first)
  while keeping the current and last windows, and escape-sequence
  passthrough (`allow-passthrough all`) so apps like Claude Code can send
  desktop notifications to the outer terminal, even from background windows.
- `dotfiles/.config/ghostty/config.ghostty` — Ghostty terminal configuration.
  Follows the desktop light/dark preference (`Adwaita` / `Adwaita Dark
  Custom`), SF Mono at 10pt.
- `dotfiles/.config/ghostty/themes/Adwaita Dark Custom` — Ghostty's built-in
  Adwaita Dark with a custom `#232627` background.
- `scripts/setup-fedora.sh` — Fedora bootstrap script. Installs `neovim`,
  `tmux`, and `ghostty` via `dnf` (enabling the `scottames/ghostty` COPR
  first), creates the symlinks below, and appends the editor/`vi` alias lines
  to `~/.bashrc` if missing.

## Setup

On Fedora, run `scripts/setup-fedora.sh`. It installs the packages, links the
dotfiles into place, and configures `~/.bashrc`. The symlinks it creates are:

- `~/.config/nvim` → `dotfiles/.config/nvim`
- `~/.config/ghostty/config.ghostty` → `dotfiles/.config/ghostty/config.ghostty`
- `~/.config/ghostty/themes` → `dotfiles/.config/ghostty/themes`
- `~/.tmux.conf` → `dotfiles/.tmux.conf`
- `~/.vimrc` → `dotfiles/.vimrc`
