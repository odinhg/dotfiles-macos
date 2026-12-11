# Cockpit design guide

Everything in this setup uses one theme, **Cockpit**: a dark red instrument panel at night. Read this before you change colors, status bars or the look of any tool, and before you theme a new tool.

## Principles

- **Night panel.** Backgrounds are near-black with a faint red tint. Text looks backlit: salmon, not white.
- **Red is the only hue family.** Accents stay warm: red, orange, amber, brass, peach, rose. No blues, greens, purples or cyans anywhere. Where a tool needs "green" (success, added) use brass; where it needs "blue" use dusty rose.
- **Brightness means importance.** Alarm red is for errors and the thing that needs attention now. Most text is mid-bright. Chrome (borders, guides, line numbers) is barely visible.
- **Solid surfaces.** The terminal is opaque (no blur or transparency). Panels, bars and floats are one step lighter than the background.
- **Lit blocks fade into the panel.** Status bars use solid colored blocks that fade into the bar through shade-block gradients (see Status bars).

## Palette

The source of truth is `config/nvim/lua/cockpit/palette.lua`. Other files copy the hex values, so a palette change must be made in every file listed under "Where the colors live".

| Name      | Hex       | Use                                                          |
| --------- | --------- | ------------------------------------------------------------ |
| `bg0`     | `#0c0505` | Main background                                              |
| `bg1`     | `#140808` | Status bars, floats, cursor line                             |
| `bg2`     | `#1e0b0b` | Folds, buttons, inline code                                  |
| `bg3`     | `#2c0f0e` | Current item, selection in lists, indent guides              |
| `bg4`     | `#3d1513` | Visual selection, splits, whitespace                         |
| `line`    | `#521b17` | Borders, line numbers, empty gauge segments                  |
| `comment` | `#8a3a2f` | Comments, secondary info, inactive labels                    |
| `dim`     | `#b0594a` | Operators, punctuation, status bar text                      |
| `fg`      | `#e8907a` | Normal text                                                  |
| `fg2`     | `#f2ab94` | Properties, fields                                           |
| `hi`      | `#ffc8b4` | Emphasised text, text on dark blocks                         |
| `alarm`   | `#ff3d2e` | Errors, cursor, active indicator, current line number        |
| `key`     | `#e84a36` | Keywords                                                     |
| `red`     | `#d6281c` | Main lit block (normal mode, tmux session, clock)            |
| `crimson` | `#9c1612` | Secondary lit block (current tmux window, active workspace)  |
| `ember`   | `#5a0e0b` | Mid block between lit and panel (lualine b, tmux date)       |
| `orange`  | `#ff6b2b` | Numbers, constants, replace mode                             |
| `amber`   | `#ffa23a` | Functions, warnings, search, insert mode, tmux prefix        |
| `brass`   | `#d4a45c` | Strings, success, git added                                  |
| `peach`   | `#ffb48c` | Types, info, command mode                                    |
| `rose`    | `#f06a8a` | Preprocessor, specials, hints, visual mode                   |

### Semantic roles

- **Severity:** error `alarm`, warning `amber`, info `peach`, hint `rose`, ok `brass`.
- **Git and diffs:** added `brass`, changed `amber`, removed `alarm`. Diff backgrounds are dark tints of those (`#2a1906` added, `#231009` changed, `#2a0807` deleted).
- **Modes (Neovim):** normal `red`, insert `amber`, visual `rose`, replace `orange`, command `peach`, terminal `brass`.
- **Text on a lit block** (`red`, `amber`, ...) is `bg0`, bold. Text on `crimson` or `ember` is `hi`.

### Terminal colors (ANSI 16)

Many tools (ls/eza, lazygit, btop's TTY theme, htop, yazi, bat's `ansi` theme, zsh highlighting) only use these, so they follow the theme for free.

| Slot | Normal              | Bright              |
| ---- | ------------------- | ------------------- |
| 0/8  | `#1a0a09` black     | `#6b2c25`           |
| 1/9  | `#d6281c` red       | `#ff3d2e`           |
| 2/10 | `#d4a45c` brass     | `#e8c088`           |
| 3/11 | `#ffa23a` amber     | `#ffc070`           |
| 4/12 | `#c8524a` dusty red | `#e87468`           |
| 5/13 | `#f06a8a` rose      | `#ff8fab`           |
| 6/14 | `#ffb48c` peach     | `#ffd0b0`           |
| 7/15 | `#c88878` pale      | `#ffe4d8`           |

