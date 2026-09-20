return {
    "coffebar/neovim-project",
    opts = {
        projects = {
            "~/www/work/*",
            "~/www/work/shobar/wp/src/wp-content/plugins/sho-menu",
            "~/www/work/shobar/wp/src/wp-content/plugins/wp-pager",
            "~/www/work/shobar/wp/src/wp-content/themes/shobar",
            "~/www/bots/*",
            "~/www/games/*",
            "~/www/open/ago/*",
            "~/www/open/small/*",
            "~/www/open/php-revival/*",
            "~/www/open/short-number/*",
            "~/www/open/smooth-loader/*",
            "~/www/open/textwire/*",
            "~/www/open/timeago/*",
            "~/www/open/wp-pager/*",
            "~/dotfiles/.config/nvim",
        },
        picker = {
            type = "telescope",
        },
    },
    init = function()
        -- enable saving the state of plugins in the session
        ---- save global variables that start with an uppercase letter and contain at least one lowercase letter.
        vim.opt.sessionoptions:append("globals")
    end,
    dependencies = {
        { "nvim-lua/plenary.nvim" },
        { "nvim-telescope/telescope.nvim", tag = "0.1.4" },
        { "Shatur/neovim-session-manager" },
    },
    lazy = false,
    priority = 100,
}

