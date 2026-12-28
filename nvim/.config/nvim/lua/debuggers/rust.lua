local command = vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "bin", "codelldb")

local adapter = {
  type = "server",
  host = "127.0.0.1",
  port = "${port}",
  executable = {
    command = command,
    args = { "--port", "${port}" },
  },
}

return {
  command = command,
  package = "codelldb",
  adapters = {
    codelldb = adapter,
    lldb = adapter, -- the name the vscode extension uses in launch.json
  },
  filetypes = { "rust" },
  configurations = {
    {
      name = "Launch binary",
      type = "codelldb",
      request = "launch",
      program = function()
        local dir = vim.fs.joinpath(vim.fn.getcwd(), "target", "debug") .. "/"
        local path = vim.fn.input({ prompt = "Binary: ", default = dir, completion = "file" })
        return path ~= "" and path ~= dir and path or require("dap").ABORT
      end,
      cwd = "${workspaceFolder}",
    },
  },
}
