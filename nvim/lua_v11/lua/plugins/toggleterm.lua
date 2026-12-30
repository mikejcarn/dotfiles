return {
  "akinsho/toggleterm.nvim", 
  version = "v2.*",
  config = function()
    require('toggleterm').setup({
      size = 20,
      open_mapping = [[:]],
      hide_numbers = true,
      shade_filetypes = {},
      shade_terminals = true,
      shading_factor = 1,
      start_in_insert = true,
      insert_mappings = false,
      persist_size = true,
      close_on_exit = true,
      shell = vim.o.shell,
      direction = "float", -- "vertical", "float", "horizontal", "tab"
      float_opts = {
        border = "single", -- "single", "double", "shadow", "curved"
        winblend = 12,
        width = 1000,
        height = 1000,
      },
      highlights = {
        FloatBorder = {
          guifg = "#B8C1EB",
          guibg = "none",
        },
      },
    })

    -- Mappings
    function _G.set_terminal_keymaps()
      local opts = { noremap = true }
      -- vim.api.nvim_buf_set_keymap(0, "t", "<ESC>", [[<C-\><C-n>]], opts)
      vim.api.nvim_buf_set_keymap(0, "t", "<C-h>", [[<C-\><C-n><C-W>h]], opts)
      vim.api.nvim_buf_set_keymap(0, "t", "<C-j>", [[<C-\><C-n><C-W>j]], opts)
      vim.api.nvim_buf_set_keymap(0, "t", "<C-k>", [[<C-\><C-n><C-W>k]], opts)
      vim.api.nvim_buf_set_keymap(0, "t", "<C-l>", [[<C-\><C-n><C-W>l]], opts)
    end

    vim.api.nvim_create_autocmd("TermOpen", {
      group = vim.api.nvim_create_augroup("user_term_keymaps", { clear = true }),
      pattern = "term://*",
      callback = set_terminal_keymaps,
    })

    -- Terminal Apps >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

    local Terminal = require("toggleterm.terminal").Terminal
    local lazygit = Terminal:new({ cmd = "lazygit", hidden = true })
    local ranger = Terminal:new({ cmd = "ranger", hidden = true })

    -- lazygit ------------------------------------------------

    function _LAZYGIT_TOGGLE()
      lazygit:toggle()
    end

    vim.keymap.set("n", "sg", "<cmd>lua _LAZYGIT_TOGGLE()<CR>", { noremap = true, silent = true })
    pcall(
      vim.cmd,
      [[
      call arpeggio#map('n','','0','sg','<cmd>lua _LAZYGIT_TOGGLE()<CR>')
      call arpeggio#map('n','','0','gs','<cmd>lua _LAZYGIT_TOGGLE()<CR>')
      ]]
    )

    -- ranger -------------------------------------------------

    function _RANGER_TOGGLE()
      ranger:toggle()
    end

    vim.keymap.set("n", "sr", "<cmd>lua _RANGER_TOGGLE()<CR>", { noremap = true, silent = true })
    pcall(
      vim.cmd,
      [[
      call arpeggio#map('n','','0','sr','<cmd>lua _RANGER_TOGGLE()<CR>')
      call arpeggio#map('n','','0','rs','<cmd>lua _RANGER_TOGGLE()<CR>')
      ]]
    )
  end
}
