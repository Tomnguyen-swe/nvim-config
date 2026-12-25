-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Use the colorscheme's RGB palette instead of the terminal's ANSI colors.
vim.opt.termguicolors = true

-- Absolute line number on current line, relative for others
vim.opt.number = true        -- show absolute line number on the current line
vim.opt.relativenumber = true -- show relative numbers on other lines

-- Ctrl-P to search files
vim.keymap.set("n", "<C-p>", function()
  require("telescope.builtin").find_files()
end, { desc = "Find files in cwd" })

vim.keymap.set("n", "<C-h>", function()
  require("telescope.builtin").find_files({ hidden = true })
end, { desc = "Find files (including hidden)" })

vim.keymap.set("n", "<C-g>", function()
  require("telescope.builtin").git_files()
end, { desc = "Find git files" })

-- Reload files changed by Codex or another external process.  `autoread` only
-- permits a reload; `checktime` is what asks Neovim to look for one.
vim.opt.autoread = true
vim.opt.updatetime = 1000

-- Idle events do not repeat while Neovim sits untouched. Poll as well so
-- external edits appear even when focus never leaves the editor.
local reload_timer = (vim.uv or vim.loop).new_timer()
reload_timer:start(1000, 1000, vim.schedule_wrap(function()
  local mode = vim.api.nvim_get_mode()
  if not mode.blocking and mode.mode == "n" and vim.fn.getcmdwintype() == "" then
    vim.cmd("checktime")
  end
end))
vim.api.nvim_create_autocmd("VimLeavePre", {
  once = true,
  callback = function()
    reload_timer:stop()
    reload_timer:close()
  end,
})

-- Check when returning to Neovim and while it is idle, so an edit made from a
-- terminal split is picked up without closing and reopening the buffer.
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "TermLeave" }, {
  pattern = "*",
  callback = function()
    vim.cmd("checktime")
  end,
})

-- Optional: Show notification when file reloads
vim.api.nvim_create_autocmd("FileChangedShellPost", {
  pattern = "*",
  callback = function()
    vim.notify("File reloaded from disk", vim.log.levels.INFO)
  end,
})

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    -- import your plugins
    { import = "plugins" },
  },
  -- Configure any other settings here. See the documentation for more details.
  -- automatically check for plugin updates
  checker = { enabled = true },
})
