--  Load base editor config to initalize our environment.
--  (NOTE: Must be loaded first to set leader).
require("config.base")

-- Load editor plugins.
-- NOTE: Plugins must be lazy loaded first, before set their keymaps.
require("config.lazy")
-- Load rest of the editor configs.
-- require("config.command")
require("config.keymap")
require("config.theme")

-- Start plugins
require("lualine").setup()
