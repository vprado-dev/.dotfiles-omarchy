.PHONY: install
install: packages zsh git

.PHONY: packages
packages:
	./.scripts/install-packages

.PHONY: zsh
zsh:
	stow --no-folding -t ~ zsh uwsm
	[ "$$(getent passwd "$$USER" | cut -d: -f7)" = /usr/bin/zsh ] || chsh -s /usr/bin/zsh

.PHONY: git
git:
	@if [ -f ~/.config/git/config ] && [ ! -L ~/.config/git/config ]; then \
		mv ~/.config/git/config ~/.config/git/config.omarchy.bak; \
		echo "Backed up Omarchy git config to ~/.config/git/config.omarchy.bak"; \
	fi
	stow --no-folding -t ~ git
