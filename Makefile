.PHONY: help help-all check check-shell-syntax install setup-emacs-link setup-emacs-config install-modes update-modes

.DEFAULT_GOAL := help

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "  check               - run available validation commands"
	@echo "  install             - install Emacs links, configuration, and used modes"
	@echo ""
	@echo "Run 'make help-all' for the full list."

help-all:
	@echo "Public targets:"
	@echo "  check               - run available validation commands"
	@echo "  install             - install Emacs links, configuration, and used modes"
	@echo "  setup-emacs-link    - prepare macOS Emacs command links"
	@echo "  setup-emacs-config  - install Emacs configuration links"
	@echo "  install-modes       - install the used Emacs modes"
	@echo "  update-modes        - update used modes and Emacs packages"
	@echo ""
	@echo "Internal targets (typically called via check):"
	@echo "  check-shell-syntax  - check shell script syntax"

check: check-shell-syntax
	@echo "ALL CHECKS PASSED"

check-shell-syntax:
	@find bin install -type f -name '*.sh' -exec sh -n {} +

setup-emacs-link:
	@sh bin/prepare-emacs.sh

setup-emacs-config:
	@sh bin/install.sh

install: setup-emacs-link setup-emacs-config install-modes

install-modes:
	@sh install/setup.sh

update-modes:
	@sh install/update.sh all
