local new_set = MiniTest.new_set
local eq = MiniTest.expect.equality

local T = new_set({ hooks = {
  pre_case = reset_plugin_state,
} })

T["public API requires setup"] = function()
  local auto_save = require("auto-save")
  local setup_error = "setup%(%) first"

  MiniTest.expect.error(function()
    vim.cmd("ASToggle")
  end, setup_error)

  MiniTest.expect.error(auto_save.on, setup_error)
  MiniTest.expect.error(auto_save.off, setup_error)
  MiniTest.expect.error(auto_save.toggle, setup_error)
  MiniTest.expect.error(auto_save.enabled, setup_error)
  eq(#vim.api.nvim_get_autocmds({ group = "AutoSave" }), 0)
end

return T
