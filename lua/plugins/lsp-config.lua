return {
  {
    "mason-org/mason.nvim",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      -- To find the name of a LSP you want, use :Mason and look for the name (the grey one is correct).
      ensure_installed = {
        "lua_ls",
        "yamlls",
        "helm_ls",
        "azure_pipelines_ls",
        "terraformls",
        "tflint",
        "basedpyright",
        "golangci_lint_ls", -- installed w/ homebrew on work mac
        -- "csharp_ls", # Problem with NPM being found when installing this one.
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- NOTE: None of the below is necessary apparently. I guess Mason sets it up for me.
--      local lspconfig = require("lspconfig")
--      lspconfig.lua_ls.setup({})
--      lspconfig.azure_pipelines_ls.setup({})
--      lspconfig.yamlls.setup({})
--      lspconfig.helm_ls.setup({
--        settings = {
--          ['helm-ls'] = {
--            yamlls = {
--              path = "yaml-language-server",
--            }
--          }
--        }
--      })
--      lspconfig.terraformls.setup({})
--      lspconfig.tflint.setup({})
--      lspconfig.basedpyright.setup({})

--      vim.lsp.enable("lua_ls")
--      vim.lsp.enable("azure_pipelines_ls")
--      vim.lsp.enable("yamlls")
--      vim.lsp.enable("helm_ls")
--      vim.lsp.enable("terraformls")
--      vim.lsp.enable("tflint")
      vim.lsp.enable("basedpyright")
      vim.lsp.config("azure_pipelines_ls", {})

      vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
      vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
      vim.keymap.set('n', 'gws', vim.lsp.buf.workspace_symbol, {})
      vim.keymap.set('n', 'gca', vim.lsp.buf.code_action, {})
      vim.keymap.set('n', 'gof', vim.diagnostic.open_float, {})

      -- PlantUML Lsp
      local lspconfig = require("lspconfig")
      local configs = require("lspconfig.configs")
      if not configs.plantuml_lsp then
        configs.plantuml_lsp = {
          default_config = {
            cmd = {
              "/Users/catherine/Code/lsps/plantuml-lsp/plantuml-lsp",
              "--stdlib-path=/path/to/plantuml-stdlib",

              --
              -- FOR DIAGNOSTICS (choose up to one of 'jar-path' and 'exec-path' flags):
              --
              -- Running plantuml via a .jar file:
              -- "--jar-path=/path/to/plantuml.jar",
              -- With plantuml executable and available from your PATH there is a simpler method:
              -- "--exec-path=plantuml",
            },
            filetypes = { "plantuml" },
            root_dir = function(fname)
              return lspconfig.util.find_git_ancestor(fname) or lspconfig.util.path.dirname(fname)
            end,
            settings = {},
          }
        }
      end
      lspconfig.plantuml_lsp.setup {}
      
      -- This almost worked. Trying to get this language server to work on Mac.
      -- It got pretty far but was saying it "couildn't start the process 'dotnet' with
      -- working directory. No sucyh file or directory found" which means very little to me.
      -- Maybe I try omnisharp next time. For now, jetbrains rider :(
      -- vim.env.DOTNET_ROOT = "/usr/local/share/dotnet"
      -- vim.lsp.enable('csharp_ls')
      -- vim.lsp.config('csharp_ls', {
      --   cmd = {"/Users/catherine/.dotnet/tools/csharp-ls"}
      -- })
      end
  },
}
