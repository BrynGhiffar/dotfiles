local root = vim.fs.root(0, { "gradlew", "mvnw", ".git" })
if not root then
  return
end

local workspace = vim.fn.stdpath("data") .. "/jdtls-workspaces/" .. vim.fn.sha256(root)
require("jdtls").start_or_attach({
  cmd = {
    "/opt/homebrew/bin/jdtls",
    "--jvm-arg=-Xmx8g",
    "--jvm-arg=-javaagent:" .. vim.fn.stdpath("data") .. "/lombok/lombok.jar",
    "-data", workspace,
  },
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
