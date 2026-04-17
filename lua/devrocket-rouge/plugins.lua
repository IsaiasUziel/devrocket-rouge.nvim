-- devrocket-rouge: Plugin Highlight Groups
-- Support for various Neovim plugins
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

  -- ========================================
  -- Telescope / fzf-lua / Snacks Picker
  -- ========================================
  M.highlight("TelescopeNormal", { fg = palette.bg["100"], bg = "NONE" })
  M.highlight("TelescopeBorder", { fg = palette.purple.dark, bg = "NONE" })
  M.highlight("TelescopeTitle", { fg = palette.rouge.lighter, bg = "NONE", bold = true })
  M.highlight("TelescopePrompt", { fg = palette.bg.lighter, bg = palette.custom.bg_main })
  M.highlight("TelescopePromptBorder", { fg = palette.purple.dark, bg = "NONE" })
  M.highlight("TelescopePromptCounter", { fg = palette.bg.lighter, bg = "NONE" })
  M.highlight("TelescopePromptPrefix", { fg = palette.rouge.base, bg = "NONE" })
  M.highlight("TelescopePromptTitle", { fg = palette.bg.lightest, bg = palette.rouge.base, bold = true })
  M.highlight("TelescopeResultsTitle", { fg = palette.bg.lightest, bg = palette.purple.dark, bold = true })
  M.highlight("TelescopePreviewTitle", { fg = palette.bg.lightest, bg = palette.accent.base, bold = true })
  M.highlight("TelescopeMatching", { fg = palette.rouge.light, bg = "NONE", bold = true })
  M.highlight("TelescopeSelection", { fg = palette.bg.lightest, bg = blend(palette.bg.light, 30) })
  M.highlight("TelescopeSelectionCaret", { fg = palette.rouge.base, bg = blend(palette.bg.light, 30) })

  -- fzf-lua specific
  M.highlight("FzfLuaNormal", { fg = palette.bg.lighter, bg = "NONE" })
  M.highlight("FzfLuaBorder", { fg = palette.purple.dark, bg = "NONE" })
  M.highlight("FzfLuaTitle", { fg = palette.rouge.lighter, bg = "NONE", bold = true })
  M.highlight("FzfLuaFzfMatchNear", { fg = palette.rouge.light, bg = "NONE", bold = true })
  M.highlight("FzfLuaFzfMatchExact", { fg = palette.rouge.base, bg = "NONE", bold = true })
  M.highlight("FzfLuaFzfMatchFuzzy", { fg = palette.peach.light, bg = "NONE" })
  M.highlight("FzfLuaFzfCursorLine", { fg = palette.bg.lightest, bg = blend(palette.bg.light, 30) })
  M.highlight("FzfLuaPreview", { fg = palette.bg.lighter, bg = "NONE" })

  -- Snacks Picker - subtle like VSCode Rouge
  M.highlight("SnacksPickerNormal", { link = "Normal" })
  M.highlight("SnacksPickerBorder", { link = "FloatBorder" })
  M.highlight("SnacksPickerTitle", { link = "FloatTitle" })
  M.highlight("SnacksPickerInput", { fg = palette.bg["100"], bg = palette.custom.bg_main })
  M.highlight("SnacksPickerSelected", { fg = palette.bg.lightest, bg = palette.custom.tab_active })
  -- Snacks Picker list items
  M.highlight("SnacksPickerRow", { fg = palette.bg["100"] })
  M.highlight("SnacksPickerMatch", { fg = palette.rouge.light, bold = true })
  M.highlight("SnacksPickerFile", { fg = palette.bg.lightest, bold = true })
  M.highlight("SnacksPickerDir", { fg = palette.grapple.dark })
  M.highlight("SnacksPickerLabel", { fg = palette.bg.light })
  M.highlight("SnacksPickerIdx", { fg = palette.muted.gutter })
  M.highlight("SnacksPickerBufFlags", { fg = palette.green.dark })
  M.highlight("SnacksPickerSpecial", { fg = palette.purple.light })

  -- ========================================
  -- Lualine
  -- ========================================
  M.highlight("StatusLine", { fg = palette.bg["100"], bg = palette.custom.bg_main })
  M.highlight("StatusLineNC", { fg = palette.bg.light, bg = palette.bg.darker })
  M.highlight("LualinePluginName", { fg = palette.rouge.base, bg = palette.custom.bg_main })

  -- ========================================
  -- Bufferline / MiniFiles / Oil
  -- ========================================
  M.highlight("BufferLineFill", { fg = "NONE", bg = palette.custom.bg_main })
  M.highlight("BufferLineBackground", { fg = palette.bg.lighter, bg = palette.custom.tab_active })
  M.highlight("BufferLineBufferVisible", { fg = palette.bg["100"], bg = palette.custom.bg_main })
  M.highlight("BufferLineBufferSelected", { fg = palette.bg.lightest, bg = palette.custom.tab_active, bold = true })
  M.highlight("BufferLineSeparator", { fg = palette.purple.dark, bg = "NONE" })
  M.highlight("BufferLineSeparatorVisible", { fg = palette.purple.dark, bg = "NONE" })
  M.highlight("BufferLineSeparatorSelected", { fg = palette.purple.dark, bg = "NONE" })
  M.highlight("BufferLineModified", { fg = palette.grapple.base, bg = palette.custom.tab_active })
  M.highlight("BufferLineModifiedVisible", { fg = palette.grapple.base, bg = palette.custom.bg_main })
  M.highlight("BufferLineModifiedSelected", { fg = palette.green.base, bg = palette.custom.tab_active })
  M.highlight("BufferLineError", { fg = palette.berry.base, bg = palette.custom.tab_active })
  M.highlight("BufferLineErrorVisible", { fg = palette.berry.base, bg = palette.custom.bg_main })
  M.highlight("BufferLineErrorSelected", { fg = palette.berry.light, bg = palette.custom.tab_active })
  M.highlight("BufferLineWarning", { fg = palette.peach.base, bg = palette.custom.tab_active })
  M.highlight("BufferLineWarningVisible", { fg = palette.peach.base, bg = palette.custom.bg_main })
  M.highlight("BufferLineWarningSelected", { fg = palette.peach.light, bg = palette.custom.tab_active })

  -- Mini Files
  M.highlight("MiniFilesNormal", { fg = palette.bg["100"], bg = "NONE" })
  M.highlight("MiniFilesBorder", { fg = blend(palette.purple.dark, 45), bg = "NONE" })
  M.highlight("MiniFilesTitle", { fg = palette.custom.sidebar_header_fg, bg = "NONE" })
  M.highlight("MiniFilesTitleFocused", { fg = palette.bg.lightest, bg = "NONE", bold = true })

  -- Oil (file explorer) - subtle like VSCode Rouge sidebar
  M.highlight("OilDir", { fg = palette.custom.sidebar_header_fg, bold = true })
  M.highlight("OilDirIcon", { fg = palette.rouge.dark })
  M.highlight("OilFile", { fg = palette.bg["100"] })
  M.highlight("OilLinkTarget", { fg = palette.accent.light })
  M.highlight("OilSocket", { fg = palette.peach.base })
  M.highlight("OilLink", { fg = palette.purple.light, italic = false })
  M.highlight("OilPathSep", { fg = palette.bg.light })

  -- Neo-tree / generic explorer - subtle like VSCode Rouge sidebar
  M.highlight("NeoTreeNormal", { fg = palette.bg["100"], bg = palette.custom.bg_main })
  M.highlight("NeoTreeNormalNC", { fg = palette.bg["100"], bg = palette.custom.bg_main })
  M.highlight("NeoTreeDirectoryName", { fg = palette.custom.sidebar_header_fg })
  M.highlight("NeoTreeDirectoryIcon", { fg = palette.rouge.dark })
  M.highlight("NeoTreeFileName", { fg = palette.bg["100"] })
  M.highlight("NeoTreeIndentMarker", { fg = blend(palette.purple.dark, 40) })
  M.highlight("NeoTreeRootName", { fg = palette.bg.lightest, bold = true })
  M.highlight("NeoTreeGitModified", { fg = palette.grapple.darker })
  M.highlight("NeoTreeGitAdded", { fg = palette.green.dark })
  M.highlight("NeoTreeGitDeleted", { fg = palette.rouge.darker })
  M.highlight("NeoTreeGitUntracked", { fg = palette.green.darker })
  M.highlight("NeoTreeFileNameOpened", { fg = palette.bg.lightest })
  M.highlight("NeoTreeTabInactive", { fg = palette.bg.lighter, bg = palette.custom.bg_main })
  M.highlight("NeoTreeTabActive", { fg = palette.bg.lightest, bg = palette.custom.tab_active })
  M.highlight("NeoTreeTabSeparatorInactive", { fg = palette.bg.darker, bg = palette.custom.bg_main })
  M.highlight("NeoTreeTabSeparatorActive", { fg = palette.bg.darker, bg = palette.custom.tab_active })

  -- ========================================
  -- Git / Gitsigns (muted like VSCode Rouge)
  -- ========================================
  M.highlight("GitSignsAdd", { fg = palette.green.base })
  M.highlight("GitSignsAddLn", { fg = "NONE", bg = blend(palette.green.base, 20) })
  M.highlight("GitSignsChange", { fg = palette.grapple.base })
  M.highlight("GitSignsChangeLn", { fg = "NONE", bg = blend(palette.grapple.base, 20) })
  M.highlight("GitSignsDelete", { fg = palette.berry.dark })
  M.highlight("GitSignsDeleteLn", { fg = "NONE", bg = blend(palette.berry.dark, 20) })
  M.highlight("GitSignsStagedAdd", { fg = palette.green.darker })
  M.highlight("GitSignsStagedChange", { fg = palette.grapple.darker })
  M.highlight("GitSignsStagedDelete", { fg = palette.berry.darker })

  -- Diffview / Mini Diff
  M.highlight("DiffAdd", { fg = "NONE", bg = blend(palette.green.dark, 30) })
  M.highlight("DiffChange", { fg = "NONE", bg = blend(palette.grapple.dark, 30) })
  M.highlight("DiffDelete", { fg = "NONE", bg = blend(palette.berry.dark, 30) })
  M.highlight("DiffText", { fg = "NONE", bg = blend(palette.accent.base, 40) })

  -- ========================================
  -- Noice / Notify
  -- ========================================
  M.highlight("NoiceCmdlinePopup", { fg = palette.bg.lighter, bg = palette.custom.bg_main })
  M.highlight("NoiceCmdlinePopupBorder", { fg = palette.purple.dark, bg = "NONE" })
  M.highlight("NoiceCmdlinePopupTitle", { fg = palette.rouge.lighter, bg = "NONE", bold = true })
  M.highlight("NoiceConfirm", { fg = palette.bg.lighter, bg = palette.bg_bright.base })
  M.highlight("NoiceConfirmBorder", { fg = palette.purple.dark, bg = "NONE" })
  M.highlight("NoiceFormatProgressDone", { fg = palette.bg.lightest, bg = palette.rouge.dark })
  M.highlight("NoiceFormatProgressTodo", { fg = palette.bg.lightest, bg = palette.accent.dark })

  -- Notify
  M.highlight("NotifyERRORBody", { fg = palette.berry.light })
  M.highlight("NotifyERRORBorder", { fg = palette.berry.darker })
  M.highlight("NotifyERRORIcon", { fg = palette.berry.light })
  M.highlight("NotifyERRORTitle", { fg = palette.berry.base })
  M.highlight("NotifyWARNBody", { fg = palette.peach.light })
  M.highlight("NotifyWARNBorder", { fg = palette.purple.dark })
  M.highlight("NotifyWARNIcon", { fg = palette.peach.light })
  M.highlight("NotifyWARNTitle", { fg = palette.peach.base })
  M.highlight("NotifyINFOBody", { fg = palette.bg.lighter })
  M.highlight("NotifyINFOBorder", { fg = palette.purple.dark })
  M.highlight("NotifyINFOIcon", { fg = palette.rouge.base })
  M.highlight("NotifyINFOTitle", { fg = palette.rouge.lighter })
  M.highlight("NotifyDEBUGBody", { fg = palette.bg.light })
  M.highlight("NotifyDEBUGBorder", { fg = palette.bg.darker })
  M.highlight("NotifyDEBUGIcon", { fg = palette.bg.light })
  M.highlight("NotifyDEBUGTitle", { fg = palette.bg.lighter })
  M.highlight("NotifyTRACEBody", { fg = palette.bg.light })
  M.highlight("NotifyTRACEBorder", { fg = palette.bg.darker })
  M.highlight("NotifyTRACEIcon", { fg = palette.bg.light })
  M.highlight("NotifyTRACETitle", { fg = palette.bg.lighter })

  -- ========================================
  -- DAP (Debug Adapter Protocol)
  -- ========================================
  M.highlight("DapBreakpoint", { fg = palette.berry.base })
  M.highlight("DapBreakpointCondition", { fg = palette.peach.base })
  M.highlight("DapBreakpointRejected", { fg = palette.berry.darker })
  M.highlight("DapLogPoint", { fg = palette.green.base })
  M.highlight("DapStopped", { fg = palette.grapple.base })
  M.highlight("DapUIBreakpointsPath", { fg = palette.rouge.lighter })
  M.highlight("DapUIBreakpointsInfo", { fg = palette.bg.lighter })
  M.highlight("DapUIDecoration", { fg = palette.grapple.base })

  -- ========================================
  -- Trouble
  -- ========================================
  M.highlight("TroubleNormal", { fg = palette.bg.lighter, bg = "NONE" })
  M.highlight("TroubleText", { fg = palette.bg.lighter })
  M.highlight("TroubleSource", { fg = palette.peach.light })
  M.highlight("TroubleCode", { fg = palette.bg.lighter })
  M.highlight("TroubleLocation", { fg = palette.rouge.light, italic = true })
  M.highlight("TroubleFile", { fg = palette.rouge.lighter })
  M.highlight("TroubleDirectory", { fg = palette.accent.base, bold = true })
  M.highlight("TroubleCount", { fg = palette.bg.lightest, bg = palette.rouge.base })

  -- ========================================
  -- Which Key
  -- ========================================
  M.highlight("WhichKey", { fg = palette.rouge.base })
  M.highlight("WhichKeyIcon", { fg = palette.peach.light })
  M.highlight("WhichKeyIconAzure", { fg = palette.blue.light })
  M.highlight("WhichKeyIconBlue", { fg = palette.blue.base })
  M.highlight("WhichKeyIconCyan", { fg = palette.accent.lighter })
  M.highlight("WhichKeyIconGreen", { fg = palette.green.base })
  M.highlight("WhichKeyIconGrey", { fg = palette.bg.light })
  M.highlight("WhichKeyIconOrange", { fg = palette.peach.base })
  M.highlight("WhichKeyIconPurple", { fg = palette.purple.base })
  M.highlight("WhichKeyIconRed", { fg = palette.berry.base })
  M.highlight("WhichKeyIconYellow", { fg = palette.grapple.base })
  M.highlight("WhichKeyDesc", { fg = palette.bg.lighter })
  M.highlight("WhichKeySeparator", { fg = palette.bg.light })
  M.highlight("WhichKeyGroup", { fg = palette.purple.lighter })
  M.highlight("WhichKeyName", { fg = palette.purple.lighter })
  M.highlight("WhichKeyNormal", { fg = palette.bg.lighter, bg = palette.custom.bg_main })
  M.highlight("WhichKeyBorder", { fg = palette.purple.dark })

  -- ========================================
  -- Todo Comments
  -- ========================================
  M.highlight("TodoTagTODO", { fg = palette.bg.lightest, bg = palette.purple.base })
  M.highlight("TodoTagHACK", { fg = palette.bg.lightest, bg = palette.grapple.base })
  M.highlight("TodoTagWARN", { fg = palette.bg.darkest, bg = palette.peach.base })
  M.highlight("TodoTagNOTE", { fg = palette.bg.lightest, bg = palette.accent.dark })
  M.highlight("TodoTagBUG", { fg = palette.bg.lightest, bg = palette.berry.base })
  M.highlight("TodoTagFIX", { fg = palette.bg.lightest, bg = palette.berry.base })
  M.highlight("TodoFgTODO", { fg = palette.purple.lighter })
  M.highlight("TodoFgHACK", { fg = palette.grapple.dark })
  M.highlight("TodoFgWARN", { fg = palette.peach.light })
  M.highlight("TodoFgNOTE", { fg = palette.accent.light })
  M.highlight("TodoFgBUG", { fg = palette.berry.light })
  M.highlight("TodoFgFIX", { fg = palette.berry.light })
  M.highlight("TodoHlTODO", { fg = palette.bg.lightest, bg = palette.purple.base })
  M.highlight("TodoHlHACK", { fg = palette.bg.dark, bg = palette.grapple.base })
  M.highlight("TodoHlWARN", { fg = palette.bg.darkest, bg = palette.peach.base })
  M.highlight("TodoHlNOTE", { fg = palette.bg.lightest, bg = palette.accent.dark })
  M.highlight("TodoHlBUG", { fg = palette.bg.lightest, bg = palette.berry.base })
  M.highlight("TodoHlFIX", { fg = palette.bg.lightest, bg = palette.berry.base })

  -- ========================================
  -- LSP Kind (Icons)
  -- ========================================
  M.highlight("LspKindClass", { fg = palette.rouge.light })
  M.highlight("LspKindColor", { fg = palette.peach.base })
  M.highlight("LspKindConstant", { fg = palette.peach.light })
  M.highlight("LspKindConstructor", { fg = palette.rouge.light })
  M.highlight("LspKindEnum", { fg = palette.rouge.light })
  M.highlight("LspKindEnumMember", { fg = palette.peach.base })
  M.highlight("LspKindEvent", { fg = palette.berry.base })
  M.highlight("LspKindField", { fg = palette.grapple.lighter })
  M.highlight("LspKindFile", { fg = palette.bg.lighter })
  M.highlight("LspKindFolder", { fg = palette.rouge.base })
  M.highlight("LspKindFunction", { fg = palette.rouge.light })
  M.highlight("LspKindInterface", { fg = palette.rouge.light })
  M.highlight("LspKindKey", { fg = palette.grapple.base })
  M.highlight("LspKindKeyword", { fg = palette.purple.light })
  M.highlight("LspKindMethod", { fg = palette.rouge.light })
  M.highlight("LspKindModule", { fg = palette.purple.base })
  M.highlight("LspKindNamespace", { fg = palette.purple.light })
  M.highlight("LspKindNull", { fg = palette.bg.light })
  M.highlight("LspKindNumber", { fg = palette.peach.light })
  M.highlight("LspKindObject", { fg = palette.bg.lighter })
  M.highlight("LspKindOperator", { fg = palette.purple.light })
  M.highlight("LspKindPackage", { fg = palette.purple.base })
  M.highlight("LspKindProperty", { fg = palette.grapple.lighter })
  M.highlight("LspKindReference", { fg = palette.accent.light })
  M.highlight("LspKindSnippet", { fg = palette.green.base })
  M.highlight("LspKindString", { fg = palette.green.base })
  M.highlight("LspKindStruct", { fg = palette.rouge.light })
  M.highlight("LspKindText", { fg = palette.bg.lighter })
  M.highlight("LspKindTypeParameter", { fg = palette.rouge.light })
  M.highlight("LspKindUnit", { fg = palette.peach.base })
  M.highlight("LspKindValue", { fg = palette.peach.light })
  M.highlight("LspKindVariable", { fg = palette.rouge.base })

  -- ========================================
  -- Render Markdown
  -- ========================================
  M.highlight("@markup.heading.1.marker", { fg = palette.rouge.dark })
  M.highlight("@markup.heading.2.marker", { fg = palette.rouge.dark })
  M.highlight("@markup.heading.3.marker", { fg = palette.rouge.base })
  M.highlight("@markup.heading.4.marker", { fg = palette.rouge.base })
  M.highlight("@markup.heading.5.marker", { fg = palette.rouge.light })
  M.highlight("@markup.heading.6.marker", { fg = palette.rouge.light })

  -- ========================================
  -- Mini Icons
  -- ========================================
  M.highlight("MiniIconsAzure", { fg = palette.blue.light })
  M.highlight("MiniIconsBlue", { fg = palette.blue.base })
  M.highlight("MiniIconsCyan", { fg = palette.accent.lighter })
  M.highlight("MiniIconsGreen", { fg = palette.green.base })
  M.highlight("MiniIconsGrey", { fg = palette.bg.light })
  M.highlight("MiniIconsOrange", { fg = palette.peach.base })
  M.highlight("MiniIconsPurple", { fg = palette.purple.base })
  M.highlight("MiniIconsRed", { fg = palette.berry.base })
  M.highlight("MiniIconsYellow", { fg = palette.grapple.base })

  -- ========================================
  -- Mason (LSP Manager)
  -- ========================================
  M.highlight("MasonHeader", { fg = palette.bg.lightest, bg = palette.rouge.base, bold = true })
  M.highlight("MasonHeaderSecondary", { fg = palette.bg.lightest, bg = palette.purple.base, bold = true })
  M.highlight("MasonHighlight", { fg = palette.rouge.light })
  M.highlight("MasonHighlightBlock", { fg = palette.bg.lightest, bg = palette.rouge.base })
  M.highlight("MasonHighlightBlockBold", { fg = palette.bg.lightest, bg = palette.rouge.base, bold = true })
  M.highlight("MasonHighlightSecondary", { fg = palette.purple.lighter })
  M.highlight("MasonHighlightSecondaryBlock", { fg = palette.bg.lightest, bg = palette.purple.base })
  M.highlight("MasonHighlightSecondaryBlockBold", { fg = palette.bg.lightest, bg = palette.purple.base, bold = true })
  M.highlight("MasonLink", { fg = palette.accent.light })
  M.highlight("MasonMuted", { fg = palette.bg.light })
  M.highlight("MasonMutedBlock", { fg = palette.bg.lightest, bg = palette.bg.light })
  M.highlight("MasonMutedBlockBold", { fg = palette.bg.lightest, bg = palette.bg.light, bold = true })

  -- ========================================
  -- Lazy (Plugin Manager)
  -- ========================================
  M.highlight("LazyButton", { fg = palette.bg.lightest, bg = palette.accent.dark })
  M.highlight("LazyButtonActive", { fg = palette.bg.lightest, bg = palette.accent.base, bold = true })
  M.highlight("LazyH1", { fg = palette.bg.lightest, bg = palette.rouge.base, bold = true })
  M.highlight("LazyH2", { fg = palette.rouge.lighter, bg = "NONE", bold = true })
  M.highlight("LazySpecial", { fg = palette.rouge.light })
  M.highlight("LazyProgressDone", { fg = palette.rouge.dark })
  M.highlight("LazyProgressTodo", { fg = palette.accent.dark })
  M.highlight("LazyDir", { fg = palette.rouge.light })
  M.highlight("LazyUrl", { fg = palette.accent.light })
  M.highlight("LazyCommit", { fg = palette.peach.light })
  M.highlight("LazyCommitIssue", { fg = palette.accent.light })
  M.highlight("LazyReason", { fg = palette.green.base })
  M.highlight("LazyReasonRuntime", { link = "LazyReason" })
  M.highlight("LazyReasonPlugin", { link = "LazyReason" })
  M.highlight("LazyReasonCmd", { link = "LazyReason" })
  M.highlight("LazyReasonKeys", { link = "LazyReason" })
  M.highlight("LazyReasonEvent", { link = "LazyReason" })
  M.highlight("LazyReasonFt", { link = "LazyReason" })
  M.highlight("LazyReasonSource", { link = "LazyReason" })
  M.highlight("LazyReasonStart", { link = "LazyReason" })
  M.highlight("LazyReasonRequire", { link = "LazyReason" })

  -- ========================================
  -- Blink Cmp
  -- ========================================
  M.highlight("BlinkCmpDoc", { fg = palette.bg.lighter, bg = palette.custom.bg_main })
  M.highlight("BlinkCmpDocBorder", { fg = palette.purple.dark, bg = "NONE" })
  M.highlight("BlinkCmpDocDetail", { fg = palette.bg.light })
  M.highlight("BlinkCmpGhostText", { fg = palette.bg.light })
  M.highlight("BlinkCmpKind", { fg = palette.grapple.lighter })
  M.highlight("BlinkCmpLabel", { fg = palette.bg.lighter })
  M.highlight("BlinkCmpLabelDescription", { fg = palette.bg.light })
  M.highlight("BlinkCmpLabelMatch", { fg = palette.rouge.light, bold = true })
  M.highlight("BlinkCmpMenu", { fg = palette.bg.lighter, bg = palette.custom.bg_main })
  M.highlight("BlinkCmpMenuBorder", { fg = palette.purple.dark, bg = "NONE" })
  M.highlight("BlinkCmpScrollBarThumb", { fg = "NONE", bg = palette.purple.dark })
  M.highlight("BlinkCmpScrollBarGutter", { fg = "NONE", bg = palette.bg.darker })
  M.highlight("BlinkCmpSignatureHelp", { fg = palette.bg.lighter, bg = palette.custom.bg_main })
  M.highlight("BlinkCmpSignatureHelpBorder", { fg = palette.purple.dark })

