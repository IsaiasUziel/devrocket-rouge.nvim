# devrocket-rouge.nvim

A custom Neovim colorscheme inspired by [Rouge Theme for VS Code](https://github.com/josefaidt/rouge-theme).

This variant keeps Rouge's cozy, flushed personality while adapting contrast, explorers, git indicators, and search highlights for Neovim workflows.

## Screenshots

![devrocket-rouge — editor with file tree and WhichKey](screenshots/screenshot.png)

> Editor view with Neo-tree file explorer and WhichKey overlay

![devrocket-rouge — file finder](screenshots/screenshot-find.png)

> Snacks file picker with live preview

## Inspiration

- Original theme: [josefaidt/rouge-theme](https://github.com/josefaidt/rouge-theme)
- Customized for Neovim with additional contrast tuning and plugin highlights

## Features

- Deep custom background based on `#182130`
- Optional transparent background
- Italic comments and keywords
- Plugin support for:
  - Oil
  - Snacks
  - Telescope / fzf-lua
  - GitSigns
  - WhichKey
  - Trouble
  - Blink CMP
  - Neo-tree / NvimTree
  - DAP / Mason / Noice / Notify

## Installation

Using `lazy.nvim`:

```lua
{
  "IsaiasUziel/devrocket-rouge.nvim",
  name = "devrocket-rouge",
  lazy = false,
  priority = 1000,
  opts = {
    transparent_background = false,
    italic_comments = true,
    italic_keywords = true,
    underline_links = false,
    bold_functions = false,
    dim_inactive = false,
  },
  config = function(_, opts)
    require("devrocket-rouge").setup(opts)
    vim.cmd.colorscheme("devrocket-rouge")
  end,
}
```

## Configuration

Available options:

```lua
require("devrocket-rouge").setup({
  transparent_background = false,
  italic_comments = true,
  italic_keywords = true,
  underline_links = false,
  bold_functions = false,
  dim_inactive = false,
})
```

## Notes

This project is based on Rouge's visual language, but it is not a direct port. It includes custom palette adjustments and Neovim-specific highlight groups.
