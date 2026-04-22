# nvim-zen

Deterministic Neovim configuration optimized for low startup overhead, explicit behavior, and OS-managed tooling.

## Requirements

- Neovim 0.12+
- `git`
- `rg`
- `fd`
- LSP binaries in `PATH`:
  - `gopls`
  - `pyright-langserver`
  - `typescript-language-server`
  - `terraform-ls`
  - `yaml-language-server`
- Formatter binaries in `PATH`:
  - `stylua`
  - `black`
  - `shfmt`
  - `gofmt`
  - `terraform`

Install all of the above with your OS package manager.

## Bootstrap

1. Clone this repository.
2. Install `mini.deps` at the pinned tag:

```bash
git clone --filter=blob:none --branch v0.17.0 https://github.com/echasnovski/mini.deps ~/.local/share/nvim/site/pack/deps/start/mini.deps
```

3. (Optional) Add machine-local overrides:

```bash
cp lua/machine/example.lua lua/machine/local.lua
```

4. Start Neovim. Pinned plugins are installed by `mini.deps`.

## Operational model

- No plugin manages external binaries.
- Tooling requirements are validated at startup and fail loudly if missing.
- LSP and formatter definitions are centralized in `lua/infra/spec.lua`.
- Plugin versions are pinned in `lua/infra/deps.lua`.
- Treesitter only provides highlight and basic indentation.

## Debugging

- Run `:ZenHealth` to re-check dependency availability.
- Startup time warns when it exceeds the 20ms target.
