return { 
    {
        'projekt0n/github-nvim-theme', 
        name = 'github-theme',
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd('colorscheme github_dark_default')
        end
    },
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            require('nvim-treesitter.configs').setup({
              ensure_installed = { "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "typescript" },
              sync_install = false,

              highlight = {
                enable = true,
                disable = function(lang, buf)
                    local max_filesize = 100 * 1024 -- 100 KB
                    local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
                    if ok and stats and stats.size > max_filesize then
                        return true
                    end
                end,
                additional_vim_regex_highlighting = false,
              },
            })
        end
    },
    {
        'nvim-mini/mini.nvim',
        version = false,
        config = function()
            require('mini.pairs').setup()
        end
    },
    {
        'neovim/nvim-lspconfig',
    },
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons",
        },
        lazy = false,
        opts = {
            close_if_last_window = true,
            renderers = {
                directory = {
                    { "indent" },
                    -- { "icon" }, 
                    { "current_filter" },
                    {
                        "container",
                        content = {
                            { "name", zindex = 10 },
                            { "clipboard", zindex = 10 },
                            -- { "diagnostics", errors_only = true, zindex = 20, align = "right", hide_when_expanded = true },
                            -- { "git_status", zindex = 20, align = "right", hide_when_expanded = true },
                        }
                    },
                },
                file = {
                    { "indent" },
                    -- { "icon" },
                    {
                        "container",
                        content = {
                            { "name", zindex = 10 },
                            { "clipboard", zindex = 10 },
                            { "bufnr", zindex = 10 },
                            { "modified", zindex = 20, align = "right" },
                            -- { "diagnostics",  zindex = 20, align = "right" },
                            -- { "git_status", zindex = 20, align = "right" },
                        },
                    },
                },
            }        
        }
    },
    {
        "mason-org/mason.nvim",
        opts = {}
    },
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {},
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
    }
}
