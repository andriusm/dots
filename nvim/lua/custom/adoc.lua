vim.api.nvim_create_autocmd("FileType", {
  pattern = "asciidoc",
  callback = function(event)
    vim.keymap.set('n', '<localleader>r', ":!asciidoctor-pdf -r asciidoctor-diagram %<CR>", { buffer = event.buf })
    vim.keymap.set('n', '<localleader>o', function()
      local file = vim.fn.expand("%:t:r") .. ".pdf"
      vim.cmd("!open " .. file)
    end, { buffer = event.buf })

    local template_file = vim.fn.expand("~/.config/nvim/templates/template.adoc")

    if vim.fn.filereadable(template_file) == 1 then
      if vim.fn.line("$") == 1 and vim.fn.getline(1) == "" then
        vim.cmd("0r " .. template_file)
      end
    else
      print("Template file not found!")
    end
  end,
})