## Status bars

tmux, lualine and the Claude Code status line share one grammar:

1. **Blocks.** A segment is a solid block in a lit color with padded text (` main `, ` 14:32 `). The most important block is `red`; secondary blocks are `crimson` or `ember`.
2. **Gradients.** A block fades out with shade characters drawn in the block's color over the next color: `fg=<block> bg=<next>`.
   - Long, into the dark bar: `▓▓▒▒░░░░` (fading right) and `░░░░▒▒▓▓` (rising right).
   - Short, between two lit blocks: `▓▒░` and `░▒▓`.
   - Use only these shade characters. Quadrant blocks (`▜▚▗`) were tried and look bad.
3. **Mirroring.** The left side goes from lit to dark (session or mode, then info); the right side goes from dark to lit and ends with the brightest block (time or cursor position).
4. **The bar itself** is `bg1` with `dim` text and `comment` for less important text.
5. **State changes recolor the main block.** tmux's session block turns `amber` while the prefix is held. Lualine's mode block takes the mode color.
6. **Gauges** use `▰` (lit, colored by level: `brass` < 50%, `amber` < 80%, `alarm` above) and `▱` in `line`.

Example (tmux):

```
█ main █▓▓▒▒░░░░ 1 zsh ░▒▓█ 2 nvim █▓▒░ ... config ░░░░▒▒▓▓█ Tue 08 █░▒▓█ 14:32 █
```

## Where the colors live

| File                                        | What                                                      |
| ------------------------------------------- | --------------------------------------------------------- |
| `config/nvim/lua/cockpit/palette.lua`       | Palette and gradient glyphs (source of truth)             |
| `config/nvim/colors/cockpit.lua`            | Neovim colorscheme, plugin highlights, `:terminal` colors |
| `config/nvim/lua/lualine/themes/cockpit.lua`| Lualine theme (mode colors)                               |
| `config/nvim/lua/plugins/ui.lua`            | Lualine separators, one-color devicons                    |
| `config/ghostty/config`                     | Background, cursor, selection, ANSI 16                    |
| `config/tmux/tmux.conf`                     | Status bar, borders, messages, copy mode                  |
| `config/starship.toml`                      | Prompt colors                                             |
| `config/sketchybar/` (rc and `plugins/`)    | Menu bar colors (`0xAARRGGBB`)                            |
| `config/claude/statusline.sh`               | Claude Code status line                                   |
| `config/opencode/themes/cockpit.json`       | OpenCode theme (selected in `config/opencode/cli.json`)   |
| `home.nix`                                  | fzf colors, `BAT_THEME = "ansi"`                          |

## Theming a new tool

1. If the tool can use the terminal's 16 colors, use that (often called `ansi`, `tty` or `base16` theme). Nothing else to maintain.
2. Otherwise, set colors from the palette by role (see Semantic roles). Never introduce a new hue; if a role is missing, use the closest existing color.
3. Put the colors in the tool's config under `config/`, with a comment pointing to `config/nvim/lua/cockpit/palette.lua`, and add the file to the table above.

## Checking changes

- **tmux:** `tmux source-file ~/.config/tmux/tmux.conf`, then `tmux display -p '#{E:status-left}'` to see the expanded format. A running server keeps the old config until it is sourced.
- **Neovim:** `nvim --headless +'colorscheme cockpit' +qa` should print nothing. To render the status line headless: `nvim --headless init.lua +'lua require("lazy").load({plugins={"lualine.nvim"}}); require("lualine").refresh({force=true}); print(vim.api.nvim_eval_statusline(vim.o.statusline,{}).str)' +qa`.
- **Claude status line:** `echo '{"model":{"display_name":"Opus"},"context_window":{"used_percentage":63}}' | bash config/claude/statusline.sh`.
- **Ghostty:** reload the config (Cmd+Shift+,).
- **Sketchybar:** `sketchybar --reload`.
- fzf and bat colors are set in `home.nix`, so they need `rebuild` (ask the user; don't run it yourself).
