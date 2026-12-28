return {
  -- interpreter that runs debugpy, installed by mason
  command = vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "packages", "debugpy", "venv", "bin", "python"),
  package = "debugpy",
  configurations = {
    {
      type = "python",
      request = "launch",
      name = "Run python file",
      program = "${file}",
      cwd = "${workspaceFolder}",
    },
  },
}
