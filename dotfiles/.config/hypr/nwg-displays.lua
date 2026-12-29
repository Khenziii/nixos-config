-- Most of external programs are configured in the `external` module,
-- however `nwg-displays` is an exception as it's configuration files
-- need to be loaded before `monitor.lua` in `core`.

require("monitors")
require("workspaces")
