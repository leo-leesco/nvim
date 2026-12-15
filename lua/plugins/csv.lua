return {
	"chrisbra/csv.vim",
	init = function()
		if vim.bo.filetype == "csv" then
			vim.opt.formatprg = ":ArrangeColumn"
			-- vim.opt.equalprg = ":ArrangeColumn"
			-- TODO mimick configuration for `formatprg` in `plugin/autosave.lua`
		end
	end
}
