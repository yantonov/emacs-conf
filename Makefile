.PHONY: help help-all check install setup-emacs-link setup-emacs-config install-modes update-modes

.DEFAULT_GOAL := help

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "  install             - install Emacs links, configuration, and used modes"
	@echo ""
	@echo "Run 'make help-all' for the full list."

help-all:
	@echo "Public targets:"
	@echo "  install             - install Emacs links, configuration, and used modes"
	@echo "  check               - check shell script syntax"
	@echo "  setup-emacs-link    - prepare macOS Emacs command links"
	@echo "  setup-emacs-config  - install Emacs configuration links"
	@echo "  install-modes       - install the used Emacs modes"
	@echo "  update-modes        - update used modes and Emacs packages"

check:
	@find bin install -type f -name '*.sh' -exec sh -n {} +
	@echo "Shell syntax checks passed"

setup-emacs-link:
	@sh bin/prepare-emacs.sh

setup-emacs-config:
	@sh bin/install.sh

install: setup-emacs-link setup-emacs-config install-modes

install-modes:
	@sh install/setup.sh

update-modes:
	@sh install/update.sh all
