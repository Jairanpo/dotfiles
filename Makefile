# Run `make <target>` from the repo root after changing a config.
.PHONY: help jetbrains ideavim jetbrains-settings

help:
	@echo "make jetbrains           ideavim + IDE settings (both below)"
	@echo "make ideavim             (re)link ~/.ideavimrc"
	@echo "make jetbrains-settings  apply jetbrains/settings.conf to every IDE"

# Everything JetBrains: run after editing .ideavimrc or settings.conf
jetbrains: ideavim jetbrains-settings

# -R restows: removes stale links, then links again
ideavim:
	stow -R ideavim

jetbrains-settings:
	./apply-jetbrains
