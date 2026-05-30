CC = gcc
CFLAGS = -Os

# SRC = tc.c
# OBJ = $(SRC:.c=.o)

# ifdef XDG_BIN_HOME
# 	INSTALLPATH = $$XDG_BIN_HOME
# else
# 	INSTALLPATH = ~/.local/bin
# endif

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
