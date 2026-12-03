local base = "superhtml"
require "ensure_installed" (base, { "brew install", base })
vim.opt.formatprg = base .. " fmt"
