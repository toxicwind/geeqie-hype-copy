PREFIX ?= $(HOME)/.local
BIN_DIR = $(DESTDIR)$(PREFIX)/bin
DESKTOP_DIR = $(DESTDIR)$(PREFIX)/share/applications
ICON_DIR = $(DESTDIR)$(PREFIX)/share/icons/hicolor/128x128/apps

INSTALL ?= install
RM ?= rm -f

.PHONY: all install uninstall lint

all:
	@echo "Run 'make install' to deploy geeqie-hype-copy"

install:
	$(INSTALL) -d $(BIN_DIR)
	$(INSTALL) -m 755 bin/geeqie-hype-copy $(BIN_DIR)/geeqie-hype-copy
	$(INSTALL) -d $(DESKTOP_DIR)
	$(INSTALL) -m 644 share/applications/geeqie-hype-copy.desktop $(DESKTOP_DIR)/geeqie-hype-copy.desktop
	$(INSTALL) -d $(ICON_DIR)
	$(INSTALL) -m 644 share/icons/hicolor/128x128/apps/hypebrut-copy.png $(ICON_DIR)/hypebrut-copy.png
	@command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database $(DESTDIR)$(PREFIX)/share/applications || true
	@command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q $(DESTDIR)$(PREFIX)/share/icons/hicolor || true

uninstall:
	$(RM) $(BIN_DIR)/geeqie-hype-copy
	$(RM) $(DESKTOP_DIR)/geeqie-hype-copy.desktop
	$(RM) $(ICON_DIR)/hypebrut-copy.png

lint:
	shellcheck bin/geeqie-hype-copy
