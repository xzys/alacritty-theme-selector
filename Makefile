.PHONY: build install

BIN_DIR ?= $(HOME)/.local/bin
ALACRITTY_CONFIG_DIR ?= $(HOME)/.config/alacritty
BASE16_DIR := $(CURDIR)/ext/base16-alacritty/colors

build:
	./process-templates

install:
	install -d "$(BIN_DIR)" "$(ALACRITTY_CONFIG_DIR)"
	ln -sf "$(CURDIR)/alacritty-theme-selector" "$(BIN_DIR)/alacritty-theme-selector"
	@echo "linked alacritty-theme-selector -> $(BIN_DIR)/alacritty-theme-selector"
	@for mode in dark light; do \
		src="$(CURDIR)/alacritty.$$mode.template.toml.example"; \
		dst="$(ALACRITTY_CONFIG_DIR)/alacritty.$$mode.template.toml"; \
		if [ ! -f "$$dst" ]; then \
			sed 's#__BASE16_DIR__#$(BASE16_DIR)#g' "$$src" > "$$dst"; \
			echo "installed $$dst"; \
		else \
			echo "kept existing $$dst"; \
		fi; \
	done
	ln -sf "$(CURDIR)/alacritty-switch" "$(BIN_DIR)/alacritty-switch"
	@echo "linked alacritty-switch -> $(BIN_DIR)/alacritty-switch"
	@echo "install complete — make sure $(BIN_DIR) is in your PATH"
