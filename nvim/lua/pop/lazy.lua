-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		error("Error cloning lazy.nvim:\n" .. out)
	end
end

---@type vim.Option
local rtp = vim.opt.rtp
rtp:prepend(lazypath)

-- [[ Configure and install plugins ]]
--
--  To check the current status of your plugins, run
--    :Lazy
--
--  You can press `?` in this menu for help. Use `:q` to close the window
--
--  To update plugins you can run
--    :Lazy update
--
-- NOTE: Here is where you install your plugins.
require("lazy").setup({
	require("pop.plugins.onedark"), -- Colorscheme
	require("pop.plugins.highlight-colors"), -- Colors #AA0022

	require("pop.plugins.guess-indent"), -- Detect tabstop and shiftwidth automatically
	require("pop.plugins.git-signs"), -- Adds git related signs to the gutter, as well as utilities for managing changes
	require("pop.plugins.which-key"), -- Useful plugin to show you pending keybinds.
	require("pop.plugins.telescope"), -- Fuzzy Finder (files, lsp, etc)

	require("pop.plugins.lazy-dev"), -- `lazydev` configures Lua LSP for your Neovim config, runtime and plugins
	require("pop.plugins.lsp-config"), -- Main LSP Configuration
	require("pop.plugins.conform"), -- Autoformat
	require("pop.plugins.blink"), -- Autocompletion

	require("pop.plugins.todo-comments"), -- Highlight todo, notes, etc in comments
	require("pop.plugins.mini"), -- Collection of various small independent plugins/modules
	require("pop.plugins.treesitter"), -- Highlight, edit, and navigate code
	require("pop.plugins.rustacean"), -- Rust
	require("pop.plugins.dap"), -- Debugger
	require("pop.plugins.dap-ui"), -- Debugger UI
	require("pop.plugins.rust"), -- Rust format on save
	require("pop.plugins.crates"), -- Rust crates

	-- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
	--
	--  Here are some example plugins that I've included in the Kickstart repository.
	--  Uncomment any of the lines below to enable them (you will need to restart nvim).
	--
	-- require 'kickstart.plugins.debug',
	-- require 'kickstart.plugins.indent_line',
	-- require 'kickstart.plugins.lint',
	-- require 'kickstart.plugins.autopairs',
	-- require 'kickstart.plugins.neo-tree',
	-- require 'kickstart.plugins.gitsigns', -- adds gitsigns recommend keymaps
}, {
	ui = {
		-- If you are using a Nerd Font: set icons to an empty table which will use the
		-- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
		icons = vim.g.have_nerd_font and {} or {
			cmd = "⌘",
			config = "🛠",
			event = "📅",
			ft = "📂",
			init = "⚙",
			keys = "🗝",
			plugin = "🔌",
			runtime = "💻",
			require = "🌙",
			source = "📄",
			start = "🚀",
			task = "📌",
			lazy = "💤 ",
		},
	},
})

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
