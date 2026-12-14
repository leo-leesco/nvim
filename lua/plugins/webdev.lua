local emmet_leader_key = "<leader>"
return {
	"mattn/emmet-vim",
	ft = { "html", "css", "astro", "js" },

	init = function()
		vim.g.user_emmet_mode = "nv"
		vim.g.user_emmet_leader_key = emmet_leader_key
	end,

	keys = {
		-- commented-out mapping are there for reference only
		-- { mode = "v",          "=",                     "<Plug>(emmet-code-pretty)",         remap = true },
		{ mode = "n",          emmet_leader_key .. "j",  "<Plug>(emmet-merge-lines)",         remap = true },
		-- { mode = "n",          emmet_leader_key .. "A", "<Plug>(emmet-anchorize-summary)",   remap = true },
		-- { mode = "n",          emmet_leader_key .. "a", "<Plug>(emmet-anchorize-url)",       remap = true },
		-- { mode = "n",          emmet_leader_key .. "k", "<Plug>(emmet-remove-tag)",          remap = true },
		{ mode = "n",          emmet_leader_key .. "s",  "<Plug>(emmet-split-join-tag)",      remap = true },
		-- { mode = "n",          emmet_leader_key .. "/", "<Plug>(emmet-toggle-comment)",      remap = true },
		{ mode = "n",          emmet_leader_key .. "gc", "<Plug>(emmet-toggle-comment)",      remap = true },
		-- { mode = "n",          emmet_leader_key .. "I", "<Plug>(emmet-image-encode)",        remap = true },
		-- { mode = "n",          emmet_leader_key .. "i", "<Plug>(emmet-image-size)",          remap = true },
		{ mode = "n",          emmet_leader_key .. "p",  "<Plug>(emmet-move-prev)",           remap = true },
		{ mode = "n",          emmet_leader_key .. "n",  "<Plug>(emmet-move-next)",           remap = true },
		{ mode = "v",          emmet_leader_key .. "h",  "<Plug>(emmet-move-prev)",           remap = true },
		{ mode = "v",          emmet_leader_key .. "l",  "<Plug>(emmet-move-next)",           remap = true },
		{ mode = "v",          emmet_leader_key .. "k",  "<Plug>(emmet-balance-tag-outword)", remap = true },
		{ mode = "v",          emmet_leader_key .. "j",  "<Plug>(emmet-balance-tag-inward)",  remap = true },
		{ mode = "n",          "cst",                    "<Plug>(emmet-update-tag)",          remap = true },
		-- { mode = "n",          emmet_leader_key .. ";", "<Plug>(emmet-expand-word)",         remap = true },
		{ mode = { "v", "n" }, "<Tab>",                  "<Plug>(emmet-expand-abbr)",         remap = true },
		{ mode = "i",          "<Tab>",                  "<C-o><Plug>(emmet-expand-abbr)",    remap = true },
	}
}
