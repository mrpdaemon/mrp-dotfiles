" Airline theme matching vscode.nvim, using the colors of its lualine theme.
" refresh() is called by airline on every theme load, so the palette follows
" the current 'background'.
function! airline#themes#vscode#refresh() abort
  if &background ==# 'dark'
    let c = {'bg': '#262626', 'bg2': '#373737', 'fg': '#ffffff',
          \ 'inactive': '#666666',
          \ 'red': '#f44747', 'green': '#4ec9b0', 'blue': '#0a7aca',
          \ 'yellow': '#ffaf00', 'pink': '#ddb6f2'}
    let on_accent = {'normal': c.fg, 'replace': c.bg, 'command': c.bg}
  else
    let c = {'bg': '#f5f5f5', 'bg2': '#e4e4e4', 'fg': '#343434',
          \ 'inactive': '#888888',
          \ 'red': '#ff0000', 'green': '#008000', 'blue': '#007acc',
          \ 'yellow': '#c08000', 'pink': '#ffa3a3'}
    let on_accent = {'normal': c.bg, 'replace': c.fg, 'command': c.fg}
  endif

  let p = {}
  let p.accents = {'red': [c.red, '', '', '']}
  let modes = {
        \ 'normal': [on_accent.normal, c.blue],
        \ 'insert': [c.bg, c.green],
        \ 'visual': [c.bg, c.yellow],
        \ 'replace': [on_accent.replace, c.red],
        \ 'commandline': [on_accent.command, c.pink],
        \ 'terminal': [c.bg, c.green],
        \ }
  for [mode, a] in items(modes)
    let p[mode] = airline#themes#generate_color_map(
          \ [a[0], a[1], '', '', 'bold'],
          \ [a[1], c.bg2, '', ''],
          \ [c.fg, c.bg, '', ''])
  endfor
  let inactive = [c.inactive, c.bg, '', '']
  let p.inactive = airline#themes#generate_color_map(
        \ inactive, inactive, inactive)
  let g:airline#themes#vscode#palette = p
endfunction

call airline#themes#vscode#refresh()
