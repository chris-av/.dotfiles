return {
  "R-nvim/R.nvim",
  lazy = false,
  config = function()
    require("r").setup({
      R_args = { "--quiet", "--no-save" },
      hook = {
        on_filetype = function()
          -- This function will be called at the FileType event
          -- of files supported by R.nvim. This is an
          -- opportunity to create mappings local to buffers.
          if vim.o.syntax ~= "rbrowser" then
            local function map(mode, lhs, rhs, desc)
              vim.keymap.set(mode, lhs, rhs, { buffer = true, desc = desc })
            end
            map("n", "<Enter>", "<Plug>RDSendLine", "R - Send current line to console" )
            map("v", "<Enter>", "<Plug>RSendSelection", "R - Send current selection to console")
            map("n", "<leader>p", "<Plug>RViewDF", "R - open dataframe under cursor with dv")

            map("i", "<M-P>", "<Plug>RInsertPipe", "R - insert pipe operator")
            map("i", "<M-=>", "<Plug>RInsertAssignm", "R - insert assignment operator")
          end

        end
      },
      -- min_editor_width = 72,
      rconsole_width = 120,
      disable_cmds = {
        "RCustomStart",
        "RSPlot",
        "RSaveClose",
      },
      auto_start = vim.env.R_AUTOSTART and "on startup" or "no", -- no
      objbr_auto_start = true,
      objbr_place = "BOTTOM",
      pipe_version = "magrittr",
      view_df = {
        open_app = "tmux new-window vd",
        n_lines = 0,
      },
    })
  end
}
