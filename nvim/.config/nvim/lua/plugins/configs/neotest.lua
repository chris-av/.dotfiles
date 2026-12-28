return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/nvim-nio",
    "nvim-lua/plenary.nvim",
    "antoinemadec/FixCursorHold.nvim",
    "nvim-treesitter/nvim-treesitter",

    -- adapters
    "nvim-neotest/neotest-jest",
    "nvim-neotest/neotest-python",
    "lawrence-laz/neotest-zig",
  },

  config = function()
    local neotest = require("neotest")
    neotest.setup({
      adapters = {
        require('neotest-jest')({
          jest_test_discovery = false,
        }),
        require("neotest-python"),
        require("neotest-zig"),
      },
    })

    local currfile = function() return vim.fn.expand("%:p") end

    local debug_nearest = function()
      local opts = { strategy = "dap" }
      if vim.bo.filetype:find("^javascript") or vim.bo.filetype:find("^typescript") then
        opts.extra_args = { "--runInBand" } -- keep jest in a single process
      end
      neotest.run.run(opts)
    end

    vim.keymap.set("n", "<leader>tt", function() neotest.run.run(currfile()) end, { desc = "Neotest - run current file" })
    vim.keymap.set("n", "<leader>dt", debug_nearest, { desc = "Neotest - debug nearest test" })
    vim.keymap.set("n", "<leader>tl", neotest.summary.toggle, { desc = "Neotest - run current file" })
    vim.keymap.set("n", "<leader>to", neotest.output_panel.toggle, { desc = "Neotest - show output panel" })
    vim.keymap.set("n", "<leader>ta", neotest.run.attach, { desc = "Neotest - attach" })
    vim.keymap.set("n", "<leader>tw", function() neotest.watch.toggle(currfile()) end, { desc = "Neotest - attach" })

  end
}
