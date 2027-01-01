<div align="center"><h1>Brainf#ck</h1></div>

## Table of Contents

- [Requirements](#Requirements)
- [Additional Tools](#Additional-Tools)
- [FAQ](#FAQ)

## Requirements

- Compilers (only 1 of them is needed).
  - [yabfc][yabfc] (Recommended)
    - [Valgrind][valgrind][^yabfc-valgrind] (Optional)
  - [elfkickers][elfkickers]

## Additional Tools

- [`bfenc.c`](./bfenc.c) - Text -> Brainfuck encoder.
  - `./bin/bfenc` is generated when running `make`. Run binary with no args (`./bin/bfenc`) to show help.

## FAQ

> Why is it doing nothing after I run a compiled executable?

It is most likely because the program requires input.
Enter your input if you want to, and press `CTRL + D` to continue.

---

Read the [docs](./docs/docs.md) for more information.

[yabfc]: https://github.com/julianneswinoga/yabfc
[yabfc-readme]: https://github.com/julianneswinoga/yabfc/blob/master/README.md
[valgrind]: https://valgrind.org/
[elfkickers]: https://www.muppetlabs.com/~breadbox/software/elfkickers.html

[^yabfc-valgrind]: Stated in the [yabfc README][yabfc-readme] file under the _Testing_ section.
