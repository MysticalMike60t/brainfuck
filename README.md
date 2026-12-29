<div align="center"><h1>Brainf#ck</h1></div>

## TOC

- [Notes](#Notes)
- [Online Resources](#Online-Resources)
- [Compilers](#Compilers)
- [Tools](#Tools)
- [Docs](#Docs)

## Notes

- The current `Makefile` build config has worked for me so far, but I included other options in the `compilers/` folder if needed and/or wanted.

## Online Resources

- [Online Interpreter](https://brainfuck.net/)

## Compilers

- [`obfc.c`](https://gist.github.com/roachhd/dce54bec8ba55fb17d3a/#user-content-brainfuck-to-c-interpretor)
- [`bf.asm`](https://www.muppetlabs.com/~breadbox/software/tiny/bf.asm.txt)
- [`b2fc.sed`](./compilers/bf2c.sed)

You can fetch any of these compilers from `http://brainfuck.cadenf.com/compilers/FILE_NAME`.

For Example:

```sh
curl -fLO https://brainfuck.cadenf.com/compilers/bf2c.sed
```

The domain + path links to the raw folder in the GitHub repository.

## Tools

- [`bfenc.c`](./bfenc.c) - Text -> Brainfuck encoder.
  - `./bin/bfenc` is generated when running `make`. Run binary with no args (`./bin/bfenc`) to show help.

## Docs

- [ASCII Table](./docs/ASCII_TABLE.md)
