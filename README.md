# nvim

Personal [Neovim] config built around [mini.nvim], based on the MiniMax starter.

## Requirements

- [Neovim] 0.12+ (uses `vim.pack`, `vim.lsp.config`)
- [Git]
- _(Optional, recommended)_ [ripgrep] for the grep pickers.
- _(Optional, recommended)_ [`nvim-treesitter` build deps] (C compiler + `tree-sitter` CLI).
- _(Optional, recommended)_ Terminal emulator (or GUI) with [true color] and [Nerd Font icon][nerd font] support.
  No need for a full Nerd Font; [`NerdFontsSymbolsOnly`] as a fallback is usually enough.
  [Ghostty] and [Kitty] already ship with Nerd Font symbols built in.

## Try it out

Clone into an isolated config so it won't touch your normal setup:

```sh
git clone https://github.com/nbetm/nvim ~/.config/nvim-nbetm
```

Launch under a namespaced app name:

```sh
NVIM_APPNAME=nvim-nbetm nvim
```

`NVIM_APPNAME` reroutes Neovim's config, data, state, and cache dirs to their `nvim-nbetm` counterparts.
Fully isolated from your default Neovim.
See `:h NVIM_APPNAME`.

First launch bootstraps `mini.nvim` and queues treesitter parser installs in the background.
Give it a few seconds, then `:checkhealth` to verify.

To remove everything:

```sh
rm -rf ~/.config/nvim-nbetm \
    ~/.local/share/nvim-nbetm \
    ~/.local/state/nvim-nbetm \
    ~/.cache/nvim-nbetm
```

## Where to look

Plugin files load alphabetically.
The numeric prefixes set the load order.
Each file opens with a comment that says what it does.

```plain
init.lua                # entrypoint and loading helpers
plugin/10_options.lua   # options + diagnostics config
plugin/20_keymaps.lua   # leader mappings + clue groups
plugin/30_mini.lua      # mini.nvim module setup
plugin/40_plugins.lua   # non-mini plugins, LSP, formatters
plugin/50_filetypes.lua # filetype detection
plugin/60_rex.lua       # session reporting for Rex
lua/                    # in-house modules (blame, codenotes, notes, git_files, floatterm)
colors/nord-deep.lua    # vendored colorscheme
after/ftplugin/         # per-filetype config
after/lsp/              # LSP server configs
snippets/               # global snippets, per-language ones in after/snippets/
```

`codenotes.lua` is inspired by @thornycrackers's [`qfnotes.lua`].

[ghostty]: https://ghostty.org/
[git]: https://git-scm.com/
[kitty]: https://sw.kovidgoyal.net/kitty/
[mini.nvim]: https://github.com/nvim-mini/mini.nvim
[neovim]: https://neovim.io/
[nerd font]: https://www.nerdfonts.com/
[ripgrep]: https://github.com/BurntSushi/ripgrep#installation
[true color]: https://github.com/termstandard/colors#truecolor-support-in-output-devices
[`nerdfontssymbolsonly`]: https://github.com/ryanoasis/nerd-fonts/releases/latest
[`nvim-treesitter` build deps]: https://github.com/nvim-treesitter/nvim-treesitter/tree/main?tab=readme-ov-file#requirements
[`qfnotes.lua`]: https://github.com/thornycrackers/nix-config/blob/master/src/nvim/lua/qfnotes.lua
