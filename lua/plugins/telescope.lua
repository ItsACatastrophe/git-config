return {
  {
    'nvim-telescope/telescope.nvim', 
    branch="master",
    dependencies = {
      'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-live-grep-args.nvim', version="^1.0.0" }
    },
      keys = {
        {
          "<C-p>",
          function() require("telescope.builtin").find_files() end,
          desc = "Telescope Find File",
        },
        {
          "<leader>fg",
          function() require('telescope').extensions.live_grep_args.live_grep_args() end,
          desc = "Telescope Live Grep w/ Args"
        }
      },
  },
  {
    'nvim-telescope/telescope-ui-select.nvim',
    config = function()
      local lga_actions = require("telescope-live-grep-args.actions")

      require("telescope").setup {
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown {}
          },
          ["live_grep_args"] = {
            auto_quoting = true, -- enable/disable auto-quoting
            mappings = { -- extend mappings
              i = {
                -- idk what these do lol
                ["<C-k>"] = lga_actions.quote_prompt(),
                ["<C-i>"] = lga_actions.quote_prompt({ postfix = " --iglob " }),
                ["<C-space>"] = lga_actions.to_fuzzy_refine,
              },
            },
          }
        }
      }
      require("telescope").load_extension("ui-select")
      require("telescope").load_extension("live_grep_args")
    end
  },
}
