require("options")
require("mappings")
require("autocommands")

local plugin_modules = {
	"plugins.guess_indent",
	"plugins.fzf",
	"plugins.fff",
	"plugins.lsp",
	"plugins.dap",
	"plugins.completions",
	"plugins.autoformat",
	"plugins.autopairs",
	"plugins.colorscheme",
	"plugins.indent_blankline",
	"plugins.gitsigns",
	"plugins.mini",
	"plugins.rex_navigation",
	"plugins.nvimtree",
	"plugins.oil",
	"plugins.undotree",
	"plugins.treesitter",
	"plugins.todo",
	"plugins.fugitive",
}

-- INFO:
-- update :packupdate
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if kind ~= "install" and kind ~= "update" then return end
		if name == "fff.nvim" then
			-- Download the prebuilt library from the GitHub release (falls back to
			-- cargo build). `nix run .#release` compiled it from source, which
			-- blocked Neovim for many minutes on a fresh machine.
			if not ev.data.active then vim.cmd.packadd("fff.nvim") end
			require("fff.download").download_or_build_binary()
		end
		if name == 'nvim-treesitter' then
			if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
			vim.cmd 'TSUpdate'
			return
		end
	end,
})

local modules = {}
local all_specs = {}
for _, mod in ipairs(plugin_modules) do
	local ok, m = pcall(require, mod)
	if ok and m and m.specs then
		vim.list_extend(all_specs, m.specs)
		table.insert(modules, m)
	elseif not ok then
		vim.notify("Failed to load " .. mod .. ": " .. tostring(m), vim.log.levels.WARN)
	end
end

vim.pack.add(all_specs, { load = true })

for _, m in ipairs(modules) do
	if m.setup then m.setup() end
end
