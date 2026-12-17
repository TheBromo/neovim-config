-- <C-h/j/k/l> move between Neovim windows and, at the edge, into the
-- neighbouring Rex pane. The Rex half of the plugin is loaded by the rex module
-- in nixos-config; keep both on the same version.
return {
	specs = {
		{ src = "https://github.com/baggiponte/rex-navigator.nvim", version = "v0.1.1" },
	},
	setup = function()
		require("rex-navigator").setup({ wrap = false })

		-- The plugin maps the keys only inside Rex.
		if not require("rex-navigator").source_block_id() then
			for _, key in ipairs({ "h", "j", "k", "l" }) do
				vim.keymap.set("n", "<C-" .. key .. ">", "<C-w>" .. key, { desc = "Go to the window " .. key })
			end
		end
	end,
}
