return {
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot", -- Lazy-load on :Copilot command
    event = "InsertEnter", -- Load when entering insert mode
    config = function()
      require("copilot").setup({
        suggestion = {
          enabled = true, -- Enable suggestion engine
          auto_trigger = false, -- Start with auto-trigger off
          keymap = {
            accept = "<C-l>", -- Accept suggestion with Ctrl+Enter
            next = "<C-n>", -- Next suggestion
            prev = "<C-p>", -- Previous suggestion
            dismiss = "<C-c>", -- Dismiss suggestion
          },
        },
        panel = { enabled = false }, -- Disable panel for minimalism
        auth_strategy = "github", -- Use GitHub authentication
      })

      local suggestions_enabled = false
      function _G.toggle_copilot()
        suggestions_enabled = not suggestions_enabled
        require("copilot.suggestion").toggle_auto_trigger(suggestions_enabled)
        vim.notify("Copilot suggestions " .. (suggestions_enabled and "enabled" or "disabled"))
      end

      -- Keymap to toggle Copilot suggestions
      vim.keymap.set("n", "<leader>ct", _G.toggle_copilot, { desc = "Toggle Copilot Suggestions" })
    end,
  },
}
