-- devrocket-rouge: Treesitter Highlight Groups
-- Syntax highlighting via Treesitter

local M = {}

local palette = require("devrocket-rouge.palette")
local blend = palette.blend

function M.set(config)
  -- Comments
  M.highlight("@comment", { fg = palette.muted.comment, italic = config.italic_comments })
  M.highlight("@comment.documentation", { fg = palette.muted.comment, italic = config.italic_comments })
  M.highlight("@comment.todo", { fg = palette.peach.base, italic = config.italic_comments })
  M.highlight("@comment.note", { fg = palette.accent.light, italic = config.italic_comments })
  M.highlight("@comment.warning", { fg = palette.peach.light, italic = config.italic_comments })
  M.highlight("@comment.error", { fg = palette.berry.light, italic = config.italic_comments })

  -- Constants
  M.highlight("@constant", { fg = palette.peach.light })
  M.highlight("@constant.builtin", { fg = palette.peach.light })
  M.highlight("@constant.macro", { fg = palette.peach.light, italic = true })
  M.highlight("@number", { fg = palette.peach.light })
  M.highlight("@number.float", { fg = palette.peach.light })
  M.highlight("@boolean", { fg = palette.peach.base, italic = true })
  M.highlight("@character", { fg = palette.green.base })
  M.highlight("@character.special", { fg = palette.grapple.base })
  M.highlight("@string", { fg = palette.grapple.light })
  M.highlight("@string.documentation", { fg = palette.green.dark })
  M.highlight("@string.escape", { fg = palette.peach.light })
  M.highlight("@string.special", { fg = palette.peach.light })
  M.highlight("@string.regexp", { fg = palette.rouge.base })
  M.highlight("@string.special.url", { fg = palette.accent.light, underline = config.underline_links })

  -- Identifiers
  M.highlight("@variable", { fg = palette.rouge.base })
  M.highlight("@variable.builtin", { fg = palette.rouge.base, italic = true })
  M.highlight("@variable.parameter", { fg = palette.berry.base })
  M.highlight("@variable.member", { fg = palette.rouge.base })
  M.highlight("@variable.property", { fg = palette.bg["100"] })
  M.highlight("@variable.other", { fg = palette.rouge.base })

  -- Functions & Methods
  M.highlight("@function", { fg = palette.rouge.base })
  M.highlight("@function.builtin", { fg = palette.rouge.light })
  M.highlight("@function.call", { fg = palette.rouge.light })
  M.highlight("@function.macro", { fg = palette.purple.light, italic = true })
  M.highlight("@function.method", { fg = palette.rouge.light })
  M.highlight("@function.method.call", { fg = palette.rouge.light })
  M.highlight("@constructor", { fg = palette.purple.light })
  M.highlight("@operator", { fg = palette.purple.light })

  -- Keywords
  M.highlight("@keyword", { fg = palette.purple.lighter, italic = config.italic_keywords })
  M.highlight("@keyword.function", { fg = palette.purple.lighter, italic = config.italic_keywords })
  M.highlight("@keyword.operator", { fg = palette.purple.light })
  M.highlight("@keyword.return", { fg = palette.purple.lighter, italic = config.italic_keywords })
  M.highlight("@keyword.conditional", { fg = palette.purple.lighter, italic = config.italic_keywords })
  M.highlight("@keyword.conditional.ternary", { fg = palette.purple.light })
  M.highlight("@keyword.repeat", { fg = palette.purple.lighter, italic = config.italic_keywords })
  M.highlight("@keyword.import", { fg = palette.purple.lighter, italic = config.italic_keywords })
  M.highlight("@keyword.storage", { fg = palette.purple.lighter, italic = config.italic_keywords })
  M.highlight("@keyword.exception", { fg = palette.purple.lighter, italic = config.italic_keywords })
  M.highlight("@keyword.directive", { fg = palette.purple.lighter, italic = config.italic_keywords })
  M.highlight("@keyword.coroutine", { fg = palette.purple.lighter, italic = config.italic_keywords })

  -- Types
  M.highlight("@type", { fg = palette.rouge.light })
  M.highlight("@type.builtin", { fg = palette.rouge.light })
  M.highlight("@type.definition", { fg = palette.rouge.light })
  M.highlight("@type.qualifier", { fg = palette.purple.light })
  M.highlight("@attribute", { fg = palette.grapple.base, italic = true })

  -- Storage
  M.highlight("@storageclass", { fg = palette.purple.light, italic = config.italic_keywords })
  M.highlight("@modifier", { fg = palette.purple.light, italic = config.italic_keywords })

  -- Punctuation
  M.highlight("@punctuation.bracket", { fg = palette.bg.light })
  M.highlight("@punctuation.bracket.round", { fg = palette.bg.light })
  M.highlight("@punctuation.bracket.square", { fg = palette.bg.light })
  M.highlight("@punctuation.bracket.curly", { fg = palette.bg.light })
  M.highlight("@punctuation.bracket.angle", { fg = palette.bg.light })
  M.highlight("@punctuation.delimiter", { fg = palette.bg.light })
  M.highlight("@punctuation.special", { fg = palette.purple.light })
  M.highlight("@punctuation.definition", { fg = palette.bg.light })
  M.highlight("@punctuation.accessor", { fg = palette.bg.light })
  M.highlight("@punctuation.terminator", { fg = palette.bg.light })
  M.highlight("@punctuation.separator", { fg = palette.bg.light })

  -- Tags (HTML/JSX/Svelte)
  M.highlight("@tag", { fg = palette.rouge.base })
  M.highlight("@tag.attribute", { fg = palette.grapple.base, italic = true })
  M.highlight("@tag.delimiter", { fg = palette.bg.light })

  -- HTML / CSS / JSX specific balancing
  M.highlight("@property", { fg = palette.bg["100"] })
  M.highlight("@property.css", { fg = palette.bg["100"] })
  M.highlight("@type.css", { fg = palette.rouge.base })
  M.highlight("@string.css", { fg = palette.grapple.light })

  -- Markup (Markdown)
  M.highlight("@markup.heading", { fg = palette.rouge.dark, bold = true })
  M.highlight("@markup.heading.1", { fg = palette.rouge.dark, bold = true })
  M.highlight("@markup.heading.2", { fg = palette.rouge.dark, bold = true })
  M.highlight("@markup.heading.3", { fg = palette.rouge.base, bold = true })
  M.highlight("@markup.heading.4", { fg = palette.rouge.base, bold = true })
  M.highlight("@markup.heading.5", { fg = palette.rouge.light, bold = true })
  M.highlight("@markup.heading.6", { fg = palette.rouge.light, bold = true })
  M.highlight("@markup.paragraph", { fg = palette.bg.lighter })
  M.highlight("@markup.bold", { bold = true })
  M.highlight("@markup.italic", { italic = true })
  M.highlight("@markup.strikethrough", { strikethrough = true })
  M.highlight("@markup.underline", { underline = true })
  M.highlight("@markup.link", { fg = palette.rouge.light })
  M.highlight("@markup.link.label", { fg = palette.rouge.light })
  M.highlight("@markup.link.url", { fg = palette.accent.light })
  M.highlight("@markup.list", { fg = palette.purple.light })
  M.highlight("@markup.list.checked", { fg = palette.green.base })
  M.highlight("@markup.list.unchecked", { fg = palette.bg.light })
  M.highlight("@markup.quote", { fg = palette.bg.lighter, italic = true })
  M.highlight("@markup.raw", { fg = palette.green.base })
  M.highlight("@markup.raw.block", { fg = palette.bg.lighter })
  M.highlight("@markup.math", { fg = palette.peach.light })

  -- Diff
  M.highlight("@diff.plus", { fg = palette.green.light })
  M.highlight("@diff.minus", { fg = blend(palette.berry.dark, 85) })
  M.highlight("@diff.delta", { fg = blend(palette.grapple.base, 90) })

  -- Labels
  M.highlight("@label", { fg = palette.rouge.light, italic = true })

  -- Emmet
  M.highlight("@string.special.emphasis", { fg = palette.green.base, italic = true })
  M.highlight("@string.special.strike", { fg = palette.berry.light, strikethrough = true })
end

function M.highlight(group, color)
  require("devrocket-rouge").highlight(group, color)
end

return M
