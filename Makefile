PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
MANDIR ?= $(PREFIX)/share/man
COMPDIR ?= /usr/share/bash-completion/completions

INSTALL ?= install
GZIP ?= gzip

all:
	@echo "Nothing to build. Use: make install"

install:
	$(INSTALL) -Dm0755 lsn $(DESTDIR)$(BINDIR)/lsn
	$(INSTALL) -Dm0644 lsn.1 $(DESTDIR)$(MANDIR)/man1/lsn.1
	# Compress man page when installing to live system
	if [ -z "$(DESTDIR)" ]; then $(GZIP) -f -n $(MANDIR)/man1/lsn.1; fi
	# Bash completion (system-wide)
	$(INSTALL) -Dm0644 completions/lsn.bash $(DESTDIR)$(COMPDIR)/lsn

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/lsn
	rm -f $(DESTDIR)$(MANDIR)/man1/lsn.1 $(DESTDIR)$(MANDIR)/man1/lsn.1.gz
	rm -f $(DESTDIR)$(COMPDIR)/lsn

.PHONY: all install uninstall