-- ========================================
  -- Snacks Explorer (folke/snacks.nvim)
  -- ========================================
  M.highlight("SnacksExplorerNormal", { fg = palette.bg["100"], bg = palette.custom.bg_main })
  M.highlight("SnacksExplorerBorder", { fg = blend(palette.purple.dark, 45), bg = "NONE" })
  M.highlight("SnacksExplorerTitle", { fg = palette.custom.sidebar_header_fg, bg = "NONE" })
  M.highlight("SnacksExplorerDirectory", { fg = palette.custom.sidebar_header_fg, bold = true })
  M.highlight("SnacksExplorerFile", { fg = palette.bg["100"] })
  M.highlight("SnacksExplorerLink", { fg = palette.purple.light })
  M.highlight("SnacksExplorerSep", { fg = palette.bg.light })
  -- Git status indicators (muted, not screaming)
  M.highlight("SnacksExplorerGitStatusAdded", { fg = palette.green.dark })
  M.highlight("SnacksExplorerGitStatusModified", { fg = palette.grapple.base })
  M.highlight("SnacksExplorerGitStatusDeleted", { fg = palette.berry.dark })
  M.highlight("SnacksExplorerGitStatusUntracked", { fg = palette.green.darker })
  M.highlight("SnacksExplorerGitStatusIgnored", { fg = palette.bg.light })
  M.highlight("SnacksExplorerGitStatusConflict", { fg = palette.purple.light })
  M.highlight("SnacksExplorerGitAdded", { fg = palette.green.base })
  M.highlight("SnacksExplorerGitModified", { fg = palette.grapple.base })
  M.highlight("SnacksExplorerGitDeleted", { fg = palette.berry.dark })
  M.highlight("SnacksExplorerGitIgnored", { fg = palette.bg.light })
  M.highlight("SnacksExplorerIconDirectory", { fg = palette.rouge.dark })
  M.highlight("SnacksExplorerIconFile", { fg = palette.bg.light })
  M.highlight("SnacksExplorerCursorLine", { bg = palette.custom.tab_active })
  M.highlight("SnacksExplorerRoot", { fg = palette.bg.lightest, bold = true })

  -- Git decorations (general) - muted like VSCode
  M.highlight("SnacksGitStatusAdded", { fg = palette.green.base })
  M.highlight("SnacksGitStatusModified", { fg = palette.grapple.base })
  M.highlight("SnacksGitStatusDeleted", { fg = palette.berry.dark })
  M.highlight("SnacksGitStatusUntracked", { fg = palette.green.darker })
  M.highlight("SnacksGitStatusIgnored", { fg = palette.bg.light })
  M.highlight("SnacksGitStatusConflict", { fg = palette.purple.light })

  -- ========================================
  -- Nvim Tree (if used) - subtle like VSCode Rouge sidebar
  M.highlight("NvimTreeFolderName", { fg = palette.custom.sidebar_header_fg })
  M.highlight("NvimTreeFolderIcon", { fg = palette.rouge.dark })
  M.highlight("NvimTreeOpenedFolderName", { fg = palette.bg.lightest })
  M.highlight("NvimTreeRootFolder", { fg = palette.bg.lightest, bold = true })
  M.highlight("NvimTreeSpecialFile", { fg = palette.peach.light, underline = true })
  M.highlight("NvimTreeGitDeleted", { fg = palette.berry.base })
  M.highlight("NvimTreeGitDirty", { fg = palette.grapple.dark })
  M.highlight("NvimTreeGitIgnored", { fg = palette.bg.light })
  M.highlight("NvimTreeGitMerge", { fg = palette.purple.light })
  M.highlight("NvimTreeGitNew", { fg = palette.green.base })
  M.highlight("NvimTreeGitRenamed", { fg = palette.rouge.darker })
  M.highlight("NvimTreeGitStaged", { fg = palette.peach.base })
  M.highlight("NvimTreeWindowPicker", { fg = palette.bg.lightest, bg = palette.rouge.base })

  -- ========================================
  -- Incline (statusline plugin)
  -- ========================================
  M.highlight("InclineBufferNormal", { fg = palette.bg.lighter, bg = palette.custom.bg_main })
  M.highlight("InclineBufferNC", { fg = palette.bg.light, bg = palette.bg.darker })
  M.highlight("InclineBufferActive", { fg = palette.bg.lightest, bg = palette.custom.tab_active })

  -- ========================================
  -- Zen Mode / Twilight
  -- ========================================
  M.highlight("ZenBg", { bg = "NONE" })
  M.highlight("Twilight", { fg = palette.bg.lighter, bg = blend(palette.bg.dark, 90) })

  -- ========================================
  -- Indent Blankline
  -- ========================================
  M.highlight("IndentLine", { fg = palette.bg.darker })
  M.highlight("IndentLineCurrent", { fg = palette.purple.dark })
end

function M.highlight(group, color)
  require("devrocket-rouge").highlight(group, color)
end

return M
