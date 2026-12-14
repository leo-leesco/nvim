return {
	"chrisbra/csv.vim",
	ft = "csv",
	config = function()
		vim.opt.formatprg = ":ArrangeColumn"
		vim.opt.equalprg = ":ArrangeColumn"
	end
}
