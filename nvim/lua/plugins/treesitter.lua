return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main", -- new default branch; the old master branch is frozen
  lazy = false, -- nvim-treesitter does not support lazy-loading
  build = ":TSUpdate", -- This will run :TSUpdate after installation
  config = function()
    -- Install parsers (no-op when already installed).
    -- Replaces the old ensure_installed from nvim-treesitter.configs.
    require("nvim-treesitter").install({ "nu", "java", "go", "wgsl", "qmljs", "markdown", "markdown_inline", "c", "cpp" })

    -- Enable tree-sitter highlighting (replaces the old highlight module).
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "*",
      callback = function() pcall(vim.treesitter.start) end,
    })
  end,
}
