if true then    
	vim.cmd.colorscheme("islands_dark")

    -- this is to fix go weird coloring because of semantic token settings for go lsp
    vim.api.nvim_set_hl(0, "@lsp.type.type.go", { link = "@type.builtin" })
    vim.api.nvim_set_hl(0, "@lsp.typemod.type.definition.go", { link = "@variable" })
    -- vim.api.nvim_set_hl(0, "@lsp.typemod.type.defaultLibrary.go", { link = "@type.builtin" })
end
