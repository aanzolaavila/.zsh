function load_treble() {
	export PNPM_HOME="/Users/aanzolaavila/Library/pnpm"
	path=("${PNPM_HOME}" $path)

	export NVM_DIR="$HOME/.nvm"
	[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh" # This loads nvm
	[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

	path=("$HOME/.zsh/work/treble/scripts" $path)
}

load_treble
