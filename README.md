<div align="center"><h1>Brainf#ck</h1></div>

## Table of Contents

- [Requirements](#Requirements)
- [Tools](#Tools)
- [FAQ](#FAQ)
- [Docs](#Docs)
  - [ASCII Table](./docs/ascii_table.md)
  - [External Sources](./docs/external_sources.md)

## Requirements

- [elfkickers](https://www.muppetlabs.com/~breadbox/software/elfkickers.html)

## Tools

- [`bfenc.c`](./bfenc.c) - Text -> Brainfuck encoder.
  - `./bin/bfenc` is generated when running `make`. Run binary with no args (`./bin/bfenc`) to show help.

## FAQ

> Why is it doing nothing after I run the executable?

It is most likely because the program requires input.
Enter your input if you want to, and press `CTRL + D` to continue.
