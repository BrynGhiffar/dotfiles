local root = vim.fs.root(0, { "gradlew", "mvnw", ".git" })
if not root then
  return
end

-- Resolve jdtls across machines: PATH first (pacman's /usr/bin/jdtls on this
-- machine, homebrew on macOS), then mason's install location.
local jdtls_bin = vim.fn.exepath("jdtls")
if jdtls_bin == "" then
  jdtls_bin = vim.fn.stdpath("data") .. "/mason/bin/jdtls"
end
if not vim.uv.fs_stat(jdtls_bin) then
  vim.notify("jdtls not found - run :MasonInstall jdtls", vim.log.levels.ERROR)
  return
end

-- Recent jdtls (1.6x) needs a Java >= 25 runtime to run, which can be newer
-- than the machine's default JDK. Pick the newest suitable JVM when present,
-- otherwise fall back to the default java (e.g. homebrew on macOS).
local server_java
local best = 0
for _, dir in ipairs(vim.fn.glob("/usr/lib/jvm/java-*", false, true) or {}) do
  local v = tonumber(dir:match("/java%-(%d+)%-"))
  if v and v >= 25 and v > best and vim.uv.fs_stat(dir .. "/bin/java") then
    best = v
    server_java = dir .. "/bin/java"
  end
end

local workspace = vim.fn.stdpath("data") .. "/jdtls-workspaces/" .. vim.fn.sha256(root)
local cmd = {
  jdtls_bin,
  "--jvm-arg=-Xmx8g",
  "-data", workspace,
}
if server_java then
  table.insert(cmd, 2, "--java-executable")
  table.insert(cmd, 3, server_java)
end
-- Attach the lombok agent only when the jar is present on this machine
local lombok = vim.fn.stdpath("data") .. "/lombok/lombok.jar"
if vim.uv.fs_stat(lombok) then
  table.insert(cmd, 2, "--jvm-arg=-javaagent:" .. lombok)
end

require("jdtls").start_or_attach({
  cmd = cmd,
  root_dir = root,
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})


vim.keymap.set("n", "<leader>rm", function()
  vim.lsp.buf.code_action({
    context = { only = { "refactor" } },
    filter = function(action)
      return action.title:lower():find("move", 1, true) ~= nil
    end,
  })
end, { buffer = true, desc = "Move Java file or symbol" })
