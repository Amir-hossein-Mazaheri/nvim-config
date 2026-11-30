local orig_notify = vim.notify

vim.notify = function(msg, level, opts)
    if type(msg) == "string" and (msg:find("copilot") or msg:find("trade_restricted") or msg:find("Copilot Unavailable")) then
        return
    end
    orig_notify(msg, level, opts)
end
