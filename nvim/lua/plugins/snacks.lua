return {
    "folke/snacks.nvim",
    ---@type snacks.Config
    opts = {
        explorer = {
            -- your explorer configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
        },
        picker = {
            sources = {
                projects = {
                    -- directories to always list
                    projects = {},
                    -- parent folders to scan for projects
                    dev = { "~/Projects", "~/projects", "~/Code", "~/code" },
                    max_depth = 3,
                },
                explorer = {
                    win = {
                        list = {
                            wo = {
                                number = true,
                                relativenumber = true,
                            },
                        },
                    },
                },
            },
        },
    },
}
