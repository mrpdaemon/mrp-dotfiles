-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
vim.g.mapleader = ","
vim.g.maplocalleader = "\\"

vim.opt.guicursor = ""                -- turn off skinny gui cursor
vim.opt.mouse = ""                    -- no mouse support

vim.opt.scrolloff = 5                 -- Keep 5 lines above/below when scrolling
vim.opt.number = true                 -- Show numbers
vim.opt.cursorline = true             -- Highlight the cursor line
vim.opt.colorcolumn = "80"            -- Color the 80th column

-- Formatting options
vim.opt.autoindent = true             -- automatically indent
vim.opt.wrap = false                  -- wrap long lines
vim.opt.expandtab = true              -- use spaces not TABs
vim.opt.shiftwidth = 3                -- 3 spaces per indent
vim.opt.tabstop = 3                   -- indent every 3 columns
vim.opt.softtabstop = 3               -- let backspace delete indents
vim.opt.smarttab = true               -- Let TAB/BSpace insert/delete spaces
vim.opt.list = true                   -- show tab / trail chars
vim.opt.listchars = {
  tab = '   ',
  trail = '·',
  extends = '»',
  nbsp = '␣',
}

-- Light/dark follows the terminal: Nvim sets 'background' from the terminal's
-- color (OSC 11) and updates it live on theme-change notifications (DEC mode
-- 2031). Never set 'background' here, that disables the auto-detection.

