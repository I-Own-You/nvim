if true then
    vim.pack.add({
        "https://github.com/kyazdani42/nvim-web-devicons", -- dep
        "https://github.com/stevearc/oil.nvim",
    })

    require("oil").setup({
        default_file_explorer = true,
        columns = {
            "icon",
            -- "type",
            -- "permissions",
            -- "size",
            -- "mtime", -- last time file was modified
            -- "ctime", -- change the timestampt of the file with this
            -- "atime", -- last time file was accessed
            -- "birthtime", -- time when file was created
        },
        delete_to_trash = true, -- deleted files go to trash
        preview_win = {
            preview_method = "scratch",
        },
        keymaps = {
            ["g?"] = { "actions.show_help", mode = "n" },
            ["<CR>"] = "actions.select",
            ["<C-v>"] = { "actions.select", opts = { vertical = true } },
            ["<C-s>"] = { "actions.select", opts = { horizontal = true } },
            ["<C-t>"] = { "actions.select", opts = { tab = true } },
            ["<C-space>"] = "actions.preview",
            ["<C-c>"] = { "actions.close", mode = "n" },
            ["<C-S-`>"] = "actions.refresh",
            ["-"] = { "actions.parent", mode = "n" },
            ["_"] = { "actions.open_cwd", mode = "n" },
            ["`"] = { "actions.cd", mode = "n" },
            ["g`"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
            ["g~"] = { "actions.cd", opts = { scope = "win" }, mode = "n" },
            ["gs"] = { "actions.change_sort", mode = "n" },
            ["gx"] = "actions.open_external",
            ["g."] = { "actions.toggle_hidden", mode = "n" },
            ["g\\"] = { "actions.toggle_trash", mode = "n" },
            ["<C-j>"] = "actions.preview_scroll_down",
            ["<C-k>"] = "actions.preview_scroll_up",
            ["<C-h>"] = "actions.preview_scroll_left",
            ["<C-l>"] = "actions.preview_scroll_right",
            ["gd"] = {
                desc = "Toggle file detail view",
                callback = function()
                    detail = not detail
                    if detail then
                        require("oil").set_columns({
                            "icon",
                            {
                                "type",
                                highlight = function(v)
                                    if v == "d" then return "OilTypeDir" end
                                    if v == "l" then return "OilTypeLink" end
                                    if v == "p" then return "OilTypeFifo" end
                                    if v == "s" then return "OilTypeSocket" end
                                    return "OilTypeFile"
                                end,
                            },
                            {
                                "permissions",
                                highlight = function(value)
                                    local map = {
                                        r = "OilPermissionRead",
                                        w = "OilPermissionWrite",
                                        x = "OilPermissionExecute",
                                    }
                                    local hls = {}
                                    for i = 1, #value do
                                        local ch = value:sub(i, i)
                                        table.insert(hls, { map[ch] or "OilPermissionNone", i - 1, i })
                                    end
                                    return hls
                                end,
                            },
                            {
                                "size",
                                highlight = function(v)
                                    if v:match("[GT]$") then return "OilPermissionWrite" end
                                    if v:match("M$") then return "OilPermissionRead" end
                                    return "OilSize"
                                end,
                            },
                            { "mtime", highlight = "OilMtime" },
                            { "atime", highlight = "OilAtime" },
                            { "birthtime", highlight = "OilBirthtime" },
                        })
                    else
                        require("oil").set_columns({ "icon" })
                    end
                end,
            },
        },
        use_default_keymaps = false,
        win_options = {
            winbar = "%!v:lua.get_oil_winbar()",
        },
    })

    vim.keymap.set("n", "<leader>e", "<CMD>Oil<CR>", { desc = "Open Oil file manager" })

    -- this function is for the winbar to see the current path
    function _G.get_oil_winbar()
        local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
        local dir = require("oil").get_current_dir(bufnr)

        local path
        if dir then
            path = vim.fn.fnamemodify(dir, ":~")
        else
            -- ssh etc: strip the oil:// prefix from the buffer name
            path = vim.api.nvim_buf_get_name(bufnr):gsub("^oil[%w%-]*://", "")
        end
        path = path:gsub("/$", ""):gsub("%%", "%%%%") -- escape % for the statusline

        local parts = vim.split(path, "/", { plain = true })
        local out = { "%=", "%#OilWinbarIcon# " }
        for i, part in ipairs(parts) do
            if part ~= "" then
                local last = i == #parts
                table.insert(out, (last and "%#OilWinbarCurrent#" or "%#OilWinbarDim#") .. part)
                if not last then
                    table.insert(out, "%#OilWinbarSep#/")
                end
            elseif i == 1 then
                table.insert(out, "%#OilWinbarDim#/") -- absolute path root
            end
        end
        return table.concat(out) .. "%="
    end
end

-- SSH
-- nvim oil-ssh://[username@]hostname[:port]/[path]
-- 1. note that at the moment the ssh adapter does not support Windows machines,
-- 2. and it requires the server to have a /bin/sh binary as well as standard unix commands like:
--    (ls, rm, mv, mkdir, chmod, cp, touch, ln, echo).

-- S3
-- nvim oil-s3://[bucket]/[path]
