require "nvchad.autocmds"

-- nvim-treesitter (main branch) installs parsers through its install() API.
-- Needs the `tree-sitter` CLI and a C compiler (see install.sh).
vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    vim.schedule(function()
      local ok, ts = pcall(require, "nvim-treesitter")
      if ok and ts.install then
        ts.install { "vim", "lua", "vimdoc", "html", "css", "java" }
      end
    end)
  end,
})
