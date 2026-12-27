# 🌆 duskhaven.nvim

A dark, neon/cyberpunk-inspired colorscheme for Neovim. Duskhaven combines cyberpunk aesthetics with a cozy, high-contrast palette designed to be easy on the eyes during late-night coding.

The name comes from the palette itself: a deep navy-black sky (`bg`), a warm sunset orange fading on the horizon, and neon blues, magentas, and yellow-greens standing in for a lit-up city skyline just after dusk.

<table>
  <tr>
    <td width="50%" align="center">
      <a href="https://github.com/user-attachments/assets/48bb9af2-845a-47a7-9a65-13c40a56f3e0"><img src="https://github.com/user-attachments/assets/48bb9af2-845a-47a7-9a65-13c40a56f3e0" alt="LazyVim dashboard and file explorer in duskhaven" /></a>
      <br /><sub>Dashboard</sub>
    </td>
    <td width="50%" align="center">
      <a href="https://github.com/user-attachments/assets/d9f2f95a-c953-4b22-8cd2-9a1f8f6199af"><img src="https://github.com/user-attachments/assets/d9f2f95a-c953-4b22-8cd2-9a1f8f6199af" alt="Lua code with the file explorer and lualine in duskhaven" /></a>
      <br /><sub>Code Preview</sub>
    </td>
  </tr>
</table>

### 🌅 dawnhaven

Duskhaven comes with a light sibling, **dawnhaven**: the same city the next morning. The cream text and navy sky trade places, and every accent keeps its role and hue family, darkened to stay readable on a light background.

<table>
  <tr>
    <td width="50%" align="center">
      <a href="https://github.com/user-attachments/assets/d9ea9b2c-e2c9-4cf0-9e81-89271aaadc5a"><img src="https://github.com/user-attachments/assets/d9ea9b2c-e2c9-4cf0-9e81-89271aaadc5a" alt="LazyVim dashboard and file explorer in dawnhaven" /></a>
      <br /><sub>Dashboard</sub>
    </td>
    <td width="50%" align="center">
      <a href="https://github.com/user-attachments/assets/a78188a7-872f-4686-8af1-088f29e4d3a1"><img src="https://github.com/user-attachments/assets/a78188a7-872f-4686-8af1-088f29e4d3a1" alt="Lua code with the file explorer and lualine in dawnhaven" /></a>
      <br /><sub>Code Preview</sub>
    </td>
  </tr>
</table>

