# ==========================
# Configurable parameters
# ==========================

# Compiler and tools (can be overridden from environment or command line)
CC      ?= cc
LD      ?= $(CC)
AR      ?= ar
CFLAGS  ?= -O2 -Wall -Wextra
LDFLAGS ?=

# Optional sysroot
# If SYSROOT=/path/to/sysroot, add --sysroot=...
ifeq ($(SYSROOT),)
  SYSROOT_CFLAGS  :=
  SYSROOT_LDFLAGS :=
else
  SYSROOT_CFLAGS  := --sysroot=$(SYSROOT)
  SYSROOT_LDFLAGS := --sysroot=$(SYSROOT)
endif

# Directories (can be overridden)
OUTDIR  ?= out
BUILDDIR ?= build

# Target names
TARGET  := $(OUTDIR)/init
SRC     := main.c
OBJ     := $(BUILDDIR)/main.o

# ==========================
# Build rules
# ==========================

.PHONY: all clean dirs

all: dirs $(TARGET)

dirs:
	mkdir -p $(OUTDIR) $(BUILDDIR)

$(TARGET): $(OBJ)
	$(CC) $(LDFLAGS) $(SYSROOT_LDFLAGS) -o $@ $^

$(BUILDDIR)/%.o: %.c
	$(CC) $(CFLAGS) $(SYSROOT_CFLAGS) -c $< -o $@

clean:
	rm -rf $(OUTDIR) $(BUILDDIR)
