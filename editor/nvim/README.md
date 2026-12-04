# Zerolang syntax highlighting for Neovim

Provides syntax highlighting for `.z` files, for zdata (`.zd`) files, which are
written in the same grammar (filetype `zdata`), and for Picodoc (`.pdoc`)
documents (filetype `picodoc`).

## Installation

### Manual

Copy (or symlink) the `syntax/` and `ftdetect/` directories into your Neovim config:

```sh
cp -r syntax ftdetect ~/.config/nvim/
```

### lazy.nvim

```lua
{
    dir = "~/path/to/zerolang/editor/nvim",
}
```

### vim-plug

```vim
Plug '~/path/to/zerolang/editor/nvim'
```

### packer.nvim

```lua
use { "~/path/to/zerolang/editor/nvim" }
```

## LSP (language server)

Build the server:

```sh
make bin/zls
```

`require("zerolang.lsp")` needs this `editor/nvim` directory on Neovim's
runtimepath (otherwise you get `module 'zerolang.lsp' not found`). Pick whichever
matches your setup.

### Standalone (no plugin manager)

Put this in `init.lua` — it adds the directory to the runtimepath itself, so it
works even without installing the syntax plugin above:

```lua
local zerolang = vim.fn.expand("~/path/to/zerolang") -- your checkout
vim.opt.runtimepath:prepend(zerolang .. "/editor/nvim")
require("zerolang.lsp").setup()
```

### lazy.nvim

lazy loads plugins *after* `init.lua` runs, so call `setup` from the plugin's
`config` — a bare top-level `require("zerolang.lsp")` would run too early and
fail with `module not found`:

```lua
{
    dir = "~/path/to/zerolang/editor/nvim",
    config = function()
        require("zerolang.lsp").setup()
    end,
}
```

`zls` then starts automatically for every `zerolang`, `zdata` and `picodoc` buffer — no other plugins
required, and `setup()` needs no paths: it locates `bin/zls` and `lib/system`
relative to this checkout. Pass `cmd` / `systemDir` (or set `$ZEROLANG_SYSTEM`)
to override; `srcDir` is optional and defaults to the workspace root `zls`
detects.

Completion autotriggers on `.`: typing a member access opens a popup of the
value's fields and methods (or a unit's top-level symbols), driven by Neovim's
built-in LSP completion. `setup()` sets `completeopt` to `menuone,noselect,popup`
buffer-locally (the global default is left alone) so the menu opens without
auto-selecting the first item and further typing filters it. When nvim-cmp or
blink.cmp is loaded, `setup()` leaves completion — and `completeopt` — to it:
two engines answering the same `.` draw two menus, sorted differently, and the
one on screen flips as you move. Pass `completion = false` to leave completion to
another engine `setup()` does not recognise, or `completion = true` to turn the
built-in one on regardless.

Signature help pops up automatically as you type a call — a floating window with
the callee's parameters and the active one highlighted — when you type a `:` or a
space, and on demand via `<C-k>` in insert mode. Because it is a separate popup
from the completion menu it also shows mid-call while the line does not yet
parse. Pass `signature = false` to `setup()` to turn it off.

One `zls` process serves a whole workspace: Neovim dedups clients by `root_dir`,
so every `.z` buffer under the same root shares a single server, which checks
the open buffers layered over the on-disk sources. Files in unrelated
directories get their own root — and their own server. See `docs/zls.pdoc` for
the full protocol contract.
