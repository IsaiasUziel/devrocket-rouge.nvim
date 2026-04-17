-- devrocket-rouge: Main colorscheme loader
-- Inspired by rouge-theme for VSCode by josefaidt
-- https://github.com/josefaidt/rouge-theme

local M = {}

M.name = "devrocket-rouge"

---@class DevrocketRougeConfig
---@field transparent_background? boolean Enable transparent background
---@field italic_comments? boolean Use italic style for comments
---@field italic_keywords? boolean Use italic style for keywords
---@field underline_links? boolean Underline links in markdown
---@field bold_functions? boolean Use bold style for functions
---@field dim_inactive? boolean Dim inactive windows

---@type DevrocketRougeConfig
M.config = {
  transparent_background = false,
  italic_comments = true,
  italic_keywords = true,
  underline_links = false,
  bold_functions = false,
  dim_inactive = false,
}

---@param config? DevrocketRougeConfig
function M.setup(config)
  M.config = vim.tbl_deep_extend("force", M.config, config or {})
end

---@param config? DevrocketRougeConfig
function M.load(config)
  if config then
    M.setup(config)
  end

  -- Reset highlights
  if vim.g.colors_name then
    vim.cmd.highlight("clear")
  end

  vim.g.colors_name = M.name
  vim.o.termguicolors = true

  -- Load highlights
  local highlights = require("devrocket-rouge.highlights")
  highlights.set(M.config)

  -- Load Treesitter highlights
  local treesitter = require("devrocket-rouge.treesitter")
  treesitter.set(M.config)

  -- Load LSP highlights
  local lsp = require("devrocket-rouge.lsp")
  lsp.set(M.config)

  -- Load plugin highlights
  local plugins = require("devrocket-rouge.plugins")
  plugins.set(M.config)

  -- Set terminal colors
  M.set_terminal_colors()
end

function M.set_terminal_colors()
  local palette = require("devrocket-rouge.palette")

  vim.g.terminal_color_0 = palette.terminal.ansi.black
  vim.g.terminal_color_1 = palette.terminal.ansi.red
  vim.g.terminal_color_2 = palette.terminal.ansi.green
  vim.g.terminal_color_3 = palette.terminal.ansi.yellow
  vim.g.terminal_color_4 = palette.terminal.ansi.blue
  vim.g.terminal_color_5 = palette.terminal.ansi.magenta
  vim.g.terminal_color_6 = palette.terminal.ansi.cyan
  vim.g.terminal_color_7 = palette.terminal.ansi.white

  vim.g.terminal_color_8 = palette.terminal.bright.black
  vim.g.terminal_color_9 = palette.terminal.bright.red
  vim.g.terminal_color_10 = palette.terminal.bright.green
  vim.g.terminal_color_11 = palette.terminal.bright.yellow
  vim.g.terminal_color_12 = palette.terminal.bright.blue
  vim.g.terminal_color_13 = palette.terminal.bright.magenta
  vim.g.terminal_color_14 = palette.terminal.bright.cyan
  vim.g.terminal_color_15 = palette.terminal.bright.white
end

-- Create highlight command
function M.highlight(group, color)
  local hl = {}

  -- Foreground and background
  hl.fg = color.fg or "NONE"
  hl.bg = color.bg or "NONE"
  hl.sp = color.sp or "NONE"

  -- Styles (passed directly as booleans)
  if color.bold then
    hl.bold = true
  end
  if color.italic then
    hl.italic = true
  end
  if color.underline then
    hl.underline = true
  end
  if color.undercurl then
    hl.undercurl = true
  end
  if color.underdouble then
    hl.underdouble = true
  end
  if color.underdotted then
    hl.underdotted = true
  end
  if color.underdashed then
    hl.underdashed = true
  end
  if color.strikethrough then
    hl.strikethrough = true
  end
  if color.reverse then
    hl.reverse = true
  end
  if color.nocombine then
    hl.nocombine = true
  end

  vim.api.nvim_set_hl(0, group, hl)
end

-- Create user command for easy configuration
vim.api.nvim_create_user_command("DevrocketRouge", function(opts)
  local args = {}
  for _, arg in ipairs(opts.fargs) do
    local key, value = arg:match("(%w+)=(.+)")
    if key and value then
      -- Parse boolean values
      if value == "true" then
        args[key] = true
      elseif value == "false" then
        args[key] = false
      else
        args[key] = value
      end
    end
  end
  M.load(args)
end, {
  nargs = "*",
  desc = "Load devrocket-rouge color scheme with optional settings",
  complete = function(_, _)
    return {
      "transparent_background=true",
      "transparent_background=false",
      "italic_comments=true",
      "italic_comments=false",
      "italic_keywords=true",
      "italic_keywords=false",
      "underline_links=true",
      "underline_links=false",
      "bold_functions=true",
      "bold_functions=false",
      "dim_inactive=true",
      "dim_inactive=false",
    }
  end,
})

return M
