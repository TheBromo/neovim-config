return {
	specs = { "https://github.com/dmtrKovalenko/fff.nvim" },
	setup = function()
		-- Fetch the library if it is missing, e.g. when the install hook was
		-- interrupted. Runs in the background and does nothing if it exists.
		require("fff.download").ensure_downloaded({}, function(ok, err)
			if not ok then
				vim.schedule(function()
					vim.notify("fff.nvim: " .. tostring(err), vim.log.levels.WARN)
				end)
			end
		end)

		require("fff").setup({ prompt = "🪿 " })

		vim.keymap.set("n", "<leader>sf", function()
			require("fff").find_files()
		end, { desc = "FFFind FFFiles" })

		vim.keymap.set("n", "<leader>sg", function()
			require("fff").live_grep({ prompt = "🦆 " })
		end, { desc = "Live grep" })

		vim.keymap.set("n", "<leader>sw", function()
			require("fff").live_grep({ prompt = "🦆 ", query = vim.fn.expand("<cword>") })
		end, { desc = "Search current word" })

		vim.keymap.set("n", "<leader>sz", function()
			require("fff").live_grep({
				prompt = "🦆 ",
				grep = {
					modes = { "fuzzy", "plain" },
				},
			})
		end, { desc = "Fuzzy grep" })
	end,
}
