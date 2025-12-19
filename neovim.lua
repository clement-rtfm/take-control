return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#090711", -- Default background
                base01 = "#6f6499", -- Lighter background (status bars)
                base02 = "#090711", -- Selection background
                base03 = "#6f6499", -- Comments, invisibles
                base04 = "#91B9E1", -- Dark foreground
                base05 = "#d8e7f6", -- Default foreground
                base06 = "#d8e7f6", -- Light foreground
                base07 = "#91B9E1", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#6e62c6", -- Variables, errors, red
                base09 = "#aaa2e1", -- Integers, constants, orange
                base0A = "#52b1f4", -- Classes, types, yellow
                base0B = "#66CFF7", -- Strings, green
                base0C = "#519DC8", -- Support, regex, cyan
                base0D = "#827ed8", -- Functions, keywords, blue
                base0E = "#8e84e1", -- Keywords, storage, magenta
                base0F = "#a4d9fe", -- Deprecated, brown/yellow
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
