VERSION = 1.0.0

CC = gcc
CFLAGS = -Os

INSTALLPATH = ~/.local/bin

all: tc

tc: tc.c
	$(CC) $(CFLAGS) $^ -o $@

clean:
	rm -f tc

install: tc
	mkdir -p $(INSTALLPATH)
	cp -f tc $(INSTALLPATH)/

uninstall:
	rm -f $(INSTALLPATH)/tc

.PHONY: clean install uninstall
