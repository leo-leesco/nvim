local format_sync_grp = vim.api.nvim_create_augroup("FormatOnSave", { clear = true })

vim.api.nvim_create_autocmd("BufWritePre", {
	group = format_sync_grp,
	pattern = "*",
	callback = function(args)
		if not vim.bo[args.buf].modifiable or vim.bo[args.buf].readonly then
			return
		end

		local clients = vim.lsp.get_clients({ bufnr = args.buf })

		for _, client in ipairs(clients) do
			if client:supports_method("textDocument/formatting") then
				vim.lsp.buf.format({
					bufnr = args.buf,
					id = client.id,
					async = false,
				})
				return
			end
		end

		-- fallback : if fmtprg is an ex-command, run it on all lines (must take a range), otherwise indent as best-effort
		local fmtprg = vim.bo[args.buf].formatprg
		if fmtprg ~= "" then
			local view = vim.fn.winsaveview()
			if fmtprg:sub(1, 1) == ":" then
				-- Strip leading ':' and run across all lines (1,$)
				local cmd = vim.trim(fmtprg:sub(2))
				vim.cmd("%" .. cmd)
			else
				vim.cmd("normal! gggqG")
			end
			vim.fn.winrestview(view) -- restore cursor position
		end
	end,
})

vim.opt.formatoptions = "jcqrn"
