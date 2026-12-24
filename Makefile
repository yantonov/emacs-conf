.PHONY: help help-all check setup-emacs-link setup-emacs-config

.DEFAULT_GOAL := help

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "  check               - check shell script syntax"
	@echo "  setup-emacs-link    - prepare macOS Emacs command links"
	@echo "  setup-emacs-config  - install Emacs configuration links"
	@echo ""
	@echo "Run 'make help-all' for the full list."

help-all:
	@echo "Public targets:"
	@echo "  check               - check shell script syntax"
	@echo "  setup-emacs-link    - prepare macOS Emacs command links"
	@echo "  setup-emacs-config  - install Emacs configuration links"

check:
	@sh -n bin/prepare-emacs.sh bin/install.sh
	@echo "Shell syntax checks passed"

setup-emacs-link:
	@sh bin/prepare-emacs.sh

setup-emacs-config:
	@sh bin/install.sh
