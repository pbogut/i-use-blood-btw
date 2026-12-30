# I use Blood BTW

Linux command-line tools ported from [i-use-rust-btw](https://github.com/pbogut/i-use-rust-btw).

## Build and test

Use [Blood 0.0.27](https://github.com/anomalyco/blood/releases/tag/v0.0.27),
Clang 16 or newer and GNU Make. Building `razer-battery` also requires the
HIDAPI hidraw library (`hidapi` on Arch, `libhidapi-dev` on Debian). The
first build fetches Blood's MessagePack package at the revision in `package.lock`.

```sh
make                    # build the commands in bin/
make niri-focus         # build one command
make test check         # run tests, type checking and lint
make install            # install in ~/.local/bin
```

Set `BLOOD=/path/to/blood` if the compiler isn't on `PATH`. To install
elsewhere, use `make install PREFIX=/usr/local` or set `DESTDIR` for staging.

## Git

`git-new [--json] [host/][owner/]repo` creates a bare repository in `.bare`, a `.git`
pointer and a `master` worktree. The default host is `github.com` and the
default owner is `$USER`.

With `--json`, `git-new` writes one object to stdout on success. `path` is
the absolute path to the worktree, `branch` is `master`, `origin` is the SSH
URL and `bare_path` is the absolute path to `.bare`. Diagnostics go to stderr.

`git-clone-bare [host/][owner/]repo` also accepts repository URLs. It creates a
worktree for the default branch and sets its upstream. Both commands use
`$PROJECTS/host/owner/repo`, with the current directory as the default project
root. Clone destinations are lowercased.

## Neovim

```sh
nvru --servername /path/to/nvim.sock -c 'set number' -c 'echo winnr()'
nvim-lsp-log --server clangd
```

`nvru` uses `--servername`, then `--server-id`, then `$NVIM`. It sends each
command over the same MessagePack RPC connection. `nvim-lsp-log` prints existing
messages and follows writes to `~/.local/state/nvim/lsp.log` or `--log-file PATH`.
`--server` matches part of a server name and omits the server prefix. Restart
the command if another program replaces the log file.

## Hyprland and Niri

```sh
hypr-focus left --switch-monitor
hypr-prop --class --title
niri-focus down --switch-workspace --skip-empty-named-workspaces
niri-focus next-workspace
niri-prop --listen --app-id
niri-named-workspace move code --output DP-1 --column-width 50%
```

Both focus commands take `left`, `right`, `up` or `down`. They try a Neovim
split first unless you pass `--skip-nvim`. Include `:nvim:ID:` in the window
title. The ID can be an absolute socket path, the ID from
`/run/user/UID/nvim.ID.0`, or `H/SESSION/WORKSPACE` for Herdr.

At a split edge, the commands check pane markers in the title: ` |w$PID:PANE`
for WezTerm, ` |t$ID` for tmux, and `Zellij (SESSION)` at the start for Zellij.
These paths use the corresponding CLI. WezTerm also needs `wtype` and
Ctrl+Alt+h/j/k/l pane bindings. Niri also supports `herdr`, `herdr-app` and
`hc`. Hyprland needs the Lua dispatcher API for scrolling layout navigation.

Without field flags, the property commands print one JSON object per window.
`hypr-prop` listens for changes. `niri-prop` prints the current window and
exits unless you pass `--listen`.

`niri-named-workspace` takes `focus` or `move` and prints the workspace ID.
If the name is new, it uses an empty unnamed workspace on the chosen output.
`--column-width` and `--window-width` accept pixels or percentages, with
a sign for relative changes. Use `--window-width=-20` for a negative value.

Run `niri-layout-czar` once per Niri session. It watches for changes to the
number of tiled windows, maximizes a lone tile, and unmaximizes it when a
second tile arrives. It ignores floating windows when counting tiles.

## Razer battery

`razer-battery` reads the battery level of a Razer Naga V2 HyperSpeed through
USB receiver `1532:00b4`. Your user needs access to its `/dev/hidraw` node.
The [Razer Control udev rule](https://github.com/voidrlm/razer-control/blob/main/70-razer-control.rules)
works for this receiver. Replug it after installing the rule.

The command prints a percentage and exits 0 on success. Exit 2 means the
receiver timed out waiting for the mouse. Move it to wake it up. Other errors
exit 1. Diagnostics go to stderr.

## License

MIT, as in the original repository.
