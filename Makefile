COMPILERS := compilers
TOOLS     := tools
SRC       := src
OUT       := out
TOOL_OUT  := bin
BUILD_OUT := $(OUT)/build
BIN_OUT   := $(OUT)/dist

CFLAGS ?= -O2

BF       := $(TOOL_OUT)/bf
BFENC    := $(TOOL_OUT)/bfenc
SOURCES  := $(shell find $(SRC) -type f -name '*.bf')
C_FILES  := $(patsubst $(SRC)/%.bf,$(BUILD_OUT)/%.c,$(SOURCES))
PROGRAMS := $(patsubst $(SRC)/%.bf,$(BIN_OUT)/%,$(SOURCES))

# Which program "make run" executes, relative to src/ (e.g. PROG=tests/hello_world)
PROG ?= main

.PHONY: all tools programs bf bfenc run clean
.DELETE_ON_ERROR:

all: tools programs

tools: $(BF) $(BFENC)
programs: $(PROGRAMS)

bf: $(BF)
bfenc: $(BFENC)

# Build the compiler
$(BF): $(COMPILERS)/bf.asm
	@mkdir -p $(@D)
	nasm -f bin -o $@ $<
	chmod +x $@

# Build the text encoder
$(BFENC): $(TOOLS)/bfenc.c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -Wall -Wextra -o $@ $<

# Translate src/path/foo.bf to out/build/path/foo.c
# Sources with no Brainfuck commands become a program that does nothing
$(C_FILES): $(BUILD_OUT)/%.c: $(SRC)/%.bf $(COMPILERS)/bf2c.sed
	@mkdir -p $(@D)
	sed -f $(COMPILERS)/bf2c.sed $< > $@
	@grep -q '[][<>+.,-]' $< || echo 'int main(void) { return 0; }' > $@

# Compile out/build/path/foo.c to out/dist/path/foo
$(PROGRAMS): $(BIN_OUT)/%: $(BUILD_OUT)/%.c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -o $@ $<

run: $(BIN_OUT)/$(PROG)
	./$<

clean:
	rm -rf $(OUT)
	rm -rf $(TOOL_OUT)
