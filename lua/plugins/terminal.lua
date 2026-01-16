return {
  {
    "akinsho/toggleterm.nvim",
    lazy = false, -- Load on startup to ensure terminal opens
    config = function()
      require("toggleterm").setup({
        -- VS Code-style terminal configuration
        size = function(term)
          if term.direction == "horizontal" then
            return vim.o.lines * 0.166
          elseif term.direction == "vertical" then
            return vim.o.columns * 0.4
          end
        end,
        open_mapping = [[<c-`>]], -- VS Code style keybinding
        hide_numbers = true,
        shade_terminals = false,
        start_in_insert = true,
        insert_mappings = true,
        terminal_mappings = true,
        persist_size = true,
        persist_mode = true,
        direction = "horizontal", -- Default to bottom terminal
        close_on_exit = true,
        -- add --login so ~/.zprofile is loaded
        -- https://vi.stackexchange.com/questions/16019/neovim-terminal-not-reading-bash-profile/16021#16021
        shell = "zsh --login",
        float_opts = {
          border = "curved",
          winblend = 0,
        },
      })

      -- Easy escape from terminal mode
      vim.keymap.set("t", "<C-x>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
      vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], { desc = "Go to left window" })
      vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], { desc = "Go to lower window" })
      vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], { desc = "Go to upper window" })
      vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], { desc = "Go to right window" })

      -- Auto-open terminal on startup
      vim.api.nvim_create_autocmd("VimEnter", {
        callback = function()
          -- Small delay to ensure UI is ready
          vim.defer_fn(function()
            vim.cmd("ToggleTerm")
          end, 100)
        end,
      })

      -- Toggle terminal size between 1/6th and 1/3rd
      _G.terminal_size_large = false
      _G.toggle_terminal_size = function()
        _G.terminal_size_large = not _G.terminal_size_large
        local size = _G.terminal_size_large and math.floor(vim.o.lines * 0.33) or math.floor(vim.o.lines * 0.166)
        
        -- Get the terminal window and resize it
        for _, win in pairs(vim.api.nvim_list_wins()) do
          local buf = vim.api.nvim_win_get_buf(win)
          local ft = vim.api.nvim_buf_get_option(buf, "filetype")
          if ft == "toggleterm" then
            vim.api.nvim_win_set_height(win, size)
          end
        end
      end

      vim.keymap.set("n", "<leader>sz", _G.toggle_terminal_size, { desc = "Toggle terminal size" })
    end,
    keys = {
      { [[<C-`>]], "<cmd>ToggleTerm<cr>", desc = "Toggle terminal", mode = { "n", "t" } },
      { "<leader>st", "<cmd>ToggleTerm<cr>", desc = "Toggle terminal" },
      { "<leader>sf", "<cmd>ToggleTerm direction=float<cr>", desc = "Terminal (float)" },
      { "<leader>sh", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Terminal (horizontal)" },
      { "<leader>sv", "<cmd>ToggleTerm direction=vertical<cr>", desc = "Terminal (vertical)" },
      { "<leader>s1", "<Cmd>1ToggleTerm<cr>", desc = "Terminal #1" },
      { "<leader>s2", "<Cmd>2ToggleTerm<cr>", desc = "Terminal #2" },
      { "<leader>s3", "<Cmd>3ToggleTerm<cr>", desc = "Terminal #3" },
    },
  },
}
