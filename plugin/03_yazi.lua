-- if you return, seek for neotree/oil file managers instead of yazi or try to change yazi highlights
if true then
	vim.pack.add({
		"https://github.com/nvim-lua/plenary.nvim", -- dep
		"https://github.com/mikavilpas/yazi.nvim",
	})

    require("yazi").setup({
        floating_window_scaling_factor = 0.8,
        open_for_directories = true, -- instead of netrw
        init = function()
            vim.g.loaded_netrwPlugin = 1
        end,
    })

	vim.keymap.set("n", "<leader>e", function()
		require("yazi").yazi()
	end, { desc = "Open the file manager", silent = true })
end
