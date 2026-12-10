if true then
	vim.pack.add({
		"https://github.com/rafamadriz/friendly-snippets", -- dep
		"https://github.com/xzbdmw/colorful-menu.nvim", -- dep
		"https://github.com/saghen/blink.lib",
		"https://github.com/saghen/blink.cmp",
	})

	require("colorful-menu").setup()
	local blink_cmp = require("blink.cmp")
	blink_cmp.build():pwait()
	blink_cmp.setup({
		keymap = {
			preset = "none",
			-- "fallback" should be removed if you have another identic keymap as below somehwere else,
			-- and its triggering after the blink cmp fire
			["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
			["<C-y>"] = { "hide", "fallback" },
			["<CR>"] = { "accept", "fallback" },
			["<C-p>"] = { "select_prev", "fallback" },
			["<C-n>"] = { "select_next", "fallback" },
			["<C-b>"] = {
				function(cmp)
					if cmp.is_documentation_visible() then
						cmp.scroll_documentation_up(4)
						return true -- dont give ^B into buffer
					end
				end,
				"fallback",
			},
			["<C-f>"] = {
				function(cmp)
					if cmp.is_documentation_visible() then
						cmp.scroll_documentation_down(4)
						return true -- dont give ^F into buffer
					end
				end,
				"fallback",
			},
			["<TAB>"] = { "accept", "fallback" },
			["<C-u>"] = {
				function(cmp)
					if cmp.is_signature_visible() then
						cmp.scroll_signature_up(4)
						return true -- dont give ^U into buffer
					end
				end,
				"fallback",
			},
			["<C-d>"] = {
				function(cmp)
					if cmp.is_signature_visible() then
						cmp.scroll_signature_down(4)
						return true -- dont give ^D into buffer
					end
				end,
				"fallback",
			},
			["<C-s>"] = { "show_signature", "hide_signature", "fallback" },
			-- ["<C-b>"] = { "scroll_documentation_up", "fallback" },
            -- ["<C-f>"] = { "scroll_documentation_down", "fallback" },
            -- ["<C-u>"] = { "scroll_signature_up", "fallback" },
            -- ["<C-d>"] = { "scroll_signature_down", "fallback" },
		},
		completion = {
			menu = {
				-- min_width = 20,
				max_height = 15,
				draw = {
					columns = {
						{ "label", "label_description", gap = 1 },
						{ "kind_icon", "kind", gap = 1 },
					},
					-- uncomment this when you will remove colorful-menu plugin and below function
					-- treesitter = { "lsp" },
					components = {
						label = {
							width = { fill = true, max = 60 },
							text = function(ctx)
								local highlights_info = require("colorful-menu").blink_highlights(ctx)
								if highlights_info ~= nil then
									-- Or you want to add more item to label
									return highlights_info.label
								else
									return ctx.label
								end
							end,
							highlight = function(ctx)
								local highlights = {}
								local highlights_info = require("colorful-menu").blink_highlights(ctx)
								if highlights_info ~= nil then
									highlights = highlights_info.highlights
								end
								for _, idx in ipairs(ctx.label_matched_indices) do
									table.insert(highlights, { idx, idx + 1, group = "BlinkCmpLabelMatch" })
								end
								return highlights
							end,
						},
						kind_icon = {
							ellipsis = false,
							text = function(ctx)
								return ctx.kind_icon .. ctx.icon_gap
							end,
							highlight = function(ctx)
								return "BlinkCmpKind" .. ctx.kind
							end,
						},
						kind = {
							ellipsis = false,
							text = function(ctx)
								return ctx.kind
							end,
							highlight = function(ctx)
								return "BlinkCmpKind" .. ctx.kind
							end,
						},
					},
				},
				-- border = { "┏", "━", "┓", "┃", "┛", "━", "┗", "┃" },
				-- border = { "◤", "∿", "◥", "⌇", "◢", "∿", "◣", "⌇" },
				border = "rounded",
				scrollbar = false,
				auto_show = false,
			},
			list = {
				selection = {
					preselect = true,
					auto_insert = false,
				},
			},
			documentation = {
				window = {
					scrollbar = true,
					-- border = { "┏", "━", "┓", "┃", "┛", "━", "┗", "┃" },
					border = "rounded",
				},
				auto_show = false,
				auto_show_delay_ms = 200,
			},
			ghost_text = { enabled = true },
		},
		sources = {
			-- default = { "lsp", "path", "snippets", "buffer" },
			providers = {
				path = {
					opts = {
						show_hidden_files_by_default = true,
					},
				},
			},
		},
		cmdline = {
			completion = { menu = { auto_show = false } },
		}, 
		snippets = {
			-- preset = "luasnip",
		},
		signature = {
			enabled = true,
			window = {
				-- border = { "┏", "━", "┓", "┃", "┛", "━", "┗", "┃" },
				border = "rounded",
			},
			trigger = {
				show_on_trigger_character = false,
				show_on_insert_on_trigger_character = false,
			},
		},
	})
end
