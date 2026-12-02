return {
    {
        "folke/snacks.nvim",
        init = function()
            if vim.env.TERM_PROGRAM == "rex" then
                vim.env.SNACKS_GHOSTTY = "true"
            end
        end,
        priority = 1000,
        lazy = false,
        opts = {
            image = {
                enabled = true,
                doc = {
                    enabled = true,
                    inline = true,
                    float = true,
                    max_width = 80,
                    max_height = 40,
                },
                math = {
                    enabled = true,
                    latex = {
                        font_size = "Large",
                        packages = { "amsmath", "amssymb", "amsfonts", "amscd", "mathtools" },
                    },
                },
            },
            -- Inside snacks.nvim opts:
            zen = {
                enabled = true,
                win = { width = 80 },
            },
        },
    },
    {
        "MeanderingProgrammer/render-markdown.nvim",
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons",
        },
        ft = { "markdown" },
        opts = {
            latex = { enabled = false },
        },
    },
}