Included with duskhaven. See [Using dawnhaven](#-using-dawnhaven) for setup.

## ✨ Features

- Dark background with vibrant neon accents (yellows, oranges, blues, and magentas), plus a light variant, [dawnhaven](#-using-dawnhaven).
- High contrast for readability and reduced eye strain.
- Out-of-the-box support for modern Neovim plugins.

---

## 🎨 Palette

| Color                                | duskhaven                         | dawnhaven                         |
| ------------------------------------ | --------------------------------- | --------------------------------- |
| `bg`                                 | `#0c1021`                         | `#fbf8ec`                         |
| `bg_dark`                            | `#0a0d1a`                         | `#f4f0e1`                         |
| `bg_light`                           | `#1a1f35`                         | `#e6dfca`                         |
| `fg`                                 | `#fdfff1`                         | `#0c1021`                         |
| `fg_dim`                             | `#d8d9c8`                         | `#33384f`                         |
| `orange`                             | `#f25e01`                         | `#c04800`                         |
| `yellow`                             | `#b3f63a`                         | `#557200`                         |
| `amber`                              | `#ffb454`                         | `#8f6500`                         |
| `magenta`                            | `#ff0cac`                         | `#c80086`                         |
| `blue`                               | `#6a94ea`                         | `#2456d6`                         |
| `blue_light`                         | `#74c4ee`                         | `#007590`                         |
| `blue_dark`                          | `#5a70ae`                         | `#5f6fa8`                         |
| `red`                                | `#e04a5f`                         | `#b80f34`                         |
| `green`                              | `#55ba30`                         | `#007a48`                         |
| `peach`                              | `#ea9a86`                         | `#a34e63`                         |
| `cream`                              | `#eadbb8`                         | `#6b5226`                         |
| `gray` / `gray_dark` / `gray_darker` | `#a4a7a7` / `#6a6e80` / `#35384a` | `#5b5f68` / `#85899b` / `#d5d5de` |
| `comment`                            | `#858a9e`                         | `#6a6e80`                         |
| `black`                              | `#1a1f35`                         | `#e6dfca`                         |
| `diff_add` / `diff_change`           | `#14301c` / `#16233d`             | `#d9eccb` / `#dfe7f5`             |
| `diff_delete` / `diff_text`          | `#3a1721` / `#223a63`             | `#f8d9d8` / `#bdd0f2`             |

The names describe duskhaven, but each one is a role shared by both schemes. In dawnhaven, for example, `bg_light` is still the cursor line, just a shade darker than `bg` instead of lighter.

---

## 📦 Installation

With **[lazy.nvim](https://github.com/folke/lazy.nvim)**:

```lua
{
  "kbraggins/duskhaven.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("duskhaven")
  end,
}
```

### Requirements

- Neovim >= 0.9
- A terminal with true color support, with `vim.o.termguicolors = true` set (LazyVim enables this by default). Duskhaven warns on load if it is off.

---

## ⚙️ Configuration

Duskhaven works out of the box with no configuration, but can be customized by passing options to `setup()` before the colorscheme is applied.

Copy this as-is for the stock theme, then uncomment only the options you want to change — see [Defaults](#defaults) for more info:

```lua
{
  "kbraggins/duskhaven.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    -- Every option is customizable; an empty table gives you the defaults.
    -- Uncomment a line to override.
    --
    -- italic = false,
    -- bold = false,
    -- transparent = true,
    -- palette = { orange = "#ff8c42" },
    -- highlight_overrides = {
    --   Comment = { fg = "#7a7f9e", italic = true },
    -- },
  },
  config = function(_, opts)
    require("duskhaven").setup(opts)
    vim.cmd.colorscheme("duskhaven")
  end,
}
```

### Defaults

```lua
require("duskhaven").setup({
  -- Set to false to disable italics across all highlight groups. Markup
  -- emphasis (e.g. *italic* in markdown) is kept.
  italic = true,

  -- Set to false to disable bold text across all highlight groups. Markup
  -- emphasis (e.g. **bold** in markdown) is kept.
  bold = true,

  -- Set to true to drop the background from the editor surface to
  -- support transparent terminals. Floats and popups stay opaque. Text the
  -- theme hides by matching the background (e.g. the `~` past the end of a
  -- buffer) is dimmed instead; set `fillchars` `eob: ` to hide the `~`.
  transparent = false,

  -- Override individual palette colors. Merged over the base palette before
  -- any highlight group is built.
  palette = {},

  -- Additional highlight groups to set/override, applied after the
  -- built-in groups. Uses the same format as `nvim_set_hl`. An override is
  -- merged over what that group currently displays, and is not
  -- affected by the `italic` / `bold` options above.
  highlight_overrides = {},

  -- `transparent`, `palette` and `highlight_overrides` for dawnhaven. The
  -- three above only affect duskhaven; `italic` and `bold` apply to both.
  -- Only make dawnhaven transparent if your terminal background is light.
  dawnhaven = {
    transparent = false,
    palette = {},
    highlight_overrides = {},
  },
})
```

### Overriding palette colors

Use `palette` when you want to change a _color_ rather than one specific group.
A single entry retints every highlight that uses it — including the bundled
lualine theme:

```lua
require("duskhaven").setup({
  palette = {
    orange = "#ff8c42",
    bg = "#0a0d1c",
  },
})
```

Any key from the [palette table](#-palette) can be overridden. The resolved
palette is available as `require("duskhaven").colors()` if you want to build
matching highlights of your own. It returns the active scheme's palette; pass
`"duskhaven"` or `"dawnhaven"` to ask for a specific one.

### Overriding highlight groups

```lua
require("duskhaven").setup({
  highlight_overrides = {
    Comment = { fg = "#7a7f9e", italic = true },
    ["@keyword"] = { fg = "#ff0cac", bold = true },
  },
})
```

Overrides are merged over what the group currently displays, so an override
only has to name what it wants to change — everything it leaves out is
inherited:

```lua
require("duskhaven").setup({
  highlight_overrides = {
    -- Keeps duskhaven's comment color, just adds the italics.
    Comment = { italic = true },
  },
})
```

This also holds for groups the theme does not define: an override of a group
linked by Neovim or a plugin (e.g. `DiagnosticVirtualTextError`) inherits the
linked colors, and an undefined treesitter capture (e.g. `@keyword.import`)
inherits from its parent capture (`@keyword`), just as treesitter falls back.
That makes this the place to add highlights for a plugin duskhaven does not
cover yet, too. An override that sets `link` replaces the group outright, since
a linked group cannot carry its own attributes. Overrides inherit from the
theme, never from one another.

`setup()` validates option types, palette colors, and highlight definitions
before reloading. Invalid configuration raises an error naming the option and
leaves the previous configuration and active highlights intact.

---

## 🌅 Using dawnhaven

Dawnhaven is included with duskhaven, so there is nothing extra to install. Load it by name:

```lua
vim.cmd.colorscheme("dawnhaven")
```

The two schemes are linked through `background`: `:set background=light` in duskhaven switches to dawnhaven, and `:set background=dark` switches back. Recent versions of Neovim update `background` when a supporting terminal changes between light and dark, so the theme can follow your system. To also start in the matching scheme, pick it from `background`:

```lua
vim.cmd.colorscheme(vim.o.background == "light" and "dawnhaven" or "duskhaven")
```

Naming a scheme directly always loads that one, whatever `background` is.

### Customizing dawnhaven

Colors chosen for a dark background rarely work on a light one, so dawnhaven
has its own overrides:

```lua
require("duskhaven").setup({
  dawnhaven = {
    palette = { orange = "#b34700" },
    highlight_overrides = { Comment = { italic = true } },
  },
})
```

The `italic` and `bold` options apply to both schemes.

---

## 🔌 Plugin Support

Duskhaven includes tailored highlights across common plugin categories — pickers/explorers, completion, git signs, dashboards, and more. Most of these live in [`lua/duskhaven/highlights/plugins.lua`](lua/duskhaven/highlights/plugins.lua), though a few plugin-specific groups (e.g. completion, treesitter) are broken out into their own files under [`lua/duskhaven/highlights/`](lua/duskhaven/highlights/) — that folder is the exact, up-to-date source of truth for what's covered.

[lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) gets a bundled theme for each scheme, in [`lua/lualine/themes/`](lua/lualine/themes/). Lualine's default `theme = "auto"` picks the right one up automatically once Duskhaven or Dawnhaven is active — no extra config needed, unless you've explicitly set `options.theme` to something else.
