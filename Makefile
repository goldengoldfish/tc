VERSION = 0.0.1

CC = gcc
CFLAGS = -Os

INSTALLPATH = ~/.local/bin

all: ticl

ticl: ticl.c
	$(CC) $(CFLAGS) $^ -o $@

clean:
	rm -f ticl

install: ticl
	mkdir -p $(INSTALLPATH)
	cp -f ticl $(INSTALLPATH)/

uninstall:
	rm -f $(INSTALLPATH)/ticl

.PHONY: clean install uninstall
