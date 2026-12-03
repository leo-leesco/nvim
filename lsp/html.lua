---@brief
---
--- https://github.com/kristoff-it/superhtml
---
--- HTML Language Server & Templating Language Library
---
--- This LSP is designed to tightly adhere to the HTML spec as well as enforcing
--- some additional rules that ensure HTML clarity.
---
--- If you want to disable HTML support for another HTML LSP, add the following
--- to your configuration:
---
--- ```lua
--- vim.lsp.config('superhtml', {
---   filetypes = { 'superhtml' }
--- })
--- ```

local server = "superhtml"
vim.api.nvim_create_autocmd("FileType", {
	pattern = "html",
	once = true,
	callback = function()
		require "ensure_installed" (server, { "brew install", server })
	end,
})

---@type vim.lsp.Config
return {
	cmd = { 'superhtml', 'lsp' },
	filetypes = { 'superhtml', 'html' },
	root_markers = { '.git' },
}
