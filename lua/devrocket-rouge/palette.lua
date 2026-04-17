-- devrocket-rouge: Palette
-- Inspired by rouge-theme for VSCode by josefaidt
-- https://github.com/josefaidt/rouge-theme
-- Customized with user preferences

local M = {}

-- Rouge - Primary warm rosy tones
M.rouge = {
  darkest = "#3B2426",
  darker = "#77494C",
  dark = "#B26D71",
  base = "#C6797E",
  light = "#D7A1A5",
  lighter = "#E8C9CB",
  lightest = "#F9F2F2",
}

-- Kinda Rouge - Similar but with different values
M.kindarouge = {
  darkest = "#342021",
  darker = "#684042",
  dark = "#9C5F63",
  base = "#AD6A6E",
  light = "#C6979A",
  lighter = "#DEC3C5",
  lightest = "#F7F0F1",
}

-- Berry - Pink/Berry tones
M.berry = {
  lightest = "#FBEFF1",
  lighter = "#F1C1C8",
  light = "#E6929E",
  base = "#DB6375",
  dark = "#C55969",
  darker = "#833B46",
  darkest = "#421E23",
}

-- User custom colors from VSCode preferences
M.custom = {
  -- Main background (user's preferred darker bg)
  bg_main = "#182130",
  -- Active tab background
  tab_active = "#2a2d43",
  -- Line numbers
  line_number = "#7a7a8c",
  -- Active line number (golden)
  line_number_active = "#e0af68",
  -- Sidebar section header
  sidebar_header_bg = "#2a2d43",
  sidebar_header_fg = "#eed5c2",
  -- Button secondary foreground
  button_secondary_fg = "#182130",
}

-- Backgrounds (classic Rouge-like slate blue)
M.bg = {
  darkest = "#070A0E",
  darker = "#0E131D",
  dark = "#151D2B",
  base = M.custom.bg_main, -- Using user's preferred background
  light = "#5D636E",
  lighter = "#A2A6AC",
  ["100"] = "#C5C7CB",
  lightest = "#E8E9EA",
}

-- Background Bright (slightly lifted surfaces)
M.bg_bright = {
  darkest = "#091019",
  darker = "#111A28",
  dark = "#1A2536",
  base = "#1D293D",
  light = "#65707D",
  lighter = "#A8ADB5",
  lightest = "#E8E9EB",
}

M.muted = {
  comment = "#64727D",
  gutter = M.custom.line_number, -- Using user's preferred line number color
  subtle = "#7E8792",
}

-- Accent - Teal/Cyan accent
M.accent = {
  darkest = "#111A1B",
  darker = "#223336",
  dark = "#334D51",
  base = "#39555A",
  light = "#74888C",
  lighter = "#B0BBBD",
  lightest = "#EBEEEF",
}

-- Purple tones
M.purple = {
  darkest = "#171724",
  darker = "#2E2F48",
  dark = "#44466C",
  base = "#4C4E78",
  light = "#8283A1",
  lighter = "#B7B8C9",
  lightest = "#EDEDF2",
}

-- Peach - Warm peachy tones
M.peach = {
  darkest = "#462E27",
  darker = "#8C5B4D",
  dark = "#D38974",
  base = "#EA9881",
  light = "#F0B7A7",
  lighter = "#F7D6CD",
  lightest = "#FDF5F2",
}

-- Grapple - Beige/Golden tones
M.grapple = {
  darkest = "#423E33",
  darker = "#837B67",
  dark = "#C5B99A",
  base = "#DBCDAB",
  light = "#E6DCC4",
  lighter = "#F1EBDD",
  lightest = "#FBFAF7",
}

-- Green tones
M.green = {
  darkest = "#2D2F2C",
  darker = "#5A5F58",
  dark = "#878E83",
  base = "#969E92",
  light = "#B6BBB3",
  lighter = "#D5D8D3",
  lightest = "#F5F5F4",
}

-- Blue tones
M.blue = {
  darkest = "#091E24",
  darker = "#123B48",
  dark = "#1B596C",
  base = "#1E6378",
  light = "#6292A1",
  lighter = "#A5C1C9",
  lightest = "#E9EFF2",
}

-- Terminal ANSI colors
M.terminal = {
  ansi = {
    black = M.custom.bg_main, -- Using user's preferred terminal bg
    red = M.rouge.base,
    green = M.green.base,
    yellow = M.grapple.base,
    blue = "#6e94b9",
    magenta = M.purple.base,
    cyan = "#8ab6c1",
    white = M.bg.lightest,
  },
  bright = {
    black = M.bg_bright.light,
    red = M.rouge.base,
    green = M.green.light,
    yellow = M.grapple.light,
    blue = "#98b3cd",
    magenta = M.purple.light,
    cyan = "#abcbd3",
    white = M.bg.lightest,
  },
}

-- Helper function to blend colors with opacity (for Neovim)
-- Blends the color with the background (assumed dark bg.base)
function M.blend(color, opacity)
  opacity = opacity or 100
  if type(opacity) == "number" then
    -- Convert opacity percentage (0-100) to factor (0-1)
    local factor = opacity / 100
    return M._blend_colors(color, M.bg.base, factor)
  end
  return color
end

-- Internal function to blend two hex colors
function M._blend_colors(fg_color, bg_color, factor)
  -- Parse foreground color
  local fg_r = tonumber(fg_color:sub(2, 3), 16)
  local fg_g = tonumber(fg_color:sub(4, 5), 16)
  local fg_b = tonumber(fg_color:sub(6, 7), 16)

  -- Parse background color
  local bg_r = tonumber(bg_color:sub(2, 3), 16)
  local bg_g = tonumber(bg_color:sub(4, 5), 16)
  local bg_b = tonumber(bg_color:sub(6, 7), 16)

  -- Blend colors
  local r = math.floor(fg_r * factor + bg_r * (1 - factor))
  local g = math.floor(fg_g * factor + bg_g * (1 - factor))
  local b = math.floor(fg_b * factor + bg_b * (1 - factor))

  -- Clamp values
  r = math.max(0, math.min(255, r))
  g = math.max(0, math.min(255, g))
  b = math.max(0, math.min(255, b))

  return string.format("#%02X%02X%02X", r, g, b)
end

-- Helper to get a color by path
function M.get(path)
  local parts = vim.split(path, ".", { plain = true })
  local current = M
  for _, part in ipairs(parts) do
    current = current[part]
    if not current then
      return nil
    end
  end
  return current
end

return M