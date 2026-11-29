-- Report the current session to Rex (Program Resume Protocol, OSC 7577) so a Rex server restart reopens it.
-- Rex trusts only sessions under mini.sessions' directory, see resume.trust.nvim in ~/.config/rex/init.lua.
local token = vim.env.OSC7577_TOKEN
vim.env.OSC7577_TOKEN = nil
if not token then return end

local report_session = function()
  local argv = { "nvim", "-S", vim.v.this_session }
  for i, arg in ipairs(argv) do
    argv[i] = vim.base64.encode(arg)
  end
  -- This process is Neovim's server. The terminal runs its parent, the TUI.
  local body = ("pid=%d:time=%d:argv=%s"):format(vim.uv.os_getppid(), os.time(), table.concat(argv, ","))
  local mac = vim.fn.sha256(body .. ":" .. token)
  io.stderr:write("\27]7577;", body, ":mac=", mac, "\27\\")
end

Config.new_autocmd("SessionWritePost", nil, report_session, "Report session to Rex for resume")
