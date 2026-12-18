CC ?= gcc
PKG_CONFIG ?= pkg-config
TARGET := spm
SOURCES := src/main.c src/backend.c
OBJECTS := $(SOURCES:.c=.o)
CPPFLAGS += -Iinclude -D_GNU_SOURCE
CFLAGS ?= -O2 -Wall -Wextra -Wpedantic
CFLAGS += $(shell $(PKG_CONFIG) --cflags gtk4)
LDLIBS += $(shell $(PKG_CONFIG) --libs gtk4)

.PHONY: all clean check-deps
all: check-deps $(TARGET)

check-deps:
	@$(PKG_CONFIG) --exists gtk4 || (echo "ERROR: GTK 4 development files not found."; echo "Install with: sudo dnf install gtk4-devel pkgconf-pkg-config"; exit 1)

$(TARGET): $(OBJECTS)
	$(CC) $(LDFLAGS) -o $@ $(OBJECTS) $(LDLIBS)

src/%.o: src/%.c include/spm.h
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJECTS) $(TARGET)

install-fedora:
	sudo dnf install gcc make gtk4-devel pkgconf-pkg-config unzip -y
