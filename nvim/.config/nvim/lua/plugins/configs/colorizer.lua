return {
  "catgoose/nvim-colorizer.lua",
  event = "BufReadPre",
  config = function()
    require("colorizer").setup({
      filetypes = {
        javascriptreact = { parsers = { tailwind = { enabled = true, lsp = true, } }, },
        typescriptreact = { parsers = { tailwind = { enabled = true, lsp = true, } }, },
      },
    })
  end
}
