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
                base08 = "#f5669f", -- Variables, errors, red
                base09 = "#f8b7ce", -- Integers, constants, orange
                base0A = "#fe926e", -- Classes, types, yellow
                base0B = "#f5dda9", -- Strings, green
                base0C = "#a8c9ff", -- Support, regex, cyan
                base0D = "#af93e8", -- Functions, keywords, blue
                base0E = "#e089e2", -- Keywords, storage, magenta
                base0F = "#ffcdc6", -- Deprecated, brown/yellow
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
