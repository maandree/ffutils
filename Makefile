.POSIX:

CONFIGFILE = config.mk
include $(CONFIGFILE)

BIN =\
	ffextract-audio\
	ffextract-frame\
	ffget-audio-extension\
	ffuse-frame

MAN1 = $(BIN:=.1)

all:

install:
	mkdir -p -- "$(DESTDIR)$(PREFIX)/bin"
	mkdir -p -- "$(DESTDIR)$(MANPREFIX)/man1"
	cp -- $(BIN) "$(DESTDIR)$(PREFIX)/bin/"
	cp -- $(MAN1) "$(DESTDIR)$(MANPREFIX)/man1/"

uninstall:
	-cd -- "$(DESTDIR)$(PREFIX)/bin/" && rm -f -- $(BIN)
	-cd -- "$(DESTDIR)$(MANPREFIX)/man1/" && rm -f -- $(MAN1)

clean:

.PHONY: all install uninstall clean
