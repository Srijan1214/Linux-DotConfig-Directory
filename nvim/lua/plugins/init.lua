-- ~/.config/nvim/lua/plugins/init.lua
-- Lazy.nvim requires this file to return a Lua table.
-- List all the plugins to download and the configurations for them.

return {
  -- This is where you will list your plugins (plugin "specs").
  
  -- Example of a plugin specification:
  "tpope/vim-surround",
  
  -- Treesitter for syntax highlighting and more
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    -- Load Treesitter immediately on Neovim startup.
    lazy = false,
    priority = 100,
    config = function()
      require("nvim-treesitter.configs").setup({
        -- Enable syntax highlighting
        highlight = {
          enable = true,
        },
        -- Enable indentation (optional, but recommended)
        indent = {
          enable = true,
        },
        -- Automatically install missing parsers when a buffer is opened.
        auto_install = true,
        
        -- Specify languages you want to ensure are installed immediately (e.g., C, Lua, Python)
        ensure_installed = {
          "c",
          "lua",
          "vim",
          "vimdoc",
          "javascript",
          "typescript",
          "html",
          "css",
          "python",
          "json",
          "yaml",
          "bash",
        },
      })
    end,
  },
  -- Neovim file explorer
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- Required for file icons
      "MunifTanjim/nui.nvim", -- Required dependency
    },
    config = function()
      require("neo-tree").setup({
        -- Configuration options here.
        -- For example, setting the window position or auto-open behavior.
        window = {
            position = "left", -- Default is left, but you can specify explicitly
        },
        filesystem = {
            -- You can configure features like filtering hidden files here
            follow_current_file = {
                enabled = true,
                close_open_tree = true,
            },
        },
        git_status = {
            -- Git status configuration
        },
        default_component_configs = {
            git_status = {
                -- Show Git signs in the tree
                symbols = {
                    modified = "",
                    added = "",
                    deleted = "",
                    untracked = "",
                },
            },
        },
        close_if_last_window = true,
      })
    end,
  },

  -- File icons (dependency for neo-tree and other plugins)
  "nvim-tree/nvim-web-devicons",
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8", -- Ensure you are using a stable version
    dependencies = {
      -- Required dependency for Telescope
      "nvim-lua/plenary.nvim", 
    },
    config = function()
      -- Load Telescope
      require("telescope").setup({
        -- Add Telescope configuration options here if needed
      })
  
      -- Optional: Set up keymaps for common Telescope commands
      local builtin = require("telescope.builtin")
      
      -- Find files (Ctrl+P or Command+P equivalent)
      vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = "Fuzzy find files" })
      -- Live Grep (search for text in files)
      vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = "Fuzzy search text" })
      -- Search open buffers
      vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = "Find open buffers" })
      -- Search help tags
      vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = "Find help tags" })
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Ensure icons are available
    config = function()
      require('lualine').setup({
        options = {
          icons_enabled = true,
          -- You can choose a different theme, like 'auto', 'vscode', or 'molokai'
          theme = 'auto', 
        },
        sections = {
          -- Define what appears in the status line (optional)
          lualine_a = {'mode'},
          lualine_b = {'branch', 'diff', 'diagnostics'},
          lualine_c = {'filename'},
          lualine_x = {'filetype'},
          lualine_y = {'progress'},
          lualine_z = {'location'}
        },
      })
    end,
  },
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require('gitsigns').setup({
        -- You can customize the symbols displayed here
        signs = {
          add = { text = '+' },
          change = { text = '~' },
          delete = { text = '_' },
          topdelete = { text = '‾' },
          changedelete = { text = '~' },
        },
        on_attach = function(bufnr)
          -- Optional: Setup keybindings for Gitsigns actions (e.g., previewing diffs)
        end
      })
    end,
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy", -- Load this plugin when Neovim is idle
    -- Which-key relies on 'timeout' and 'timeoutlen' options
    init = function()
      vim.o.timeout = true
      vim.o.timeoutlen = 300 -- Time (in ms) to wait before displaying Which-key
    end,
    config = function()
      require('which-key').setup({
        -- Configuration options here (e.g., customizing the popup appearance)
      })
    end,
  },
  -- Autocompletion Core
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter", -- Load only when entering insert mode
    dependencies = {
      -- LSP completion source
      "hrsh7th/cmp-nvim-lsp",
      -- Buffer completion source
      "hrsh7th/cmp-buffer",
      -- Path completion source
      "hrsh7th/cmp-path",
      -- Snippet engine
      "L3MON4D3/LuaSnip",
      -- Snippet completion source for nvim-cmp
      "saadparwaiz1/cmp_luasnip",
      -- Optional: A collection of common snippets for LuaSnip
      "rafamadriz/friendly-snippets",
      -- Optional: Icons for completion menu (requires nvim-web-devicons)
      "onsails/lspkind-nvim",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")
      local lspkind = require("lspkind") -- Only if you installed lspkind-nvim

      -- Set Neovim's completion options
      vim.opt.completeopt = { "menu", "menuone", "noselect" }

      -- Load friendly-snippets
      require("luasnip.loaders.from_vscode").lazy_load()

      cmp.setup({
        -- Configure snippet expansion for nvim-cmp
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body) -- For `luasnip` users.
          end,
        },
        -- Customize the completion window appearance
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        -- Formatting of completion items with icons
        formatting = {
          format = lspkind.cmp_format({
            -- Options for lspkind
            mode = 'symbol', -- show only symbol annotations
            maxwidth = 50, -- prevent completion popup from growing too wide
            -- The `menu` option displays the source name (e.g., "[LSP]")
            menu = {
              buffer = "[Buffer]",
              nvim_lsp = "[LSP]",
              luasnip = "[Snippet]",
              path = "[Path]",
            },
          }),
        },
        -- Key mappings for completion
        mapping = cmp.mapping.preset.insert({
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(), -- Manually trigger completion
          ['<C-e>'] = cmp.mapping.abort(),         -- Abort completion
          ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item
          -- Optional: Tab for navigation and snippet expansion
          ['<Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }), -- i = insert mode, s = select mode
          ['<S-Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        -- Sources for completion
        sources = cmp.config.sources({
          { name = 'nvim_lsp' }, -- Language Server Protocol (LSP)
          { name = 'luasnip' },  -- Snippets
          { name = 'buffer' },   -- Words in current buffer
          { name = 'path' },     -- File paths
        }),
      })

      -- Optional: Setup for command line completion (e.g., in cmdline mode)
      cmp.setup.cmdline('/', {
        sources = cmp.config.sources({
          { name = 'buffer' }
        })
      })

      cmp.setup.cmdline(':', {
        sources = cmp.config.sources({
          { name = 'path' },
          { name = 'cmdline' }
        })
      })
    end,
  },

  -- ===============================
  -- LSP (Language Server Protocol) Setup
  -- Essential for intelligent autocompletion, diagnostics, go-to-definition, etc.
  -- ===============================

  -- 1. Mason: Manages and installs LSP servers, formatters, linters
  {
    "williamboman/mason.nvim",
    cmd = "Mason", -- Define command to open Mason UI
    config = function()
      require("mason").setup({
        -- You can configure where Mason installs things, etc.
      })
    end,
  },

  -- 2. Mason-LSPconfig: Integrates Mason with nvim-lspconfig
  -- This tells Mason to automatically set up language servers once installed.
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      "williamboman/mason.nvim", -- Make sure Mason is loaded first
      "neovim/nvim-lspconfig",    -- Make sure lspconfig is loaded
    },
    opts = {
      -- List of language servers to install automatically the first time
      -- You can add more here for other languages (e.g., "lua_ls", "typescriptls", "rust_analyzer")
      ensure_installed = {
        "pyright", -- Python LSP (Microsoft)
        -- "lua_ls",  -- Lua LSP for Neovim config
        "jsonls",
        "html",
        "cssls",
        "jdtls",     -- Java Language Server
        "gradle_ls", -- Gradle Language Server
      },
    },
    config = function(_, opts)
      require("mason-lspconfig").setup(opts)
    end,
  },

  -- 3. nvim-lspconfig: Configurations for Neovim's built-in LSP client
  -- This is where you configure how Neovim interacts with each LSP server.
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      -- Required for nvim-cmp to get LSP capabilities
      "hrsh7th/cmp-nvim-lsp",
      -- Optional: For icons in LSP completion/diagnostics (ensure nvim-web-devicons is also installed)
      "onsails/lspkind-nvim",
    },
    config = function()
      local lspconfig = require("lspconfig")
      local cmp_nvim_lsp = require("cmp_nvim_lsp")
      local on_attach = function(client, bufnr)
        -- Enable completion capabilities for nvim-cmp
        client.on_attach(client, bufnr)

        -- Recommended: set up keymaps for LSP features on buffer attach
        local buf_set_option = vim.api.nvim_buf_set_option
        local buf_set_keymap = vim.api.nvim_buf_set_keymap
        local opts = { noremap = true, silent = true }

        -- Code actions (e.g., fix errors, refactor)
        buf_set_keymap(bufnr, 'n', '<leader>ca', '<cmd>vim.lsp.buf.code_action()<CR>', opts)
        -- Go to definition
        buf_set_keymap(bufnr, 'n', 'gd', '<cmd>vim.lsp.buf.definition()<CR>', opts)
        -- Hover information
        buf_set_keymap(bufnr, 'n', 'K', '<cmd>vim.lsp.buf.hover()<CR>', opts)
        -- Go to implementation
        buf_set_keymap(bufnr, 'n', 'gi', '<cmd>vim.lsp.buf.implementation()<CR>', opts)
        -- Go to references
        buf_set_keymap(bufnr, 'n', 'gr', '<cmd>vim.lsp.buf.references()<CR>', opts)
        -- Rename symbol
        buf_set_keymap(bufnr, 'n', '<leader>rn', '<cmd>vim.lsp.buf.rename()<CR>', opts)
        -- See diagnostics for current line
        buf_set_keymap(bufnr, 'n', '<leader>d', '<cmd>vim.diagnostic.open_float()<CR>', opts)
        -- Go to next diagnostic
        buf_set_keymap(bufnr, 'n', ']d', '<cmd>vim.diagnostic.goto_next()<CR>', opts)
        -- Go to previous diagnostic
        buf_set_keymap(bufnr, 'n', '[d', '<cmd>vim.diagnostic.goto_prev()<CR>', opts)
        -- Format document on save (optional, can be done with null-ls/conform instead)
        -- if client.supports_method("textDocument/formatting") then
        --   vim.api.nvim_create_autocmd("BufWritePre", {
        --     group = vim.api.nvim_create_augroup("LspFormatting", {}),
        --     buffer = bufnr,
        --     callback = function()
        --       vim.lsp.buf.format({ bufnr = bufnr })
        --     end,
        --   })
        -- end
      end

      -- This table holds the common capabilities that nvim-cmp adds to Neovim's LSP client.
      -- It's crucial for the LSP server to understand what features nvim-cmp enables.
      local capabilities = cmp_nvim_lsp.default_capabilities(vim.lsp.protocol.make_client_capabilities())

      -- ===================================
      -- LSP Server Specific Configurations
      -- ===================================

      -- Python (Pyright LSP)
      lspconfig.pyright.setup({
        on_attach = on_attach,
        capabilities = capabilities,
        -- Optional: specific settings for Pyright
        settings = {
          python = {
            analysis = {
              -- You can customize pyright behavior here
              autoImportCompletions = true,
              typeCheckingMode = "basic",
            },
          },
        },
      })

      -- Lua (lua_ls for Neovim config files)
    --   lspconfig.lua_ls.setup({
    --     on_attach = on_attach, -- Use the shared on_attach function
    --     capabilities = capabilities,
    --     settings = {
    --       Lua = {
    --         runtime = {
    --           -- Tell the language server which version of Lua you're using (most likely LuaJIT in the case of Neovim)
    --           version = 'LuaJIT',
    --         },
    --         diagnostics = {
    --           -- Get the language server to recognize the 'vim' global
    --           globals = { 'vim' },
    --         },
    --         workspace = {
    --           -- Make the server aware of Neovim runtime files
    --           -- This is a common place to cause issues if paths are too broad or recursive.
    --           -- Ensure this path is correct for your Neovim installation.
    --           library = vim.api.nvim_get_runtime_file("", true), -- A common and safe way
    --           -- Alternative if the above doesn't fully work for your setup:
    --           -- library = {
    --           --   vim.fn.expand("$VIMRUNTIME/lua"),
    --           --   vim.fn.expand("$VIMRUNTIME/lua/vim/lsp"),
    --           --   -- You can also add paths to your config (e.g., ~/.config/nvim/lua) if needed,
    --           --   -- but be careful not to include the whole ~/.config/nvim/ if it's large.
    --           -- },
    --         },
    --         -- Don't autocomplete standard library items if you don't want them
    --         -- completion = {
    --         --   callSnippet = "Replace"
    --         -- },
    --       },
    --     },
    -- })

      -- Java (jdtls)
      -- This configuration is more complex due to JVM setup and project management.
      -- Adjust cmd based on your system and project needs.
      -- local jdtls_path = vim.fn.stdpath "data" .. "/mason/bin/jdtls" -- Mason install location
      -- local jdtls_jar = vim.fn.glob(vim.fn.stdpath("data") .. "/mason/packages/jdtls/plugins/org.eclipse.equinox.launcher_1.7.0.v20250331-1702.jar")
      local jdtls_jar = "/home/srija/.local/share/nvim/mason/packages/jdtls/plugins/org.eclipse.equinox.launcher_1.7.0.v20250331-1702.jar"

      local java21_executable = "/usr/lib/jvm/java-21-openjdk-arm64/bin/java"
      local java_config = {
        on_attach = on_attach,
        capabilities = capabilities,
        cmd = {
          java21_executable,
          '-Declipse.application=org.eclipse.jdt.ls.core.id1',
          '-Dosgi.bundles.defaultStartLevel=4',
          '-Declipse.product=org.eclipse.jdt.ls.core.product',
          '-Dlog.protocol=true',
          '-Dlog.level=ALL',
          '-Xmx1G', -- Adjust this for more/less memory
          '--add-modules=ALL-SYSTEM',
          '--add-opens', 'java.base/java.util=ALL-UNNAMED',
          '--add-opens', 'java.base/java.lang=ALL-UNNAMED',
          '-jar', jdtls_jar, -- Path to the jdtls jar installed by Mason
          -- If you have a custom JDTLS setup, adjust this.
          -- If Mason installs a launcher script, you might use:
          -- vim.fn.stdpath "data" .. "/mason/bin/jdtls",
          '-configuration', vim.fn.stdpath('data') .. '/mason/share/jdtls/config_linux', -- Or config_mac/config_win
          '-data', vim.fn.stdpath('data') .. '/jdtls-workspace-data', -- Workspace data for JDTLS
        },
        env = {
          JAVA_HOME = "/usr/lib/jvm/java-21-openjdk-arm64",
        },
        root_dir = lspconfig.util.root_pattern("pom.xml", "build.gradle", ".git", "mvnw", "gradlew"),
        settings = {
          java = {
            configuration = {
              runtimes = {
                {
                  name = "JavaSE-21", -- Standard name for JDK 21
                  path = "/usr/lib/jvm/java-21-openjdk-arm64", -- Replace with actual path to your JDK 21 home
                  -- Example for SDKMAN!: path = os.getenv("HOME") .. "/.sdkman/candidates/java/21.0.1-tem"
                },
                {
                  name = "JavaSE-17", -- Standard name for JDK 17
                  path = "/usr/lib/jvm/java-17-openjdk-arm64", -- Replace with actual path to your JDK 17 home
                  -- Example for SDKMAN!: path = os.getenv("HOME") .. "/.sdkman/candidates/java/17.0.8-tem"
                }
              }
            },
            -- Specific Java LSP settings
            completion = {
              favoriteStaticMembers = {
                "org.hamcrest.MatcherAssert.assertThat",
                "org.hamcrest.Matchers.*",
                "org.mockito.Mockito.*",
                "org.mockito.ArgumentMatchers.*",
                "org.mockito.BDDMockito.*",
                "org.junit.jupiter.api.Assertions.*",
                "java.util.Objects.requireNonNull",
                "java.util.Objects.requireNonNullElse",
                "java.util.concurrent.CompletableFuture.supplyAsync",
                "java.util.concurrent.CompletableFuture.runAsync",
                "java.util.concurrent.Executors.newCachedThreadPool",
              },
              -- You can add more settings here
            },
            -- Ensure JDTLS uses the correct JDK version
            -- If you have multiple JDKs, set java.home or java.configuration.runtimes
            -- home = "/usr/lib/jvm/java-21-openjdk-arm64", -- Example: set your JDK path here
          },
        },
        -- This setup is for debugging; useful if things don't work.
        -- If you enable this, you will see server output in `:LspInfo`
        -- on_init = function(client)
        --   client.notify("workspace/didChangeConfiguration", { settings = client.config.settings })
        --   return true
        -- end,
        -- capabilities = {
        --   workspace = {
        --     didChangeConfiguration = true
        --   }
        -- }
      }
      lspconfig.jdtls.setup(java_config)

      -- Gradle (.gradle files)
      lspconfig.gradle_ls.setup({
        on_attach = on_attach,
        capabilities = capabilities,
        -- Optional: Specific settings for Gradle LSP
        settings = {
          gradle = {
            -- Example: set Java home for Gradle projects if needed
            -- java = {
            --   home = "/usr/lib/jvm/java-17-openjdk",
            -- },
          },
        },
      })

      -- Other common LSP servers (uncomment and configure as needed)
      -- lspconfig.jsonls.setup({
      --   on_attach = on_attach,
      --   capabilities = capabilities,
      -- })
      -- lspconfig.html.setup({
      --   on_attach = on_attach,
      --   capabilities = capabilities,
      -- })
      -- lspconfig.cssls.setup({
      --   on_attach = on_attach,
      --   capabilities = capabilities,
      -- })
      -- lspconfig.tsserver.setup({ -- For JavaScript/TypeScript
      --   on_attach = on_attach,
      --   capabilities = capabilities,
      -- })
      -- lspconfig.rust_analyzer.setup({ -- For Rust
      --   on_attach = on_attach,
      --   capabilities = capabilities,
      --   settings = { -- Example Rust Analyzer settings
      --     ["rust-analyzer"] = {
      --       check = {
      --         command = "clippy",
      --       },
      --     },
      --   },
      -- })
    end,
  },

  -- ===============================
  -- Autocompletion (nvim-cmp) Setup
  -- ===============================

  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter", -- Load only when entering insert mode
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",    -- LSP completion source
      "hrsh7th/cmp-buffer",      -- Buffer completion source
      "hrsh7th/cmp-path",        -- Path completion source
      "L3MON4D3/LuaSnip",        -- Snippet engine
      "saadparwaiz1/cmp_luasnip",-- Snippet completion source for nvim-cmp
      "rafamadriz/friendly-snippets", -- Optional: Common snippets for LuaSnip
      "onsails/lspkind-nvim",    -- Optional: Icons for completion menu
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")
      local lspkind = require("lspkind")

      vim.opt.completeopt = { "menu", "menuone", "noselect" }

      -- Load friendly-snippets (and any other VS Code-style snippets)
      require("luasnip.loaders.from_vscode").lazy_load()

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        formatting = {
          format = lspkind.cmp_format({
            mode = 'symbol',
            maxwidth = 50,
            menu = {
              buffer = "[Buffer]",
              nvim_lsp = "[LSP]",
              luasnip = "[Snippet]",
              path = "[Path]",
              -- Add other sources if you use them (e.g., cmdline, nvim_lua)
            },
          }),
        },
        mapping = cmp.mapping.preset.insert({
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<C-e>'] = cmp.mapping.abort(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }),
          -- Tab for navigation and snippet expansion
          ['<Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ['<S-Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },  -- Primary source: Language Server Protocol
          { name = 'luasnip' },   -- Snippets
          { name = 'buffer' },    -- Words in current buffer
          { name = 'path' },      -- File paths
        }),
      })

      -- Optional: Autocompletion for command line mode (e.g., when typing ':')
      cmp.setup.cmdline('/', {
        sources = cmp.config.sources({
          { name = 'buffer' }
        })
      })

      cmp.setup.cmdline(':', {
        sources = cmp.config.sources({
          { name = 'path' },
          { name = 'cmdline' }
        })
      })
    end,
  },
}
