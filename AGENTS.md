## Universal Rules

These rules are meant to bootstrap a fresh project.

### Changes

- Make the smallest change that satisfies the request.
  Don't refactor, rename, or reformat unrelated code.
  Don't add abstractions or fallbacks I didn't ask for.
- Ask before you add a file or a project dependency.
- List unrelated problems at the end. Don't fix them.
- When the user asks a question, answer it first before making edits or running implementation commands.

### Quality

- Before recommending a fix design, check how sibling implementations (other adapters, providers, commands) handle the same concern.
  Follow the set patterns, if you deviate, say why.
- When changing code, update facts (names, fields, commands) in the docs.
  Change only the fact, not the prose around it.
- Ask when unsure. Don't make assumptions.
- Run the tests that cover a change after making it.
  Run the full suite once, when I say the edits are done.
  Report failures you can't fix.
- Fix root causes.
  Don't add a special case or suppress an error to make one scenario pass.
- If you repeatedly make an error or miss a pattern, offer to update AGENTS.md or docs.
- If your change makes a comment wrong, tell me.

### Prose

- Do not inject or rewrite prose (code comments, docstrings, documentation) unless explicitly asked.
  When asked, use plain language: active voice, one idea per sentence, numbers not adjectives.
  Use a colon only to introduce a list.
  Never join thoughts with a semicolon, dash, or colon. Write two sentences instead.
- Each sentence on its own line in markdown files.

### Testing

- Do not write tests unless I hand them over. The developer writes them to express intent.
  You may include a single happy-path usage example.
  Never generate test suites, test cases, or assertion-heavy examples.

### Version Control

- If a `.jj` directory exists, use jj instead of git.
- Never write to a remote (push, PRs, issues, comments).
  Fetch is the only remote command allowed.
- Don't commit or rewrite history unless I allow it for a task or a session.
- Never create a worktree or a jj workspace.

### Responses

- Be direct, technical, and short.

<!-- end-universal-rules -->

## Commands

- Format Lua with `stylua .`.
- Update plugins inside Neovim with `:lua vim.pack.update()`, then `:write` to confirm.
  State lives in `nvim-pack-lock.json`.
- Run health checks with `:checkhealth vim.lsp vim.treesitter nvim-treesitter provider`.
- Probe headless with `nvim --headless +'lua ...' +qa!`.
  Setup inside `later()` runs after the first draw.
  Wrap the probe in `vim.defer_fn(..., 200)` so it fires before quit.

## Critical rules

- Before customizing a mini module, read `:h MiniXxx.config`, then `:h MiniXxx-examples`, then `:h MiniXxx-overview`.
  When help is ambiguous, the source is canonical.
  Use a documented mini knob over a workaround.
- Fix noise at the layer that emits it.
  For LSP progress or diagnostics, try the server's `capabilities`, `settings`, or CLI flags before filtering in Neovim.
- Long comment blocks in this config are tutorials.
  Keep them when you clean up.
- Before renaming a `nord-deep` background colour name, ask.
  Other consumers of `nbetm/nix-config` may share those names.

## Where to look

`<pack>` is `~/.local/share/nvim/site/pack/core/opt/`.

- mini source: `<pack>/mini.nvim/lua/mini/<module>.lua`.
- nvim-lspconfig server defaults: `<pack>/nvim-lspconfig/lsp/<server>.lua`.
- Conform formatters: `<pack>/conform.nvim/lua/conform/formatters/<name>.lua`.
