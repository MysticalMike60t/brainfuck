TOOLS    := tools
SRC      := src
OUT      := out
TOOL_OUT := bin
BIN_OUT  := $(OUT)/dist

CFLAGS ?= -O2
EBFC   ?= ebfc
YABFC  ?= yabfc

BFENC    := $(TOOL_OUT)/bfenc
SOURCES  := $(shell find $(SRC) -type f -name '*.b')
PROGRAMS := $(patsubst $(SRC)/%.b,$(BIN_OUT)/%,$(SOURCES))

# Which program "make run" executes, relative to src/ (e.g. PROG=tests/hello_world)
PROG ?= main

.PHONY: all tools programs bfenc run clean
.DELETE_ON_ERROR:

all: tools programs

tools: $(BFENC)
programs: $(PROGRAMS)

bfenc: $(BFENC)

# Build the text encoder
$(BFENC): $(TOOLS)/bfenc.c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -Wall -Wextra -o $@ $<

# Compile src/path/foo.b to out/dist/path/foo
$(PROGRAMS): $(BIN_OUT)/%: $(SRC)/%.b
	@mkdir -p $(@D)
	[ -n "$$(which $(EBFC))" ] && $(EBFC) -x -o $@ $<
	#[ -n "$$(which $(YABFC))" ] && $(YABFC) -o $@ $<

run: $(BIN_OUT)/$(PROG)
	./$<

clean:
	rm -rf $(OUT)
	rm -rf $(TOOL_OUT)
