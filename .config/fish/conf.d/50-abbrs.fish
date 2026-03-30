if not status is-interactive
	exit
end

abbr -a -- sudo doas
abbr -a -- ll ls -lah
abbr -a -- gs git status
abbr -a -- gc git commit
abbr -a -- gp git push
abbr -a -- grs git reset --soft HEAD~
abbr -a -- grh git reset --hard HEAD~
abbr -a -- grm git reset --mixed HEAD~
abbr -a --set-cursor=! -- ga git add !.
abbr -a --set-cursor=! -- gca git commit --amend --no-edit! -n
abbr -a --set-cursor=! -- gcf git commit --fixup HEAD~! -n
abbr -a --set-cursor=! -- gcm git commit -m \"!\" -n
abbr -a --set-cursor=! -- 4DIRS for\ dir\ in\ \*/\ncd\ \$dir\n!\ncd\ ..\nend

function git-log-colored
	git log \
		--graph \
		--date=short \
		--pretty=format:'%C(red)%h %C(bold blue)%ad%Creset %C(green)%an%Creset: %s%C(bold cyan)%d%n'
end

abbr -a gl  git-log-colored
abbr -a glf git-log-colored --name-status
abbr -a glb git-log-colored --branches
abbr -a glfb git-log-colored --name-status --branches

function git-branches-by-date
	git for-each-ref \
		--sort='-authordate' \
		--format='%(authordate)%09%(objectname:short)%09%(refname)' \
		refs/heads \
	| sed -e 's-refs/heads/--'
end

abbr -a gb git-branches-by-date

function git-gone
	git fetch --all --prune

	git branch -vv \
	| awk '/: gone]/{print $1}' \
	| xargs -r git branch -D
end

abbr -a gg git-gone

