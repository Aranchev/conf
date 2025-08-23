return {
  "epwalsh/obsidian.nvim",
  lazy = false,
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
  },
  opts = {
    workspaces = {
      {
        name = "myvault",
        path = "/mnt/c/Users/Emi Nikolova/My Drive/My folder/Obsidian",
      },
    },
    debug = true,
    daily_notes = {
      folder = "",
      date_format = "%Y-%m-%d",
      template = "daily.md",
    },
    templates = {
      subdir = "templates",
      date_format = "%Y-%m-%d",
      time_format = "%H:%M",
    },
    follow_url_func = function(url)
      if vim.fn.has("win32") == 1 then
        -- Native Windows Neovim
        vim.fn.jobstart({ "cmd.exe", "/C", "start", "", url }, { detach = true })
      elseif vim.fn.has("mac") == 1 then
        -- MacOS
        vim.fn.jobstart({ "open", url }, { detach = true })
      elseif vim.fn.has("unix") == 1 then
        -- Linux or WSL
        if os.getenv("WSL_DISTRO_NAME") then
          -- WSL: Use Windows cmd.exe to open URL in Windows Chrome
          vim.fn.jobstart({ "cmd.exe", "/c", "start", url }, { detach = true })
        else
          -- Real Linux: open google-chrome
          vim.fn.jobstart({ "google-chrome", url }, { detach = true })
        end
      else
        print("Cannot open URL: Unsupported system")
      end
    end,
  },
  config = function(_, opts)
    require("obsidian").setup(opts)
  end,
}
