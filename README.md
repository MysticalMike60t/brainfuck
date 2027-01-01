<div align="center">

# Brainf#ck

[Requirements](#requirements) • [Additional Tools](#additional-tools) • [FAQ](#faq) • [Docs](./docs/docs.md)

</div>

---

## Requirements

You only need **one** of these compilers:

| Compiler                 | Recommended | Optional Extras                       |
| :----------------------- | :---------: | :------------------------------------ |
| [yabfc][yabfc]           |     ✅      | [Valgrind][valgrind][^yabfc-valgrind] |
| [elfkickers][elfkickers] |             |                                       |

## Additional Tools

| Tool                   | Binary        | Description               |
| :--------------------- | :------------ | :------------------------ |
| [`bfenc.c`](./bfenc.c) | `./bin/bfenc` | Text → Brainfuck encoder. |

Build it, then run it with no arguments to show the help:

```sh
make
./bin/bfenc
```

## FAQ

<details>
<summary><b>Why is it doing nothing after I run a compiled executable?</b></summary>
<br>

It is most likely because the program requires input. Enter your input if you want to, then press <kbd>Ctrl</kbd> + <kbd>D</kbd> to continue.

</details>

---

<div align="center">

Read the [docs](./docs/docs.md) for more information.

</div>

[yabfc]: https://github.com/julianneswinoga/yabfc
[yabfc-readme]: https://github.com/julianneswinoga/yabfc/blob/master/README.md
[valgrind]: https://valgrind.org/
[elfkickers]: https://www.muppetlabs.com/~breadbox/software/elfkickers.html

[^yabfc-valgrind]: Stated in the [yabfc README][yabfc-readme] file under the _Testing_ section.
