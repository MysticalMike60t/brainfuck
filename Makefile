COMPILERS := compilers
SRC       := src
OUT       := out
BUILD_OUT := $(OUT)/build
BIN_OUT   := $(OUT)/dist

CFLAGS ?= -O2

BF       := $(BIN_OUT)/bf
SOURCES  := $(wildcard $(SRC)/*.bf)
C_FILES  := $(patsubst $(SRC)/%.bf,$(BUILD_OUT)/%.c,$(SOURCES))
PROGRAMS := $(patsubst $(SRC)/%.bf,$(BIN_OUT)/%,$(SOURCES))

# Which program "make run" executes
PROG ?= prog

.PHONY: all run clean
.DELETE_ON_ERROR:

all: $(PROGRAMS)

# Build the compiler
$(BF): $(COMPILERS)/bf.asm | $(BIN_OUT)
	nasm -f bin -o $@ $<
	chmod +x $@

# Translate src/foo.bf to build/foo.c
$(C_FILES): $(BUILD_OUT)/%.c: $(SRC)/%.bf $(COMPILERS)/bf2c.sed | $(BUILD_OUT)
	sed -f $(COMPILERS)/bf2c.sed $< > $@

# Compile build/foo.c to dist/foo
$(PROGRAMS): $(BIN_OUT)/%: $(BUILD_OUT)/%.c | $(BIN_OUT)
	$(CC) $(CFLAGS) -o $@ $<

run: $(BIN_OUT)/$(PROG)
	./$<

$(BIN_OUT) $(BUILD_OUT):
	mkdir -p $@

clean: $(OUT)
	rm -rf $(OUT)
