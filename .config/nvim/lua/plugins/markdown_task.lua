-- lua/plugins/markdown_task.lua
return {
  {
    "nvim-lua/plenary.nvim",
    config = function()
      local Path = require("plenary.path")

      local function MoveCheckedToDone()
        local line = vim.api.nvim_get_current_line()
        if not line:match("%- %[x%]") then
          print("Not a completed task")
          return
        end

        -- Remove current line from current buffer
        local row = vim.api.nvim_win_get_cursor(0)[1]
        vim.api.nvim_buf_set_lines(0, row - 1, row, false, {})

        -- Path to done.md relative to your current working directory
        local done_path = Path:new(vim.fn.getcwd(), "4archive", "done.md")

        -- Read done.md lines (or empty table if file doesn't exist)
        local done_lines = {}
        if done_path:exists() then
          done_lines = done_path:readlines()
        else
          print("Warning: done.md does not exist, creating new file.")
        end

        -- Find '# done' heading line index
        local done_heading = "^# done"
        local done_pos
        for i, l in ipairs(done_lines) do
          if l:match(done_heading) then
            done_pos = i
            break
          end
        end

        -- If no '# done' heading, add it at the end
        if not done_pos then
          table.insert(done_lines, "# done")
          done_pos = #done_lines
        end

        -- Insert the checked task line just after '# done' heading
        table.insert(done_lines, done_pos + 1, line)

        -- Write all lines back to done.md
        done_path:write(table.concat(done_lines, "\n"), "w")

        print("Moved checked task to 4archive/done.md under # done")
      end

      vim.keymap.set("n", "<leader>ddd", MoveCheckedToDone, { noremap = true, silent = true })
    end,
  },
}
