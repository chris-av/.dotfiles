local mason_bin = vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "bin")
local command = vim.fs.joinpath(mason_bin, "js-debug-adapter")

local skip_files = { "<node_internals>/**", "**/node_modules/**" }

-- js-debug handles node and browsers. It opens a child session for every
-- target, using the "pwa-" types.
local adapter = {
  type = "server",
  host = "127.0.0.1",
  port = "${port}",
  executable = {
    command = command,
    args = { "${port}", "127.0.0.1" },
  },
}

-- launch.json files usually say "node" or "chrome", js-debug wants the "pwa-" name
local function alias(target)
  return function(callback, config)
    config.type = target
    callback(adapter)
  end
end

local function prompt_url()
  local url = vim.fn.input({ prompt = "URL: ", default = "http://localhost:3000" })
  return url ~= "" and url or require("dap").ABORT
end

local function is_node(proc)
  local exe = vim.uv.fs_readlink("/proc/" .. proc.pid .. "/exe")
  if exe then
    return vim.fs.basename(exe) == "node"
  end
  -- no /proc (mac), use the command name
  return vim.fs.basename(proc.name:match("^%S+") or "") == "node"
end

-- js-debug ignores `processId` outside of vscode, so open the inspector of the
-- picked process and return its port. The process does not need `--inspect`.
local function pick_inspector_port()
  local dap = require("dap")
  -- only offer node processes, SIGUSR1 kills programs that don't handle it
  local pid = require("dap.utils").pick_process({ filter = is_node, prompt = "Select node process: " })
  if pid == dap.ABORT then
    return dap.ABORT
  end
  local args = vim.fn.system({ "ps", "-o", "args=", "-p", tostring(pid) })
  local value = args:match("%-%-inspect[%w%-]*=(%S+)") or ""
  vim.uv.kill(pid, "sigusr1")
  return tonumber(value:match("^%d+$") or value:match(":(%d+)$")) or 9229
end

local attach_to_process = {
  name = "Attach to process",
  type = "pwa-node",
  request = "attach",
  address = "127.0.0.1",
  port = pick_inspector_port,
  cwd = "${workspaceFolder}",
  sourceMaps = true,
  skipFiles = skip_files,
}

local configurations = {
  {
    -- node runs typescript directly, but not jsx/tsx
    name = "Launch current file",
    type = "pwa-node",
    request = "launch",
    program = "${file}",
    cwd = "${workspaceFolder}",
    console = "integratedTerminal",
    sourceMaps = true,
    skipFiles = skip_files,
  },
  attach_to_process,
  {
    name = "Attach to port 9229 (node --inspect)",
    type = "pwa-node",
    request = "attach",
    address = "127.0.0.1",
    port = 9229,
    cwd = "${workspaceFolder}",
    sourceMaps = true,
    skipFiles = skip_files,
  },
  {
    name = "Launch Chrome",
    type = "pwa-chrome",
    request = "launch",
    url = prompt_url,
    webRoot = "${workspaceFolder}",
    sourceMaps = true,
    skipFiles = skip_files,
  },
}

return {
  command = command,
  package = "js-debug-adapter",
  adapters = {
    ["pwa-node"] = adapter,
    ["pwa-chrome"] = adapter,
    node = alias("pwa-node"),
    chrome = alias("pwa-chrome"),
  },
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  configurations = configurations,
  runners = {
    attachGeneric = function() require("dap").run(attach_to_process) end,
  },
}
