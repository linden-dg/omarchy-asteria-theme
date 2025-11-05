return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#0f0115", -- Default background
                base01 = "#383370", -- Lighter background (status bars)
                base02 = "#0f0115", -- Selection background
                base03 = "#383370", -- Comments, invisibles
                base04 = "#ebb9da", -- Dark foreground
                base05 = "#ffffff", -- Default foreground
                base06 = "#ffffff", -- Light foreground
                base07 = "#ebb9da", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#fe6e6d", -- Variables, errors, red
                base09 = "#ffcecd", -- Integers, constants, orange
                base0A = "#ffdc9f", -- Classes, types, yellow
                base0B = "#76e5a7", -- Strings, green
                base0C = "#7caff1", -- Support, regex, cyan
                base0D = "#9d91f5", -- Functions, keywords, blue
                base0E = "#e089e2", -- Keywords, storage, magenta
                base0F = "#ffffff", -- Deprecated, brown/yellow
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
