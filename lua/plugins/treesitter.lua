-- Treesitter was abandoned lol. Probably just add a new syntax entry like plantuml.
-- I think I would need to install some of these parsers myself (e.g. dockerfile)
return { -- nvim 0.12.x setup. Use :h nvim-treesitter-commands for installing stuff and also https://github.com/nvim-treesitter/nvim-treesitter#adding-custom-languages
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  --tag = "v0.10.0",
  lazy = false,
  build = ':TSUpdate',
  --init = function()
  --  -- TODO: Migrate Wanna to use .sql... don't think .psql is a legit thing
  --  vim.treesitter.language.register('sql', 'psql')
  --end,
  opts = {
    ensure_installed = { "dockerfile", "helm", "yaml", "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "python", "json" },
  }

  --config = function(_, opts)
  --  --require('nvim-treesitter').install {
  --  --  'bash',
  --  --  'c',
  --  --  'diff',
  --  --  'html',
  --  --  'lua',
  --  --  'luadoc',
  --  --  'markdown',
  --  --  'markdown_inline',
  --  --  'php',
  --  --  'graphql',
  --  --  'query',
  --  --  'vim',
  --  --  'vimdoc',
  --  --  'terraform',
  --  --  'json',
  --  --  'yaml',
  --  --  'sql',
  --  --  'regex',
  --  --  'blade',
  --  --  'javascript',
  --  --  'jsx',
  --  --  'typescript',
  --  --  'tsx',
  --  --}

  --  vim.api.nvim_create_autocmd('FileType', {
  --    callback = function()
  --      -- Errors for filetypes with no parser
  --      pcall(vim.treesitter.start)
  --    end,
  --  })
  --end,
}
--return {}
--return { -- nvim 0.11.x setup
--    "nvim-treesitter/nvim-treesitter",
--    --branch = 'master', -- new nvim version prompted a rewrite. main is the newer branch for 0.12. master is for 0.11
--    branch = 'main',
--    lazy = false,
--    build = ":TSUpdate", 
--    opts = {
--      ensure_installed = { "dockerfile", "helm", "yaml", "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "python", "json" },
--      sync_installs = false,
--      auto_install = true,
--      highlight = { enable = true },
--    }
--    --config = function ()
--    --    local config = require("nvim-treesitter.configs")
--    --    -- Note to future self, you can't put these in the usual `opts` key because
--    --    -- those are only passed to the main module. These are passed to `.configs`
--    --    config.setup({
--    --        -- A list of parser names, or "all" (the listed parsers MUST always be installed)
--    --        --ensure_installed = { "dockerfile", "helm", "yaml", "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "python", "json" },
--    --        --ensure_installed = { "dockerfile", "helm", "yaml", "c", "vim", "vimdoc", "query", "python", "json" },
--
--    --        -- Install parsers synchronously (only applied to `ensure_installed`)
--    --        sync_install = false,
--
--    --        -- Automatically install missing parsers when entering buffer
--    --        -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
--    --        auto_install = true,
--
--    --        highlight = { enable = true },
--
--    --        --indent = { enabled = true },
--    --    })
--    --end
--}
