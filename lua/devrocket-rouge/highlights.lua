-- devrocket-rouge: Base Highlight Groups
-- Maps editor UI elements to colors
-- Customized with user preferences

local M = {}

local palette = require("devrocket-rouge.palette")
local blend = palette.blend

function M.set(config)
  local bg = config.transparent_background and "NONE" or palette.custom.bg_main
  local bg_dark = config.transparent_background and "NONE" or palette.bg.dark
  local bg_darker = config.transparent_background and "NONE" or palette.bg.darker
  local bg_darkest = config.transparent_background and "NONE" or palette.bg.darkest
  local bg_bright = config.transparent_background and "NONE" or palette.bg_bright.base

  -- Editor
  M.highlight("Normal", { fg = palette.bg["100"], bg = bg })
  M.highlight("NormalNC", { fg = palette.bg.lighter, bg = config.dim_inactive and bg_dark or bg })
  M.highlight("NormalFloat", { fg = palette.bg["100"], bg = bg_bright or bg })
  M.highlight("FloatBorder", { fg = palette.purple.dark, bg = "NONE" })
  M.highlight("FloatTitle", { fg = palette.rouge.lighter, bg = "NONE", bold = true })

  -- Cursor
  M.highlight("Cursor", { fg = palette.green.base, bg = palette.green.base })
  M.highlight("CursorIM", { fg = palette.green.base, bg = palette.green.base })
  M.highlight("CursorLine", { bg = blend(palette.accent.base, 10) })
  M.highlight("CursorColumn", { bg = blend(palette.accent.base, 7) })
  -- Active line number (user's preferred golden color)
  M.highlight("CursorLineNr", { fg = palette.custom.line_number_active, bg = "NONE", bold = true })

  -- Line Numbers (user's preferred color)
  M.highlight("LineNr", { fg = palette.custom.line_number, bg = bg })

  -- Editor Gutter (using main background)
  M.highlight("SignColumn", { fg = palette.muted.gutter, bg = bg })
  M.highlight("FoldColumn", { fg = palette.muted.gutter, bg = bg })
  M.highlight("Folded", { fg = palette.bg.lighter, bg = blend(palette.purple.dark, 22) })

  -- Selection
  M.highlight("Visual", { fg = "NONE", bg = blend(palette.accent.base, 48) })
  M.highlight("VisualNOS", { fg = "NONE", bg = blend(palette.accent.base, 32) })

  -- Search
  M.highlight("Search", { fg = palette.accent.lightest, bg = blend(palette.accent.base, 56), bold = true })
  M.highlight("IncSearch", { fg = palette.bg.dark, bg = palette.rouge.base, bold = true })
  M.highlight("CurSearch", { fg = palette.bg.darkest, bg = palette.grapple.base, bold = true })
  M.highlight("Substitute", { fg = palette.bg.dark, bg = palette.rouge.light })

  -- Matching brackets
  M.highlight("MatchParen", { fg = palette.bg.lightest, bg = blend(palette.accent.base, 18), bold = true })
  M.highlight("MatchWord", { fg = "NONE", bg = blend(palette.green.darker, 50), undercurl = true })

  -- Popup menu
  M.highlight("Pmenu", { fg = palette.bg["100"], bg = bg_bright or bg })
  M.highlight("PmenuSel", { fg = palette.bg.lightest, bg = blend(palette.bg.light, 30) })
  M.highlight("PmenuSbar", { bg = palette.bg.base })
  M.highlight("PmenuThumb", { bg = palette.purple.dark })

  -- Statusline (user prefers dark background for status line)
  M.highlight("StatusLine", { fg = palette.bg["100"], bg = palette.custom.bg_main })
  M.highlight("StatusLineNC", { fg = palette.bg.light, bg = palette.bg.darker })
  M.highlight("StatusLineSeparator", { fg = palette.bg.light, bg = "NONE" })

  -- Tabline (user's active tab background)
  M.highlight("TabLine", { fg = palette.bg.lighter, bg = palette.custom.tab_active })
  M.highlight("TabLineFill", { fg = "NONE", bg = palette.custom.bg_main })
  M.highlight("TabLineSel", { fg = palette.bg.lightest, bg = palette.custom.tab_active })

  -- Winbar (Neovim 0.8+)
  M.highlight("WinBar", { fg = palette.bg.lighter, bg = palette.custom.bg_main })
  M.highlight("WinBarNC", { fg = palette.bg.light, bg = palette.custom.bg_main })

  -- Window separator (user's darker theme)
  M.highlight("WinSeparator", { fg = palette.bg.darker, bg = "NONE" })
  M.highlight("VertSplit", { fg = palette.bg.darker, bg = "NONE" })

  -- Messages
  M.highlight("MsgArea", { fg = palette.bg.lighter, bg = palette.custom.bg_main })
  M.highlight("MsgSeparator", { fg = palette.bg.lighter, bg = palette.bg.darker })
  M.highlight("ModeMsg", { fg = palette.accent.light, bg = "NONE" })
  M.highlight("MoreMsg", { fg = palette.accent.light, bg = "NONE" })
  M.highlight("WarningMsg", { fg = palette.peach.light, bg = "NONE" })
  M.highlight("ErrorMsg", { fg = palette.berry.light, bg = "NONE" })

  -- Spell
  M.highlight("SpellBad", { sp = palette.berry.base, undercurl = true })
  M.highlight("SpellCap", { sp = palette.rouge.base, undercurl = true })
  M.highlight("SpellLocal", { sp = palette.green.base, undercurl = true })
  M.highlight("SpellRare", { sp = palette.purple.base, undercurl = true })

  -- Diff
  M.highlight("DiffAdd", { fg = "NONE", bg = blend(palette.green.dark, 30) })
  M.highlight("DiffChange", { fg = "NONE", bg = blend(palette.grapple.dark, 30) })
  M.highlight("DiffDelete", { fg = "NONE", bg = blend(palette.berry.dark, 30) })
  M.highlight("DiffText", { fg = "NONE", bg = blend(palette.accent.base, 40) })

  -- Text
  M.highlight("Whitespace", { fg = blend(palette.bg.light, 55), bg = "NONE" })
  M.highlight("NonText", { fg = blend(palette.bg.light, 55), bg = "NONE" })
  M.highlight("EndOfBuffer", { fg = blend(palette.bg.light, 40), bg = "NONE" })
  M.highlight("SpecialKey", { fg = palette.bg.light, bg = "NONE" })

  -- SearchHighlights
  M.highlight("QuickFixLine", { fg = "NONE", bg = blend(palette.accent.base, 50) })
  M.highlight("SearchMatch", { fg = "NONE", bg = blend(palette.accent.base, 60) })

  -- Sidebar (user prefers darker sidebar)
  M.highlight("SidebarNoshownormal", { fg = palette.bg.lighter, bg = palette.custom.bg_main })
  M.highlight("SidebarNormalNC", { fg = palette.bg.light, bg = palette.custom.bg_main })

  -- Title
  M.highlight("Title", { fg = palette.rouge.lighter, bg = "NONE", bold = true })

  -- Wildmenu
  M.highlight("WildMenu", { fg = palette.bg.lightest, bg = blend(palette.rouge.base, 75) })

  -- Directory (subtle, not screaming red like VSCode Rouge)
  M.highlight("Directory", { fg = palette.custom.sidebar_header_fg, bg = "NONE" })

  -- Question
  M.highlight("Question", { fg = palette.green.base, bg = "NONE" })

  -- CursorWord (if supported)
  M.highlight("CursorWord", { bg = blend(palette.accent.base, 40) })
  M.highlight("CursorWord0", { bg = blend(palette.accent.base, 40) })
  M.highlight("CursorWord1", { bg = blend(palette.accent.base, 60) })
  
  -- User's VSCode preferences
  -- Widget shadow (user's preferred darker shadow)
  M.highlight("WidgetShadow", { bg = palette.custom.bg_main })
  
  -- Text code block background
  M.highlight("TextCodeBlock", { bg = palette.custom.bg_main })
  
  -- Editor gutter background (same as main background)
  M.highlight("EditorGutter", { bg = palette.custom.bg_main })
  
  -- Panel background
  M.highlight("Panel", { bg = palette.custom.bg_main })
  
  -- Terminal background
  M.highlight("Terminal", { bg = palette.custom.bg_main })
end

function M.highlight(group, color)
  require("devrocket-rouge").highlight(group, color)
end

return M
