# Neovim shortcuts

Press `Esc` to return to Normal mode. **Space is the leader key.**
For `Space x X`, tap Space, then x, then Shift+x. For `Ctrl+p`, hold Ctrl and press p.

## Find files

In Normal mode, open a Telescope picker, type part of a filename, and press `Enter` to open the match.

| Keys | Files to search |
| --- | --- |
| `Ctrl+p` | Files in the current working directory |
| `Ctrl+h` | Same search, including hidden files |
| `Ctrl+g` | Files tracked by Git in the current repository |

## Inspect errors and navigate code

Use these Trouble shortcuts in Normal mode. Press the same sequence again to close the panel.

| Keys | Panel |
| --- | --- |
| `Space x x` | All reported errors, warnings, and other diagnostics |
| `Space x X` | Diagnostics for the current buffer only |
| `Space c s` | Symbols in the current file, such as functions and classes |
| `Space c l` | Definitions, references, and other language server results on the right |
| `Space x L` | Location list for the current window |
| `Space x Q` | Quickfix list shared across windows |

Both `Space c` shortcuts keep focus in the editor.

## Complete code

Use these shortcuts in Insert mode while typing.

| Keys | Action |
| --- | --- |
| `Ctrl+Space` | Request completion suggestions |
| `Enter` | Accept the selected suggestion, or the first one if none is selected |
| `Ctrl+e` | Cancel completion and restore what you typed |
| `Ctrl+b` | Scroll suggestion documentation up four lines |
| `Ctrl+f` | Scroll suggestion documentation down four lines |

To start a new line while suggestions are visible, press `Ctrl+e` before `Enter`.

## Format code

Conform loads on the first save of each session and formats automatically on save.
If `Space f` is unavailable, save once with `:w` followed by `Enter`.

| Keys | Mode | Action |
| --- | --- | --- |
| `Space f` | Normal | Format the whole file |
| `Space f` | Visual | Format the selection when the formatter supports ranges |

## Edit the shortcuts

- [Leader key and file search](lua/config/lazy.lua)
- [Trouble panels](lua/plugins/trouble.lua)
- [Completion](lua/plugins/cmp.lua)
- [Formatting](lua/plugins/conform.lua)
