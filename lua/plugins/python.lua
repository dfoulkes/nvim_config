return {
  {
    "akinsho/toggleterm.nvim",
    optional = true,
    opts = function(_, opts)
      -- Helper function to run commands in terminal
      local function run_cmd(cmd)
        vim.cmd("ToggleTerm direction=horizontal")
        vim.fn.feedkeys(vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, false, true))
        vim.defer_fn(function()
          vim.cmd(string.format('ToggleTermSendCurrentLine "%s"', cmd))
          vim.cmd("startinsert")
        end, 100)
      end

      return opts
    end,
    keys = {
      -- UV commands
      {
        "<leader>pui",
        function()
          vim.ui.input({ prompt = "UV install package: " }, function(input)
            if input then
              vim.cmd("ToggleTerm direction=horizontal")
              vim.defer_fn(function()
                local term = require("toggleterm.terminal").get_all()[1]
                if term then
                  term:send("uv add " .. input)
                end
              end, 100)
            end
          end)
        end,
        desc = "UV: Add package",
      },
      {
        "<leader>pur",
        function()
          vim.ui.input({ prompt = "UV remove package: " }, function(input)
            if input then
              vim.cmd("ToggleTerm direction=horizontal")
              vim.defer_fn(function()
                local term = require("toggleterm.terminal").get_all()[1]
                if term then
                  term:send("uv remove " .. input)
                end
              end, 100)
            end
          end)
        end,
        desc = "UV: Remove package",
      },
      {
        "<leader>pus",
        function()
          vim.cmd("ToggleTerm direction=horizontal")
          vim.defer_fn(function()
            local term = require("toggleterm.terminal").get_all()[1]
            if term then
              term:send("uv sync")
            end
          end, 100)
        end,
        desc = "UV: Sync dependencies",
      },
      {
        "<leader>pul",
        function()
          vim.cmd("ToggleTerm direction=horizontal")
          vim.defer_fn(function()
            local term = require("toggleterm.terminal").get_all()[1]
            if term then
              term:send("uv lock")
            end
          end, 100)
        end,
        desc = "UV: Lock dependencies",
      },
      {
        "<leader>pux",
        function()
          vim.ui.input({ prompt = "UV run command: " }, function(input)
            if input then
              vim.cmd("ToggleTerm direction=horizontal")
              vim.defer_fn(function()
                local term = require("toggleterm.terminal").get_all()[1]
                if term then
                  term:send("uv run " .. input)
                end
              end, 100)
            end
          end)
        end,
        desc = "UV: Run command",
      },

      -- Poetry commands
      {
        "<leader>ppi",
        function()
          vim.ui.input({ prompt = "Poetry add package: " }, function(input)
            if input then
              vim.cmd("ToggleTerm direction=horizontal")
              vim.defer_fn(function()
                local term = require("toggleterm.terminal").get_all()[1]
                if term then
                  term:send("poetry add " .. input)
                end
              end, 100)
            end
          end)
        end,
        desc = "Poetry: Add package",
      },
      {
        "<leader>ppr",
        function()
          vim.ui.input({ prompt = "Poetry remove package: " }, function(input)
            if input then
              vim.cmd("ToggleTerm direction=horizontal")
              vim.defer_fn(function()
                local term = require("toggleterm.terminal").get_all()[1]
                if term then
                  term:send("poetry remove " .. input)
                end
              end, 100)
            end
          end)
        end,
        desc = "Poetry: Remove package",
      },
      {
        "<leader>ppI",
        function()
          vim.cmd("ToggleTerm direction=horizontal")
          vim.defer_fn(function()
            local term = require("toggleterm.terminal").get_all()[1]
            if term then
              term:send("poetry install")
            end
          end, 100)
        end,
        desc = "Poetry: Install dependencies",
      },
      {
        "<leader>ppu",
        function()
          vim.cmd("ToggleTerm direction=horizontal")
          vim.defer_fn(function()
            local term = require("toggleterm.terminal").get_all()[1]
            if term then
              term:send("poetry update")
            end
          end, 100)
        end,
        desc = "Poetry: Update dependencies",
      },
      {
        "<leader>pps",
        function()
          vim.cmd("ToggleTerm direction=horizontal")
          vim.defer_fn(function()
            local term = require("toggleterm.terminal").get_all()[1]
            if term then
              term:send("poetry shell")
            end
          end, 100)
        end,
        desc = "Poetry: Activate shell",
      },
      {
        "<leader>ppx",
        function()
          vim.ui.input({ prompt = "Poetry run command: " }, function(input)
            if input then
              vim.cmd("ToggleTerm direction=horizontal")
              vim.defer_fn(function()
                local term = require("toggleterm.terminal").get_all()[1]
                if term then
                  term:send("poetry run " .. input)
                end
              end, 100)
            end
          end)
        end,
        desc = "Poetry: Run command",
      },
      {
        "<leader>ppl",
        function()
          vim.cmd("ToggleTerm direction=horizontal")
          vim.defer_fn(function()
            local term = require("toggleterm.terminal").get_all()[1]
            if term then
              term:send("poetry show")
            end
          end, 100)
        end,
        desc = "Poetry: Show packages",
      },
    },
  },
}
