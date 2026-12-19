local nvim_dir = vim.fn.stdpath("config")
local data_dir = vim.fn.stdpath("data")

local undodir = data_dir .. "/undodir"
vim.fn.mkdir(undodir, "p")

vim.opt.signcolumn = "yes:1"                             -- Always show sign column
vim.opt.termguicolors = true                             -- Enable true colors
vim.opt.ignorecase = true                                -- Ignore case in search
vim.opt.swapfile = false                                 -- Disable swap files
vim.opt.expandtab = true                                 -- Use spaces instead of tabs
vim.opt.tabstop = 4                                      -- Number of spaces for a tab
vim.opt.softtabstop = 4                                  -- Number of spaces for a tab when editing
vim.opt.shiftwidth = 4                                   -- Number of spaces for autoindent
vim.opt.shiftround = true                                -- Round indent to multiple of shiftwidth
vim.opt.list = true                                      -- Show whitespace characters
vim.opt.number = true                                    -- Show line numbers
vim.opt.relativenumber = false                           -- Show line numbers
vim.opt.numberwidth = 2                                  -- Width of the line number column
vim.opt.wrap = false                                     -- Disable line wrapping
vim.opt.cursorline = true                                -- Highlight the current line
vim.opt.scrolloff = 8                                    -- Keep 8 lines above and below the cursor
vim.opt.inccommand = "nosplit"                           -- Shows the effects of a command incrementally in the buffer
vim.opt.undodir = undodir                 		 -- Directory for undo files
vim.opt.undofile = true                                  -- Enable persistent undo
vim.opt.completeopt = { "menuone", "popup", "noinsert" } -- Options for completion menu
vim.opt.winborder = "rounded"                            -- Use rounded borders for windows
vim.opt.hlsearch = false                                 -- Disable highlighting of search results
vim.opt.splitright = true

vim.lsp.config("lua_ls", {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = {
        ".luarc.json",
        ".luarc.jsonc",
        ".luacheckrc",
        ".stylua.toml",
        "stylua.toml",
        "selene.toml",
        "selene.yml",
        ".git",
    },
    settings = {
        Lua = {
            runtime = {
                version = "Lua 5.4",
            },
            completion = {
                enable = true,
            },
            diagnostics = {
                enable = true,
                globals = { "vim" },
            },
            workspace = {
                library = { vim.env.VIMRUNTIME },
                checkThirdParty = false,
            },
        },
    },
})

vim.lsp.config("zls", {
    cmd = { "zls" },
    filetypes = { "zig", "zon" },
    root_markers = {
        "build.zig",
        "build.zig.zon",
        ".zig-cache",
        "zig-out",
    },
    settings = {},
})

vim.lsp.config("clangd", {
    cmd = { "clangd" },
    filetypes = { "cpp", "cxx", "c" },
    root_markers = {},
    settings = {},
})

vim.lsp.config("ty", {
    cmd = { "ty", "server" },
    filetypes = { "python" },
    root_markers = {
        "pyproject.toml",
    },
    settings = {
        strict = false,
    },
})

vim.lsp.config("gopls", {
    cmd = { "gopls" },
    filetypes = { "go" },
    root_markers = {},
})

vim.lsp.config("rust-analyzer", {
    cmd = { "rust-analyzer" },
    filetypes = { "rust" },
    root_markers = { "Cargo.toml" },
})

vim.lsp.enable({
    "zls",
    "gopls",
    "rust-analyzer",
    "clangd",
    "lua_ls",
    "ty",
})
vim.diagnostic.config({ virtual_text = true })

vim.pack.add({
    { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("^1") },
    { src = "https://github.com/nvim-mini/mini.pick", version = vim.version.range("^0.17") },
    { src = "https://github.com/rebelot/kanagawa.nvim" },
    { src = "https://github.com/nvim-tree/nvim-web-devicons" },
    { src = "https://github.com/nvim-mini/mini.pairs" },
    { src = "https://github.com/ellisonleao/gruvbox.nvim" }
})

require('blink.cmp').setup({
    fuzzy = { implementation = 'prefer_rust_with_warning' },
    signature = { enabled = true },
    keymap = {
        preset = "default",
        ['<Tab>'] = { "select_next", "fallback" },
        ['<S-Tab>'] = { "select_prev", "fallback" },
    },
    appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "normal",
    },
    completion = {
        list = {
            selection = {
                preselect = false,
                auto_insert = true,
            }
        },
        documentation = {
            auto_show = true,
        },
    },
    cmdline = {
        keymap = {
            preset = 'default',
            ['<CR>'] = { 'accept_and_enter', 'fallback' },
        },
    },
    sources = { default = { "lsp" } }
})

local mini_pick = require("mini.pick")
mini_pick.setup({})

require("mini.pairs").setup({})

local keymap = vim.keymap.set
vim.g.mapleader = " "

keymap("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", { silent = true, noremap = true })
keymap("n", "<leader>f", mini_pick.registry.files, { silent = true, noremap = true })
keymap("n", "<leader>g", mini_pick.registry.grep_live, { silent = true, noremap = true })
keymap("n", "<F2>", vim.lsp.buf.rename, { silent = true, noremap = true })
keymap("n", "<Tab>", vim.lsp.buf.code_action, { silent = true, noremap = true })

local autocmd = vim.api.nvim_create_autocmd

autocmd("BufWritePre", {
    pattern = {
        "*.zig",
        "*.lua",
        "*.go",
        "*.js",
        "*.ts",
        "*.rs",
    },
    callback = function()
        vim.lsp.buf.format()
    end,
})

vim.cmd.colorscheme("gruvbox")
