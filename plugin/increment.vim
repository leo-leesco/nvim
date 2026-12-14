" make increment/decrement more intuitive on a list: renumber the selected
" lines as one sequence starting from the first number ± [count], stepping
" in the same direction — <C-a>: 1 1 1 -> 2 3 4, 1 2 3 -> 2 3 4;
" <C-x>: 5 5 5 -> 4 3 2. plain per-line behaviour is moved to g<C-A/X>
function! s:Renumber(delta) abort
	let l:pat = '-\?\d\+'
	let l:step = a:delta < 0 ? -1 : 1
	let l:found = 0
	let l:next = 0
	for l:lnum in range(line("'<"), line("'>"))
		let l:line = getline(l:lnum)
		if l:line !~# l:pat
			continue
		endif
		if !l:found
			let l:next = str2nr(matchstr(l:line, l:pat)) + a:delta
			let l:found = 1
		endif
		call setline(l:lnum, substitute(l:line, l:pat, l:next, ''))
		let l:next += l:step
	endfor
endfunction

function! s:HasSpeedDatingMatch() abort
	" Matches common date/time patterns (e.g. YYYY-MM-DD, DD/MM/YYYY, HH:MM)
	let l:date_pat = '\<\d\{4\}[-/]\d\{1,2\}[-/]\d\{1,2\}\>\|\<\d\{1,2\}[-/]\d\{1,2\}[-/]\d\{2,4\}\>\|\<\d\{1,2\}:\d\{2\}\>'
	for l:lnum in range(line("'<"), line("'>"))
		if getline(l:lnum) =~# l:date_pat
			return 1
		endif
	endfor
	return 0
endfunction

function! s:VisualSmartIncrement(delta) abort
	if s:HasSpeedDatingMatch() && exists('*speeddating#incrementvisual')
		call speeddating#incrementvisual(a:delta)
	else
		call s:Renumber(a:delta)
	endif
endfunction

vnoremap <silent> <C-a> :<C-u>call <SID>VisualSmartIncrement(v:count1)<CR>
vnoremap <silent> <C-x> :<C-u>call <SID>VisualSmartIncrement(-v:count1)<CR>
vnoremap g<C-a> <C-a>
vnoremap g<C-x> <C-x>
