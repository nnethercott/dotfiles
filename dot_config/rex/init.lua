-- Bindings
rex.bind("alt+s", "session.previous")
rex.bind("alt+n", "session.new")
rex.bind("alt+r", "session.rename")
rex.bind("ctrl+t", "client.tab.new")
rex.bind("alt+enter", "pane.split.right")
rex.bind("alt+=", "pane.split.down")
rex.bind("ctrl+h", "pane.focus.left")
rex.bind("ctrl+l", "pane.focus.right")
rex.bind("ctrl+k", "pane.focus.up")
rex.bind("ctrl+j", "pane.focus.down")
rex.bind("alt+w", "pane.zoom")
rex.bind("alt+]", "client.tab.next")
rex.bind("alt+[", "client.tab.previous")
rex.bind("ctrl+w", "client.close")
rex.bind("alt+h", "pane.float")
-- rex.bind("alt+f", "session.switch")


-- https://github.com/baggiponte/rex-navigator.nvim
local data = os.getenv('XDG_DATA_HOME') or (os.getenv('HOME') .. '/.local/share')
local plugin = data .. '/nvim/site/pack/core/opt/rex-navigator.nvim'
local ok, err = pcall(function()
  dofile(plugin .. '/rex/navigator.lua').setup()
end)
if not ok then
  rex.log('warn', 'rex-navigator not loaded: ' .. tostring(err))
end

-- https://github.com/CruelAddict/resh
-- >>> resh >>>
do
  local result = rex.exec({ "/opt/homebrew/opt/resh/libexec/resh", "print-rex-startup-lua" }, { timeout = 5 })
  if result and result.ok then
    local startup, err = loadstring(result.stdout, "@resh startup")
    if startup then startup() else rex.log("warn", err) end
  end
end
-- <<< resh <<<
rex.bind("alt+[KeyF]", "resh")
rex.bind("resh/alt+[KeyF]", "resh_source", { name = "Find" })
rex.bind("resh/ctrl+[KeyC]", "resh_dismiss")
