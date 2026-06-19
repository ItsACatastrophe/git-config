-- Can't tell if this looks good or extremely distracting.
-- If it's too much, I can use inidentmini

-- This thing has completely broken my vim before. That's so lame
-- I think it has to do with the `vim.cmd`. It stops lazy from loading
return {
  "preservim/vim-indent-guides",
  config = function ()
    -- Sets the colors of the indent guides
    -- The even guides are straight up transparent
    vim.cmd([[
      augroup my.group
        autocmd!
        let g:indent_guides_auto_colors = 0
        autocmd ColorScheme * highlight IndentGuidesOdd guibg=#2f3a3f ctermbg=3
      augroup END
    ]])
  end
}
