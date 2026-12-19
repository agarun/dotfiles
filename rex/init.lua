local ok, workspaces = pcall(require, "rex-workspaces")
if ok then workspaces.setup{} end

local is_windows = package.config:sub(1, 1) == "\\"
local mod = is_windows and "ctrl" or "super"

rex.bind("ctrl+t", "client.tab.new")
if is_windows then
  rex.bind("ctrl+shift+t", "session.new")
  rex.bind("ctrl+v", "pane.paste")
end

rex.bind(mod .. "+g", "pane.split.right")
rex.bind(mod .. "+shift+g", "pane.split.down")
rex.bind("alt+shift+-", "pane.split.right")
rex.bind("alt+shift+=", "pane.split.down")

rex.bind(mod .. "+shift+m", "pane.minimize_all_floating")
rex.bind(mod .. "+alt+m", "pane.minimize_floating")

for _, dir in ipairs { "left", "right", "up", "down" } do
  rex.bind((is_windows and "alt+" or "super+") .. dir, "pane.focus", { direction = dir })
  rex.bind("alt+shift+" .. dir, "pane.resize", { direction = dir, amount = 3 })
end
