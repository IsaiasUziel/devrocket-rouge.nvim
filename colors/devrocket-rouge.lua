-- devrocket-rouge: Color scheme for Neovim
-- Inspired by rouge-theme for VSCode by josefaidt
-- https://github.com/josefaidt/rouge-theme
--
-- Load with: vim.cmd.colorscheme("devrocket-rouge")
-- Or add to LazyVim config:
--   vim.o.colorscheme = "devrocket-rouge"

-- Load the colorscheme module
local ok, colorscheme = pcall(require, "devrocket-rouge")
if ok then
  colorscheme.load()
else
  vim.notify("Failed to load devrocket-rouge colorscheme: " .. tostring(colorscheme), vim.log.levels.ERROR)
end