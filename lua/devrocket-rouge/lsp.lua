-- devrocket-rouge: LSP Highlight Groups
-- Diagnostics, references, and other LSP-related highlights

local M = {}

local palette = require("devrocket-rouge.palette")
local blend = palette.blend

function M.set(config)
  local bg = config.transparent_background and "NONE" or palette.bg.base

  -- Diagnostics
  -- Errors (Berry/Rouge tones)
  M.highlight("DiagnosticError", { fg = palette.berry.light })
  M.highlight("DiagnosticSignError", { fg = palette.berry.base, bg = "NONE" })
  M.highlight("DiagnosticVirtualTextError", { fg = palette.berry.light, bg = blend(palette.berry.darker, 40) })
  M.highlight("DiagnosticVirtualLineError", { fg = palette.berry.light })
  M.highlight("DiagnosticUnderlineError", { sp = palette.berry.base, undercurl = true })

  -- Warnings (Peach tones)
  M.highlight("DiagnosticWarn", { fg = blend(palette.peach.light, 90) })
  M.highlight("DiagnosticSignWarn", { fg = palette.peach.base })
  M.highlight("DiagnosticVirtualTextWarn", { fg = blend(palette.peach.light, 90), bg = blend(palette.peach.darker, 40) })
  M.highlight("DiagnosticVirtualLineWarn", { fg = blend(palette.peach.light, 90) })
  M.highlight("DiagnosticUnderlineWarn", { sp = palette.peach.base, undercurl = true })

  -- Information (Accent/Blue tones)
  M.highlight("DiagnosticInfo", { fg = palette.accent.light })
  M.highlight("DiagnosticSignInfo", { fg = palette.accent.light, bg = "NONE" })
  M.highlight("DiagnosticVirtualTextInfo", { fg = palette.accent.light, bg = blend(palette.accent.darker, 40) })
  M.highlight("DiagnosticVirtualLineInfo", { fg = palette.accent.light })
  M.highlight("DiagnosticUnderlineInfo", { sp = palette.accent.base, undercurl = true })

  -- Hints (Purple tones)
  M.highlight("DiagnosticHint", { fg = palette.purple.light })
  M.highlight("DiagnosticSignHint", { fg = palette.purple.light, bg = "NONE" })
  M.highlight("DiagnosticVirtualTextHint", { fg = palette.purple.light, bg = blend(palette.purple.dark, 40) })
  M.highlight("DiagnosticVirtualLineHint", { fg = palette.purple.light })
  M.highlight("DiagnosticUnderlineHint", { sp = palette.purple.base, undercurl = true })

  -- Diagnostic Floating
  M.highlight("DiagnosticFloatingError", { link = "DiagnosticError" })
  M.highlight("DiagnosticFloatingWarn", { link = "DiagnosticWarn" })
  M.highlight("DiagnosticFloatingInfo", { link = "DiagnosticInfo" })
  M.highlight("DiagnosticFloatingHint", { link = "DiagnosticHint" })

  -- LSP References
  M.highlight("LspReferenceText", { bg = blend(palette.accent.base, 25) })
  M.highlight("LspReferenceRead", { bg = blend(palette.accent.base, 35) })
  M.highlight("LspReferenceWrite", { bg = blend(palette.rouge.base, 30) })

  -- LSP Signature Help
  M.highlight("LspSignatureActiveParameter", { fg = palette.rouge.base, bold = true })

  -- LSP Code Lens
  M.highlight("LspCodeLens", { fg = palette.bg.lighter, italic = true })
  M.highlight("LspCodeLensSeparator", { fg = palette.bg.lighter, italic = true })

  -- LSP InlayHint
  M.highlight("LspInlayHint", { fg = palette.bg.lighter, italic = true, bg = blend(palette.bg.light, 10) })

  -- Semantic Tokens (LSP semantic highlighting)
  M.highlight("@lsp.type.class", { link = "@type" })
  M.highlight("@lsp.type.decorator", { link = "@function" })
  M.highlight("@lsp.type.enum", { link = "@type" })
  M.highlight("@lsp.type.enumMember", { link = "@constant" })
  M.highlight("@lsp.type.function", { link = "@function" })
  M.highlight("@lsp.type.interface", { link = "@type" })
  M.highlight("@lsp.type.macro", { link = "@function.macro" })
  M.highlight("@lsp.type.method", { link = "@function.method" })
  M.highlight("@lsp.type.namespace", { link = "@namespace" })
  M.highlight("@lsp.type.parameter", { link = "@variable.parameter" })
  M.highlight("@lsp.type.property", { link = "@variable.property" })
  M.highlight("@lsp.type.struct", { link = "@type" })
  M.highlight("@lsp.type.type", { link = "@type" })
  M.highlight("@lsp.type.typeParameter", { link = "@type" })
  M.highlight("@lsp.type.variable", { link = "@variable" })

  -- @lsp.mod modifiers
  M.highlight("@lsp.mod.deprecated", { fg = palette.berry.light, strikethrough = true })
  M.highlight("@lsp.mod.readonly", { fg = palette.rouge.base, underline = true })
  M.highlight("@lsp.mod.static", { fg = palette.purple.light })
  M.highlight("@lsp.mod.async", { fg = palette.peach.light })

  -- Namespace (for Treesitter compatibility)
  M.highlight("@namespace", { fg = palette.purple.light })

  -- Special LSP highlights
  M.highlight("@text.uri", { fg = palette.accent.light, underline = true })
  M.highlight("@text.math", { fg = palette.peach.light })
  M.highlight("@text.environment", { fg = palette.berry.base })
  M.highlight("@text.environment.name", { fg = palette.rouge.base })
end

function M.highlight(group, color)
  require("devrocket-rouge").highlight(group, color)
end

return M