-- A 'background' change reloads the colorscheme, which wipes custom
-- highlights, so they're applied from a ColorScheme autocmd.
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.cmd([[highlight Type cterm=bold gui=bold]])
    vim.cmd([[highlight Function ctermfg=NONE guifg=NONE cterm=NONE gui=NONE]])
    vim.cmd([[highlight ModeMsg ctermfg=NONE guifg=NONE cterm=NONE gui=NONE]])
    vim.cmd([[highlight Conditional cterm=bold gui=bold]])
    vim.cmd([[highlight Statement cterm=bold gui=bold]])
    vim.cmd([[highlight Include cterm=bold gui=bold]])
    vim.cmd([[highlight Boolean cterm=bold gui=bold]])
    vim.cmd([[highlight Identifier cterm=bold gui=bold]])
    vim.cmd([[highlight Macro cterm=bold gui=bold]])
    vim.cmd([[highlight PreProc cterm=bold gui=bold]])
    -- vscode's dark cursorline/colorcolumn (#222222) is darker than Ghostty's
    -- #232627 background, so lift them slightly above it.
    if vim.o.background == "dark" then
      for _, group in ipairs({ "CursorLine", "ColorColumn", "CursorColumn" }) do
        vim.api.nvim_set_hl(0, group, { bg = "#2e3133" })
      end
    end
  end,
})

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    {
      "Mofiqul/vscode.nvim",
      lazy = false,
      priority = 1000, -- make sure to load this before all the other start plugins
      config = function()
        -- Don't set `style`: vscode.nvim then sets 'background' itself,
        -- which disables the terminal light/dark detection. Transparent keeps
        -- Ghostty's background.
        require("vscode").setup({ transparent = true })
        vim.cmd([[colorscheme vscode]])
      end,
    },
    {
      "nvim-tree/nvim-web-devicons",
      opts = {
      }
    },
    { "myusuf3/numbers.vim",
      config = function()
      end,
    },
    { "easymotion/vim-easymotion",
      config = function()
      end,
    },
    { "vim-airline/vim-airline",
      dependencies = {
        "vim-airline/vim-airline-themes",
      },
      init = function()
        vim.g.airline_extensions_whitespace_enabled = 0 -- Disable whitespace warnings
        vim.g.airline_extensions_tagbar_enabled = 0     -- Disable tagbar integration
        vim.g.airline_section_y = ""                    -- Don't want encoding info
        vim.g.airline_theme = "vscode"                  -- autoload/airline/themes/vscode.vim
      end,
    },
    { "bling/vim-bufferline",
      dependencies = {
        "vim-airline/vim-airline",
      },
      init = function()
        vim.g.bufferline_echo = 0         -- Don't echo buffer name to command bar
        vim.g.bufferline_rotate = 1       -- Rotate buffers
        vim.g.bufferline_fixed_index = -1 -- Fix current buffer to last position
      end,
    },
    { "tpope/vim-fugitive",
       lazy = false,
       keys = {
         { "<leader>gv",
           function()
              vim.cmd("Gvdiffsplit " .. (vim.g.mrp_diff_base or "HEAD"))
           end,
           desc = "Git vertical split vs diff base" },
       },
      config = function()
      end,
    },
    { "airblade/vim-gitgutter",
       lazy = false,
       keys = {
         { "<leader>gb",
           function()
              local current = vim.g.mrp_diff_base or "HEAD"
              local base = vim.fn.input("Diff base: ", current)
              if base == "" then return end
              vim.g.mrp_diff_base = base
              vim.g.gitgutter_diff_base = base
              vim.cmd("GitGutterAll")
           end,
           desc = "Set git diff base" },
         { "<leader>gm",
           function()
              local base = vim.env.MRP_MAIN_BRANCH_NAME
              if base == nil or base == "" then base = "master" end
              vim.g.mrp_diff_base = base
              vim.g.gitgutter_diff_base = base
              vim.cmd("GitGutterAll")
           end,
           desc = "Set diff base to main branch" },
         { "<leader>gc",
           function()
              vim.g.mrp_diff_base = "HEAD"
              vim.g.gitgutter_diff_base = ""
              vim.cmd("GitGutterAll")
           end,
           desc = "Reset diff base to HEAD" },
       },
      config = function()
      end,
    },
    { "rking/ag.vim",
       keys = {
         { "<leader>a", "<cmd>Ag<cr>", desc = "Silver searcher" },
       },
      config = function()
      end,
    },
    { "majutsushi/tagbar",
       keys = {
         { "<leader>t", "<cmd>TagbarToggle<cr>", desc = "Tagbar" },
       },
      init = function()
        vim.g.tagbar_autoclose = 1         -- close when tag is selected
        vim.g.tagbar_autofocus = 1         -- focus when tagbar is opened
        vim.g.tagbar_width = 60            -- larger tagbar
      end,
    },
    { "rhysd/vim-clang-format",
      ft = { "c", "cpp", "objc" },
      init = function()
        vim.g.clang_format_detect_style_file = 1  -- detect .clang-format files
      end,
    },
    { "google/vim-jsonnet",
      ft = { "jsonnet" },
      init = function()
        vim.g.jsonnet_format_on_save = 0
      end,
    },
    {
      "nvim-telescope/telescope.nvim",
      version = "*",
      keys = {
         { "<leader>f", "<cmd>Telescope find_files<cr>", desc = "Telescope find files" },
         { "<leader>p", "<cmd>Telescope buffers sort_mru=true ignore_current_buffer=true<cr>", desc = "Telescope buffers" },
         { "<leader>gr", "<cmd>Telescope live_grep<cr>", desc = "Telescope live grep" },
         { "<leader>b", "<cmd>Telescope file_browser<cr>", function() require("telescope").load_extension "file_browser" end, desc = "Telescope file browser" },
         { "<leader>bf", "<cmd>Telescope file_browser path=%:p:h select_buffer=true<cr>", function() require("telescope").load_extension "file_browser" end, desc = "Telescope file browser" },
      },
      dependencies = {
        "nvim-lua/plenary.nvim",
        {
           "nvim-telescope/telescope-fzf-native.nvim",
           build = "make"
        },
        "nvim-telescope/telescope-file-browser.nvim",
      },
      config = function()
        local telescope = require("telescope")
        telescope.setup({
            defaults = {
                layout_config = {
                    horizontal = { preview_cutoff = 130 },
                },
            },
            pickers = {
                live_grep = {
                    file_ignore_patterns = { 'node_modules', '.git', '.venv' },
                    additional_args = function(_)
                        return { "--hidden" }
                    end
                },
                find_files = {
                    file_ignore_patterns = { 'node_modules', '.git', '.venv' },
                    hidden = true
                }

            },
            extensions = {
                file_browser = {
                    layout_config = {
                        horizontal = { preview_cutoff = 130 },
                    },
                },
            },
        })
    end,
    },
    {
      "nvim-telescope/telescope-file-browser.nvim",
      lazy = true,
    },
    {
       "neovim/nvim-lspconfig",
    },
    {
      "saghen/blink.cmp",
      dependencies = { "rafamadriz/friendly-snippets" },
      version = "1.*",
      opts = {
        -- Keep blink's default checks, but skip markdown (too noisy).
        enabled = function()
          return vim.bo.filetype ~= "markdown"
            and vim.bo.buftype ~= "prompt"
            and vim.b.completion ~= false
        end,
        keymap = { preset = "super-tab" },
        appearance = {
          nerd_font_variant = "mono",
        },
        completion = { documentation = { auto_show = false } },
        sources = {
          default = { "lsp", "path", "snippets", "buffer" },
        },
        fuzzy = { implementation = "prefer_rust_with_warning" },
      },
      opts_extend = { "sources.default" },
    },
    {
       "nvim-treesitter/nvim-treesitter",
       branch = 'master',
       lazy = false,
       build = ":TSUpdate",
       config = function()
          local configs = require("nvim-treesitter.configs")
          configs.setup({
              ensure_installed = { "bash", "c", "cpp", "dockerfile",
                  "git_config", "git_rebase", "gitcommit", "gitignore", "go",
                  "javascript", "json", "jsonnet", "lua", "make",
                  "markdown", "markdown_inline", "proto", "rust", "starlark",
                  "tmux", "typescript", "vim", "vimdoc"},
              auto_install = true,
              indent = {
                enable = true,
                -- Treesitter indent misindents while typing incomplete
                -- C/C++ (unclosed braces break the parse); cindent
                -- handles these languages better.
                disable = { "c", "cpp" },
              },
              highlight = {
                enable = true,
                additional_vim_regex_highlighting = false,
                disable = { "markdown", "markdown_inline" },
              },
          })
          -- nvim-treesitter's markdown injections.scm uses a custom
          -- #set-lang-from-info-string! directive that's incompatible with
          -- nvim 0.10+'s iter_matches API (passes a TSNode[] where a TSNode
          -- is expected), which throws "attempt to call method 'range' (a
          -- nil value)" on fenced code blocks. Replace it with a plain
          -- @injection.language capture.
          vim.treesitter.query.set("markdown", "injections", [[
(fenced_code_block
  (info_string (language) @injection.language)
  (code_fence_content) @injection.content)

((html_block) @injection.content
  (#set! injection.language "html")
  (#set! injection.combined)
  (#set! injection.include-children))

((minus_metadata) @injection.content
  (#set! injection.language "yaml")
  (#offset! @injection.content 1 0 -1 0)
  (#set! injection.include-children))

((plus_metadata) @injection.content
  (#set! injection.language "toml")
  (#offset! @injection.content 1 0 -1 0)
  (#set! injection.include-children))

([(inline) (pipe_table_cell)] @injection.content
  (#set! injection.language "markdown_inline"))
]])
       end
    },
    {
      "shortcuts/no-neck-pain.nvim",
      version = "*",
      keys = {
        { "<leader>cc", "<cmd>NoNeckPain<cr>", desc = "Toggle no-neck-pain" },
      },
      opts = {
        -- Window width, so 80 text columns plus the number and sign columns.
        width = 86,
      },
    },
    {
      "jakewvincent/mkdnflow.nvim",
      ft = { "markdown" },
      opts = {
        mappings = {
          -- Continue lists on <CR> in insert mode (plain newline elsewhere).
          MkdnNewListItem = { "i", "<CR>" },
          -- Defaults clash with global <leader>f/p/n/d/a maps; move under <leader>m.
          MkdnFoldSection = { "n", "<leader>mf" },
          MkdnUnfoldSection = { "n", "<leader>mF" },
          MkdnCreateLinkFromClipboard = { { "n", "v" }, "<leader>ml" },
          MkdnUpdateNumbering = { "n", "<leader>mn" },
          MkdnTableDeleteRow = { "n", "<leader>mdr" },
          MkdnTableDeleteCol = { "n", "<leader>mdc" },
          MkdnTableAlignLeft = { "n", "<leader>mal" },
          MkdnTableAlignRight = { "n", "<leader>mar" },
          MkdnTableAlignCenter = { "n", "<leader>mac" },
          MkdnTableAlignDefault = { "n", "<leader>max" },
        },
      },
    },
    {
      "iamcco/markdown-preview.nvim",
      cmd = { "MarkdownPreview", "MarkdownPreviewStop", "MarkdownPreviewToggle" },
      ft = { "markdown" },
      -- Downloads the prebuilt server binary for the plugin's version.
      build = "cd app && ./install.sh",
      keys = {
        { "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", ft = "markdown", desc = "Markdown preview" },
      },
      init = function()
        vim.g.mkdp_filetypes = { "markdown" }
        -- The plugin opens the browser itself (open on macOS, xdg-open on Linux),
        -- except in a toolbox, which has no browser: open the URL on the host.
        local in_toolbox = vim.uv.fs_stat("/run/.toolboxenv") ~= nil
        if in_toolbox and vim.fn.executable("flatpak-spawn") == 1 then
          vim.cmd([[
            function! MkdpOpenOnHost(url) abort
              call jobstart(['flatpak-spawn', '--host', 'xdg-open', a:url], {'detach': v:true})
            endfunction
          ]])
          vim.g.mkdp_browserfunc = "MkdpOpenOnHost"
        end
      end,
    },
  },
  -- automatically check for plugin updates
  checker = { enabled = true },
})

vim.keymap.set('n', '<leader>l', '<cmd>Lazy<CR>', { silent = true })
vim.keymap.set('n', '<leader>tw', '<cmd>set tw=80<CR>', { silent = true, desc = "Set textwidth=80" })
vim.keymap.set('n', '<leader>n', '<cmd>NumbersOnOff<CR>', { silent = true, desc = "Toggle relative numbers (numbers.vim)" })

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp" },
  callback = function()
    -- Buffer-local normal mode mapping: <Leader>cf triggers :ClangFormat
    vim.api.nvim_buf_set_keymap(0, "n", "<Leader>cf", ":<C-u>ClangFormat<CR>",
                                { noremap = true, silent = true })
    -- Buffer-local visual mode mapping: <Leader>cf triggers :ClangFormat
    vim.api.nvim_buf_set_keymap(0, "v", "<Leader>cf", ":ClangFormat<CR>",
                                { noremap = true, silent = true })
    -- Enable auto-formatting on save
    vim.cmd("ClangFormatAutoEnable")

    -- Enable LSP via clangd
    vim.lsp.enable('clangd')
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
    -- Indent wrapped list items to the text after the bullet (formatlistpat).
    vim.opt_local.breakindentopt = "list:-1"
    -- Move by screen line, but keep counts (5j) moving by real lines.
    vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { buffer = true, expr = true, silent = true })
    vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { buffer = true, expr = true, silent = true })
  end,
})

-- Diagnostics
vim.diagnostic.config({ virtual_text = true })
vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = "Show diagnostics in float" })

-- Easy window movements with CTRL+hjkl
vim.keymap.set('n', '<C-J>', '<C-W>j', { silent = true })
vim.keymap.set('n', '<C-K>', '<C-W>k', { silent = true })
vim.keymap.set('n', '<C-L>', '<C-W>l', { silent = true })
vim.keymap.set('n', '<C-H>', '<C-W>h', { silent = true })

-- Git diff workflow on top of fugitive: <leader>gd, <CR> in qf, <leader>q.
-- Implementation lives in lua/mrp/gitdiff.lua.
require("mrp.gitdiff").setup()
