vim.keymap.set('n', '<leader>xz', function()
  local path = vim.fn.fnamemodify(vim.trim(vim.api.nvim_get_current_line()), ':p')

  print(path)

  vim.system({ 'sxiv', path }, { detach = true }, function(r)
    if r.code ~= 0 then
      vim.schedule(function()
        vim.notify(('sxiv exited %d: %s'):format(r.code, r.stderr or ''), vim.log.levels.ERROR)
      end)
    end
  end)
end)
