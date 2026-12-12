vim.api.nvim_create_autocmd("TermOpen", {
    pattern = "term://*",
    callback = function()
        vim.wo.number = false
        vim.wo.relativenumber = false
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        vim.opt_local.formatoptions:remove({ "r", "o" })
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = {
        "markdown",
        "help",
        "qf",
        "vim",
        "http",
        "bufferlist",
        "netrw",
        "notify",
        "fugitiveblame",
        "git",
    },
    callback = function(event)
        vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
    end
})

-- its a hack for yazi file manager since it just doesnt want to copy anything apparently
-- TODO: remove this if you stop using yazi
vim.api.nvim_create_autocmd("FileType", {
    pattern = "yazi",

    callback = function(ev)
        local last
        local timer = vim.uv.new_timer()
        timer:start(0, 300, vim.schedule_wrap(function()
            local v = vim.fn.getreg("+")
            if v ~= "" then last = v end
        end))

        vim.api.nvim_create_autocmd({ "TermClose", "BufWipeout" }, {
            buffer = ev.buf,
            once = true,

            callback = function()
                if not timer:is_closing() then timer:stop(); timer:close() end

                vim.schedule(function()
                    if last and vim.fn.getreg("+") == "" then
                        vim.fn.setreg("+", last)
                    end
                end)

            end,
        })
    end,
})
