local command = vim.api.nvim_create_user_command

command("ASToggle", function()
  local auto_save = require("auto-save")
  auto_save.toggle()
  vim.notify("AutoSave " .. (auto_save.enabled() and "enabled" or "disabled"), vim.log.levels.INFO, { title = "auto-save" })
end, {})
