return {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    priority = 1000,
    opts = {
        terminal_colors = true,
        -- Let Kitty's 90% background opacity show through.
        transparent = true,
    },
    config = function(_, opts)
        require("cyberdream").setup(opts)
        vim.cmd.colorscheme("cyberdream")

        -- Neovim expresses floating-window opacity as transparency (0-100).
        vim.opt.winblend = 15
        vim.opt.pumblend = 15
    end,
}
