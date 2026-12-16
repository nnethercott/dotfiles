-- Bindings
-- Toggle between the last two sessions: step back through the focus history
-- to the most recent block in a different session, then show it.
rex.action{
	name = "toggle_last_session",
	title = "Toggle Last Session",
	description = "Switch to the last session you focused before this one.",
	keywords = "previous back jump swap alternate",
	category = "Sessions",
	run = function(ctx)
		local r, err = rex.call("focus_history.reverse", {
			not_session_id = ctx.session_id,
		})
		if r == nil then error(err, 0) end
		if not r.reversed then return end
		rex.client.queue("session.select", {
			session_id = r.session_id,
			window_id = r.window_id,
		})
		return { session_id = r.session_id, window_id = r.window_id }
	end,
}
rex.bind("alt+s", "toggle_last_session")
rex.bind("alt+r", "session.rename")
rex.bind("ctrl+t", "client.tab.new")
rex.bind("alt+enter", "pane.split.right")
rex.bind("alt+=", "pane.split.down")
rex.bind("alt+w", "pane.zoom")
rex.bind("alt+]", "client.tab.next")
rex.bind("alt+[", "client.tab.previous")
rex.bind("ctrl+w", "client.close")
rex.bind("alt+h", "pane.float")
rex.bind("alt+shift+f", "session.switch")

-- https://github.com/baggiponte/rex-navigator.nvim
local data = os.getenv("XDG_DATA_HOME") or (os.getenv("HOME") .. "/.local/share")
local plugin = data .. "/nvim/site/pack/core/opt/rex-navigator.nvim"
local ok, err = pcall(function()
	dofile(plugin .. "/rex/navigator.lua").setup()
end)
if not ok then
	rex.log("warn", "rex-navigator not loaded: " .. tostring(err))
end

-- https://github.com/CruelAddict/resh
  -- >>> resh >>>
  do
    local result = rex.exec({ "/opt/homebrew/bin/resh", "print-rex-startup-lua" }, { timeout = 5 })
    if result and result.ok then
      local startup, err = loadstring(result.stdout, "@resh startup")
      if startup then startup() else rex.log("warn", err) end
    end
  end
  -- <<< resh <<<
rex.bind("alt+[KeyF]", "resh")
rex.bind("resh/alt+[KeyF]", "resh_source", { name = "Find" })
rex.bind("resh/ctrl+[KeyC]", "resh_dismiss")
