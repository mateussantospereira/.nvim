-- File explorer
return {
    "nvim-neo-tree/neo-tree.nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
        "MunifTanjim/nui.nvim",
    },
    cmd = "Neotree",
    opts = {
        filesystem = {
            follow_current_file = true,
            group_empty_dirs = true,
            window = {
                mappings = {
                    ["v"] = "open_vsplit",
                    ["s"] = "open_split",
                },
            },
        },
        window = {
            width = 35,
        },
        event_handlers = {
            {
                event = "file_opened",
                handler = function()
                    require("neo-tree.command").execute({ "close" })
                end,
            },
        },
    },
}
