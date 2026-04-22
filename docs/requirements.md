
# Requirements

* The configuration must be fully reproducible from a fresh machine using only Git and system package managers
* Startup time must remain consistently low (target: under 20ms, no UI blocking)
* All core functionality must work without network access after initial setup
* The system must fail loudly when dependencies are missing (no silent degradation)
* Every component must be debuggable without relying on external frameworks
* The configuration must be readable and understandable within minutes
* All tools (LSPs, formatters, linters) must be installed and managed at the OS level
* The setup must work consistently across multiple machines (local, remote, servers)
* No hidden state or implicit behavior outside the configuration files

---

# Philosophical Constraints

* Treat the editor as infrastructure, not as a product or distribution
* Prefer native Neovim APIs over plugins whenever possible
* Minimize dependencies; every plugin must justify its existence
* Avoid abstraction layers that hide behavior or introduce indirection
* Prefer declarative configuration over imperative setup logic
* Ensure full ownership: you must understand every line of your config
* Optimize for long-term maintainability, not short-term convenience
* Avoid “magic” (auto-installers, auto-configs, implicit defaults)
* Separate portable configuration from machine-specific state
* Design for failure visibility, not silent resilience

---

# Technical Constraints

* All plugins must be version-pinned (tag or commit hash)
* Plugin loading must be lazy by default unless strictly necessary
* LSP configuration must be centralized and declarative
* No plugin should manage external binaries (no Mason-like tools)
* Treesitter usage must be limited to essential features only
* Keymaps must be explicit and scoped (no global side effects)
* Autocommands must be minimal and predictable
* No plugin should override core editor behavior unnecessarily
* Configuration structure must follow clear modular boundaries
* Machine-specific overrides must be isolated and gitignored

---

# Required Tech Stack

Core editor:

* Neovim 0.12+ (native LSP and Lua API required)

Plugin management:

* mini.deps (minimal, deterministic dependency management)

Language support:

* nvim-lspconfig (thin wrapper over native LSP)

Syntax parsing:

* nvim-treesitter (highlighting and basic indentation only)

Search and navigation:

* telescope.nvim (file search, grep, buffers)

Formatting:

* conform.nvim (external formatter orchestration)

System dependencies:

* LSP servers installed via OS package managers (gopls, pyright, terraform-ls, etc.)
* ripgrep (fast search)
* fd (file discovery)
* language-specific formatters (black, stylua, shfmt, etc.)

---

# Non-Goals (to stay disciplined)

* No UI frameworks or prebuilt distributions (e.g. LazyVim-style systems)
* No plugin-based package managers for external tools
* No heavy UI customization (statuslines, dashboards, themes beyond basics)
* No over-reliance on Treesitter advanced modules
* No attempt to replicate a full IDE experience

---

# Success Criteria

* You can clone the repo, install system tools, and be productive immediately
* You can explain every part of the system without external documentation
* You can debug any issue within minutes
* The setup remains stable across updates and environments
* The editor disappears from your cognitive load during work
